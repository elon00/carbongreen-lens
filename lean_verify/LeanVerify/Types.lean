-- Grounded in carbongreen-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def carbongreen_lensUnitCostWei : Nat := 100000
def carbongreen_lensMaxCap : Nat := 10000
def carbongreen_lensDecimals : Nat := 18
inductive CarbongreenLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
