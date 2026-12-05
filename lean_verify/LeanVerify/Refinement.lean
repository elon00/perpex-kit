import LeanVerify.Correctness
namespace LeanVerify
def perpex_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (perpex_kitMint perpex_kitInit 2 (2 * perpex_kitUnitCostWei)).isSome = true := by decide
example : perpex_kitMint { perpex_kitInit with locked := 2 } 1 perpex_kitUnitCostWei = none := by decide
example : perpex_kitAcceptOwner perpex_kitInit 0 = none := by decide
end LeanVerify
