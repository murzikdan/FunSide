using Robust.Shared.GameStates;

namespace Content.Shared.Bank;

/// <summary>
/// Персональный банковский счёт персонажа. Хранится на сущности разума, чтобы
/// не терять баланс при смене тела в течение раунда.
/// </summary>
[RegisterComponent, NetworkedComponent]
public sealed partial class BankAccountComponent : Component
{
    [DataField, ViewVariables(VVAccess.ReadOnly)]
    public int Balance;

    [DataField, ViewVariables(VVAccess.ReadOnly)]
    public int Debt;

    [DataField, ViewVariables(VVAccess.ReadOnly)]
    public TimeSpan LoanDueAt;

    [DataField, ViewVariables(VVAccess.ReadOnly)]
    public int Bounty;

    [DataField]
    public bool BountyClaimed;

    [DataField]
    public string AccountName = string.Empty;
}
