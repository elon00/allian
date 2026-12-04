import LeanVerify.Correctness
namespace LeanVerify
def allianInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (allianMint allianInit 2 (2 * allianUnitCostWei)).isSome = true := by decide
example : allianMint { allianInit with locked := 2 } 1 allianUnitCostWei = none := by decide
example : allianAcceptOwner allianInit 0 = none := by decide
end LeanVerify
