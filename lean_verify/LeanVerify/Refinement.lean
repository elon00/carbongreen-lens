import LeanVerify.Correctness
namespace LeanVerify
def carbongreen_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (carbongreen_lensMint carbongreen_lensInit 2 (2 * carbongreen_lensUnitCostWei)).isSome = true := by decide
example : carbongreen_lensMint { carbongreen_lensInit with locked := 2 } 1 carbongreen_lensUnitCostWei = none := by decide
example : carbongreen_lensAcceptOwner carbongreen_lensInit 0 = none := by decide
end LeanVerify
