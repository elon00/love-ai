import LeanVerify.Invariants
namespace LeanVerify
theorem love_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : love_aiMint st amt val = none := by
  simp [love_aiMint, hLock]

theorem love_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * love_aiUnitCostWei) : love_aiMint st amt val = none := by
  unfold love_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem love_ai_zero_owner_rejected (st : ContractState) :
    love_aiAcceptOwner st 0 = none := by
  simp [love_aiAcceptOwner]
end LeanVerify
