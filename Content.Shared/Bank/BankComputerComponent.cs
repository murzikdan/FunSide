using Robust.Shared.Serialization;

namespace Content.Shared.Bank;

[RegisterComponent]
public sealed partial class BankComputerComponent : Component
{
}

[Serializable, NetSerializable]
public enum BankComputerUiKey : byte
{
    Key,
}

[Serializable, NetSerializable]
public sealed class BankComputerUiState : BoundUserInterfaceState
{
    public int Balance { get; }
    public int Debt { get; }
    public int Bounty { get; }
    public int SecondsUntilDue { get; }

    public BankComputerUiState(int balance, int debt, int bounty, int secondsUntilDue)
    {
        Balance = balance;
        Debt = debt;
        Bounty = bounty;
        SecondsUntilDue = secondsUntilDue;
    }
}

[Serializable, NetSerializable]
public sealed class BankComputerTakeLoanMessage(int amount) : BoundUserInterfaceMessage
{
    public int Amount { get; } = amount;
}

[Serializable, NetSerializable]
public sealed class BankComputerWithdrawMessage(int amount) : BoundUserInterfaceMessage
{
    public int Amount { get; } = amount;
}
