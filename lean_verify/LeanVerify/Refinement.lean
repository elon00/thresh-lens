import LeanVerify.Correctness
namespace LeanVerify
def thresh_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (thresh_lensMint thresh_lensInit 2 (2 * thresh_lensUnitCostWei)).isSome = true := by decide
example : thresh_lensMint { thresh_lensInit with locked := 2 } 1 thresh_lensUnitCostWei = none := by decide
example : thresh_lensAcceptOwner thresh_lensInit 0 = none := by decide
end LeanVerify
