-- Grounded in hyperlink-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hyperlink_gateUnitCostWei : Nat := 100000
def hyperlink_gateMaxCap : Nat := 10000
def hyperlink_gateDecimals : Nat := 18
inductive HyperlinkGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
