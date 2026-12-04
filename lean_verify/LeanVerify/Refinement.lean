import LeanVerify.Correctness
namespace LeanVerify
def compactInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (compactMint compactInit 2 (2 * compactUnitCostWei)).isSome = true := by decide
example : compactMint { compactInit with locked := 2 } 1 compactUnitCostWei = none := by decide
example : compactAcceptOwner compactInit 0 = none := by decide
end LeanVerify
