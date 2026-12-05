import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_credit_scoring_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_credit_scoring_aiMint st amt val = none := by
  simp [hashkey_credit_scoring_aiMint, hLock]

theorem hashkey_credit_scoring_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_credit_scoring_aiUnitCostWei) : hashkey_credit_scoring_aiMint st amt val = none := by
  unfold hashkey_credit_scoring_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_credit_scoring_ai_zero_owner_rejected (st : ContractState) :
    hashkey_credit_scoring_aiAcceptOwner st 0 = none := by
  simp [hashkey_credit_scoring_aiAcceptOwner]
end LeanVerify
