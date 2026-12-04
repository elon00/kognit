import LeanVerify.Correctness
namespace LeanVerify
def kognitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kognitMint kognitInit 2 (2 * kognitUnitCostWei)).isSome = true := by decide
example : kognitMint { kognitInit with locked := 2 } 1 kognitUnitCostWei = none := by decide
example : kognitAcceptOwner kognitInit 0 = none := by decide
end LeanVerify
