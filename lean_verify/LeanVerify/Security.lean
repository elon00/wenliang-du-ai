import LeanVerify.Invariants
namespace LeanVerify
theorem wenliang_du_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wenliang_du_aiMint st amt val = none := by
  simp [wenliang_du_aiMint, hLock]

theorem wenliang_du_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wenliang_du_aiUnitCostWei) : wenliang_du_aiMint st amt val = none := by
  unfold wenliang_du_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem wenliang_du_ai_zero_owner_rejected (st : ContractState) :
    wenliang_du_aiAcceptOwner st 0 = none := by
  simp [wenliang_du_aiAcceptOwner]
end LeanVerify
