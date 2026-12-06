import LeanVerify.Correctness
namespace LeanVerify
def love_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (love_aiMint love_aiInit 2 (2 * love_aiUnitCostWei)).isSome = true := by decide
example : love_aiMint { love_aiInit with locked := 2 } 1 love_aiUnitCostWei = none := by decide
example : love_aiAcceptOwner love_aiInit 0 = none := by decide
end LeanVerify
