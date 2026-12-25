using Content.Server.Stack;
using Content.Server.Store.Components;
using Content.Shared.Bank;
using Content.Shared.Cuffs.Components;
using Content.Shared.Hands.EntitySystems;
using Content.Shared.Interaction;
using Content.Shared.Mind;
using Content.Shared.Popups;
using Content.Shared.Stacks;
using Content.Shared.UserInterface;
using Robust.Server.GameObjects;
using Robust.Shared.Timing;

namespace Content.Server.Bank;

/// <summary>
/// Банковские операции через компьютер. Деньги выдаются физическими купюрами SpaceCash.
/// Просроченный долг попадает на доску наград; получить выплату можно за задержание должника.
/// </summary>
public sealed class BankComputerSystem : EntitySystem
{
    [Dependency] private readonly UserInterfaceSystem _ui = default!;
    [Dependency] private readonly SharedMindSystem _mind = default!;
    [Dependency] private readonly StackSystem _stacks = default!;
    [Dependency] private readonly SharedHandsSystem _hands = default!;
    [Dependency] private readonly IGameTiming _timing = default!;
    [Dependency] private readonly SharedPopupSystem _popup = default!;

    private const int MinimumLoan = 1000;
    private const int MaximumLoan = 50000;
    private const int InterestPercent = 15;
    private static readonly TimeSpan LoanDuration = TimeSpan.FromMinutes(20);
    private float _overdueCheckTimer;

    public override void Initialize()
    {
        base.Initialize();

        SubscribeLocalEvent<BankComputerComponent, ActivatableUIOpenAttemptEvent>(OnUiOpen);
        SubscribeLocalEvent<BankComputerComponent, BankComputerTakeLoanMessage>(OnTakeLoan);
        SubscribeLocalEvent<BankComputerComponent, BankComputerWithdrawMessage>(OnWithdraw);
        SubscribeLocalEvent<BankComputerComponent, BankComputerClaimBountyMessage>(OnClaimBounty);
        SubscribeLocalEvent<CurrencyComponent, AfterInteractEvent>(OnCashInserted);
    }

    public override void Update(float frameTime)
    {
        base.Update(frameTime);

        _overdueCheckTimer += frameTime;
        if (_overdueCheckTimer < 1f)
            return;

        _overdueCheckTimer = 0f;
        var query = EntityQueryEnumerator<BankAccountComponent>();
        while (query.MoveNext(out var _, out var account))
            UpdateOverdue(account);
    }

    private void OnUiOpen(EntityUid uid, BankComputerComponent component, ActivatableUIOpenAttemptEvent args)
    {
        UpdateUi(uid, args.User);
    }

    private bool TryGetAccount(EntityUid user, out EntityUid mind, out BankAccountComponent account)
    {
        account = default!;
        mind = default;

        if (!_mind.TryGetMind(user, out mind, out _))
            return false;

        account = EnsureComp<BankAccountComponent>(mind);
        if (string.IsNullOrWhiteSpace(account.AccountName))
            account.AccountName = MetaData(user).EntityName;

        UpdateOverdue(account);
        return true;
    }

    private void UpdateOverdue(BankAccountComponent account)
    {
        if (account.Debt <= 0 || account.Bounty > 0 || account.BountyClaimed ||
            _timing.CurTime < account.LoanDueAt)
            return;

        account.Bounty = account.Debt;
    }

    private List<BankBountyEntry> GetActiveBounties(EntityUid excludedMind)
    {
        var result = new List<BankBountyEntry>();
        var query = EntityQueryEnumerator<BankAccountComponent, MindComponent>();

        while (query.MoveNext(out var mindUid, out var account, out var mind))
        {
            UpdateOverdue(account);
            if (mindUid == excludedMind || account.Bounty <= 0 ||
                mind.CurrentEntity is not { } body ||
                !TryComp<MetaDataComponent>(body, out var metadata))
                continue;

            result.Add(new BankBountyEntry(GetNetEntity(body), metadata.EntityName, account.Bounty));
        }

        return result;
    }

