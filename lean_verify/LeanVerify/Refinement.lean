import LeanVerify.Correctness
namespace LeanVerify
def replixInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (replixMint replixInit 2 (2 * replixUnitCostWei)).isSome = true := by decide
example : replixMint { replixInit with locked := 2 } 1 replixUnitCostWei = none := by decide
example : replixAcceptOwner replixInit 0 = none := by decide
end LeanVerify
