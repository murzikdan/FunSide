using Content.Server.Stack;
using Content.Server.Store.Components;
using Content.Shared.Bank;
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
/// Банковские операции через компьютер. Денежные средства выдаются физическими
/// купюрами SpaceCash, а внесённые купюры сначала погашают задолженность.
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

    public override void Initialize()
    {
        base.Initialize();

        SubscribeLocalEvent<BankComputerComponent, ActivatableUIOpenAttemptEvent>(OnUiOpen);
        SubscribeLocalEvent<BankComputerComponent, BankComputerTakeLoanMessage>(OnTakeLoan);
        SubscribeLocalEvent<BankComputerComponent, BankComputerWithdrawMessage>(OnWithdraw);
        SubscribeLocalEvent<BankComputerComponent, AfterInteractEvent>(OnCashInserted);
    }

    private void OnUiOpen(EntityUid uid, BankComputerComponent component, ActivatableUIOpenAttemptEvent args)
    {
        UpdateUi(uid, args.User);
    }

    private bool TryGetAccount(EntityUid user, out EntityUid mind, out BankAccountComponent account)
    {
        account = default!;
        mind = EntityUid.Invalid;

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
        if (account.Debt <= 0 || account.Bounty > 0 || _timing.CurTime < account.LoanDueAt)
            return;

        // При просрочке автоматически создаётся награда в размере долга.
        account.Bounty = account.Debt;
    }

    private void UpdateUi(EntityUid computer, EntityUid user)
    {
        if (!TryGetAccount(user, out _, out var account))
            return;

        var remaining = account.Debt > 0
            ? Math.Max(0, (int)Math.Ceiling((account.LoanDueAt - _timing.CurTime).TotalSeconds))
            : 0;

        _ui.SetUiState(computer, BankComputerUiKey.Key,
            new BankComputerUiState(account.Balance, account.Debt, account.Bounty, remaining));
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
        var repayment = amount + (amount * InterestPercent / 100);

        account.Balance += amount;
        account.Debt = repayment;
        account.LoanDueAt = _timing.CurTime + LoanDuration;
        account.Bounty = 0;

        _popup.PopupEntity(Loc.GetString("bank-computer-loan-approved", ("amount", amount)), uid, args.Actor);
        UpdateUi(uid, args.Actor);
    }

    private void OnWithdraw(EntityUid uid, BankComputerComponent component, BankComputerWithdrawMessage args)
    {
        if (!TryGetAccount(args.Actor, out _, out var account) ||
            !Transform(args.Actor).Coordinates.IsValid(EntityManager))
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

    private void OnCashInserted(EntityUid uid, BankComputerComponent component, AfterInteractEvent args)
    {
        if (args.Handled || !args.CanReach || args.Used == EntityUid.Invalid ||
            !TryComp<CurrencyComponent>(args.Used, out _) ||
            !TryComp<StackComponent>(args.Used, out var stack) ||
            !TryGetAccount(args.User, out _, out var account))
            return;

        var deposited = stack.Count;
        if (deposited <= 0)
            return;

        // Внесённые деньги в первую очередь гасят долг. Остаток попадает на счёт.
        var repayment = Math.Min(deposited, account.Debt);
        account.Debt -= repayment;
        if (account.Debt == 0)
        {
            account.LoanDueAt = TimeSpan.Zero;
            account.Bounty = 0;
        }

        account.Balance += deposited - repayment;
        _stacks.SetCount(args.Used, 0, stack);
        args.Handled = true;

        _popup.PopupEntity(Loc.GetString("bank-computer-cash-deposited", ("amount", deposited)), uid, args.User);
        UpdateUi(uid, args.User);
    }
}
