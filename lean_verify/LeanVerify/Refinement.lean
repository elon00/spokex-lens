import LeanVerify.Correctness
namespace LeanVerify
def spokex_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spokex_lensMint spokex_lensInit 2 (2 * spokex_lensUnitCostWei)).isSome = true := by decide
example : spokex_lensMint { spokex_lensInit with locked := 2 } 1 spokex_lensUnitCostWei = none := by decide
example : spokex_lensAcceptOwner spokex_lensInit 0 = none := by decide
end LeanVerify
