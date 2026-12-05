import LeanVerify.Correctness
namespace LeanVerify
def turboxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (turboxMint turboxInit 2 (2 * turboxUnitCostWei)).isSome = true := by decide
example : turboxMint { turboxInit with locked := 2 } 1 turboxUnitCostWei = none := by decide
example : turboxAcceptOwner turboxInit 0 = none := by decide
end LeanVerify
