-- Grounded in replix (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def replixUnitCostWei : Nat := 100000
def replixMaxCap : Nat := 10000
def replixDecimals : Nat := 18
inductive ReplixErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
