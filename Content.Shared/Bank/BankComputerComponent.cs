using Robust.Shared.Network;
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
public sealed class BankBountyEntry
{
    public NetEntity Target { get; }
    public string Name { get; }
    public int Amount { get; }

    public BankBountyEntry(NetEntity target, string name, int amount)
    {
        Target = target;
        Name = name;
        Amount = amount;
    }
}

[Serializable, NetSerializable]
public sealed class BankComputerUiState : BoundUserInterfaceState
{
    public int Balance { get; }
    public int Debt { get; }
    public int Bounty { get; }
    public int SecondsUntilDue { get; }
    public List<BankBountyEntry> ActiveBounties { get; }

    public BankComputerUiState(int balance, int debt, int bounty, int secondsUntilDue, List<BankBountyEntry> activeBounties)
    {
        Balance = balance;
        Debt = debt;
        Bounty = bounty;
        SecondsUntilDue = secondsUntilDue;
        ActiveBounties = activeBounties;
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

[Serializable, NetSerializable]
public sealed class BankComputerClaimBountyMessage(NetEntity target) : BoundUserInterfaceMessage
{
    public NetEntity Target { get; } = target;
}
