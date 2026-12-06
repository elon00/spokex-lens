-- Grounded in spokex-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spokex_lensUnitCostWei : Nat := 100000
def spokex_lensMaxCap : Nat := 10000
def spokex_lensDecimals : Nat := 18
inductive SpokexLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
