-- Grounded in thresh-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def thresh_lensUnitCostWei : Nat := 100000
def thresh_lensMaxCap : Nat := 10000
def thresh_lensDecimals : Nat := 18
inductive ThreshLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
