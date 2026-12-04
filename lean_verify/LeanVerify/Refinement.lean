import LeanVerify.Correctness
namespace LeanVerify
def covertInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (covertMint covertInit 2 (2 * covertUnitCostWei)).isSome = true := by decide
example : covertMint { covertInit with locked := 2 } 1 covertUnitCostWei = none := by decide
example : covertAcceptOwner covertInit 0 = none := by decide
end LeanVerify
