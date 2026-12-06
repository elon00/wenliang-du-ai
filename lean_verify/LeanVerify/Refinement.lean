import LeanVerify.Correctness
namespace LeanVerify
def wenliang_du_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wenliang_du_aiMint wenliang_du_aiInit 2 (2 * wenliang_du_aiUnitCostWei)).isSome = true := by decide
example : wenliang_du_aiMint { wenliang_du_aiInit with locked := 2 } 1 wenliang_du_aiUnitCostWei = none := by decide
example : wenliang_du_aiAcceptOwner wenliang_du_aiInit 0 = none := by decide
end LeanVerify
