import LeanVerify.Correctness
namespace LeanVerify
def novaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (novaxMint novaxInit 2 (2 * novaxUnitCostWei)).isSome = true := by decide
example : novaxMint { novaxInit with locked := 2 } 1 novaxUnitCostWei = none := by decide
example : novaxAcceptOwner novaxInit 0 = none := by decide
end LeanVerify
