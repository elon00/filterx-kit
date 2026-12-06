import LeanVerify.Correctness
namespace LeanVerify
def filterx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (filterx_kitMint filterx_kitInit 2 (2 * filterx_kitUnitCostWei)).isSome = true := by decide
example : filterx_kitMint { filterx_kitInit with locked := 2 } 1 filterx_kitUnitCostWei = none := by decide
example : filterx_kitAcceptOwner filterx_kitInit 0 = none := by decide
end LeanVerify
