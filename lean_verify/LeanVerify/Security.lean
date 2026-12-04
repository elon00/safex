import LeanVerify.Invariants
namespace LeanVerify
theorem safex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : safexMint st amt val = none := by
  simp [safexMint, hLock]

theorem safex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * safexUnitCostWei) : safexMint st amt val = none := by
  unfold safexMint
  simp [Nat.not_le_of_lt hUnder]

theorem safex_zero_owner_rejected (st : ContractState) :
    safexAcceptOwner st 0 = none := by
  simp [safexAcceptOwner]
end LeanVerify