    private void UpdateUi(EntityUid computer, EntityUid user)
    {
        if (!TryGetAccount(user, out var mind, out var account))
            return;

        var remaining = account.Debt > 0
            ? Math.Max(0, (int)Math.Ceiling((account.LoanDueAt - _timing.CurTime).TotalSeconds))
            : 0;

        _ui.SetUiState(computer, BankComputerUiKey.Key,
            new BankComputerUiState(account.Balance, account.Debt, account.Bounty, remaining,
                GetActiveBounties(mind)));
    }

    private void OnTakeLoan(EntityUid uid, BankComputerComponent component, BankComputerTakeLoanMessage args)
    {
        if (!TryGetAccount(args.Actor, out _, out var account))
            return;

        if (account.Debt > 0)
        {
            _popup.PopupEntity(Loc.GetString("bank-computer-existing-debt"), uid, args.Actor);
            UpdateUi(uid, args.Actor);
            return;
        }

        var amount = Math.Clamp(args.Amount, MinimumLoan, MaximumLoan);
        var repayment = amount + amount * InterestPercent / 100;

        account.Balance += amount;
        account.Debt = repayment;
        account.LoanDueAt = _timing.CurTime + LoanDuration;
        account.Bounty = 0;
        account.BountyClaimed = false;

        _popup.PopupEntity(Loc.GetString("bank-computer-loan-approved", ("amount", amount)), uid, args.Actor);
        UpdateUi(uid, args.Actor);
    }

    private void OnWithdraw(EntityUid uid, BankComputerComponent component, BankComputerWithdrawMessage args)
    {
        if (!TryGetAccount(args.Actor, out _, out var account))
            return;

        var amount = Math.Clamp(args.Amount, 1, 100000);
        if (amount > account.Balance)
        {
            _popup.PopupEntity(Loc.GetString("bank-computer-insufficient-funds"), uid, args.Actor);
            UpdateUi(uid, args.Actor);
            return;
        }

        account.Balance -= amount;
        foreach (var cash in _stacks.SpawnMultiple("SpaceCash", amount, Transform(args.Actor).Coordinates))
            _hands.PickupOrDrop(args.Actor, cash);

        UpdateUi(uid, args.Actor);
    }

    private void OnCashInserted(EntityUid uid, CurrencyComponent currency, AfterInteractEvent args)
    {
        if (args.Handled || !args.CanReach || args.Target is not { } computer ||
            !HasComp<BankComputerComponent>(computer) ||
            !TryComp<StackComponent>(uid, out var stack) ||
            !TryGetAccount(args.User, out _, out var account))
            return;

        var deposited = stack.Count;
        if (deposited <= 0)
            return;

        var repayment = Math.Min(deposited, account.Debt);
        account.Debt -= repayment;
        if (account.Debt == 0)
        {
            account.LoanDueAt = TimeSpan.Zero;
            account.Bounty = 0;
            account.BountyClaimed = false;
        }
        else if (account.Bounty > 0 && !account.BountyClaimed)
        {
            account.Bounty = account.Debt;
        }

        account.Balance += deposited - repayment;
        _stacks.SetCount(uid, 0, stack);
        args.Handled = true;

        _popup.PopupEntity(Loc.GetString("bank-computer-cash-deposited", ("amount", deposited)), computer, args.User);
        UpdateUi(computer, args.User);
    }

    private void OnClaimBounty(EntityUid uid, BankComputerComponent component, BankComputerClaimBountyMessage args)
    {
        if (!TryGetEntity(args.Target, out var targetBody) || targetBody is not { } body ||
            !TryComp<CuffableComponent>(body, out var cuffs) || cuffs.CuffedHandCount <= 0 ||
            !_mind.TryGetMind(body, out var debtorMind, out _) ||
            !TryComp<BankAccountComponent>(debtorMind, out var debtorAccount) ||
            debtorAccount.Bounty <= 0 || debtorAccount.BountyClaimed ||
            !TryGetAccount(args.Actor, out var hunterMind, out var hunterAccount) ||
            hunterMind == debtorMind)
            return;

        var reward = debtorAccount.Bounty;
        debtorAccount.Bounty = 0;
        debtorAccount.BountyClaimed = true;
        hunterAccount.Balance += reward;

        _popup.PopupEntity(Loc.GetString("bank-computer-bounty-paid", ("amount", reward)), uid, args.Actor);
        UpdateUi(uid, args.Actor);
    }
}
