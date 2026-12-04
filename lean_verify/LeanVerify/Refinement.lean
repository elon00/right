import LeanVerify.Correctness
namespace LeanVerify
def rightInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rightMint rightInit 2 (2 * rightUnitCostWei)).isSome = true := by decide
example : rightMint { rightInit with locked := 2 } 1 rightUnitCostWei = none := by decide
example : rightAcceptOwner rightInit 0 = none := by decide
end LeanVerify
