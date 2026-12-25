using Content.Client.Computer;
using Content.Shared.Bank;

namespace Content.Client.Bank;

public sealed class BankComputerBoundUserInterface(EntityUid owner, Enum uiKey)
    : ComputerBoundUserInterface<BankComputerWindow, BankComputerUiState>(owner, uiKey)
{
}
