import LeanVerify.Correctness
namespace LeanVerify
def safexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (safexMint safexInit 2 (2 * safexUnitCostWei)).isSome = true := by decide
example : safexMint { safexInit with locked := 2 } 1 safexUnitCostWei = none := by decide
example : safexAcceptOwner safexInit 0 = none := by decide
end LeanVerify
