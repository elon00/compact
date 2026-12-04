-- Grounded in compact (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def compactUnitCostWei : Nat := 100000
def compactMaxCap : Nat := 10000
def compactDecimals : Nat := 18
inductive CompactErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
