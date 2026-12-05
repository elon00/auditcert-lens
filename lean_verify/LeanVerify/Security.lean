import LeanVerify.Invariants
namespace LeanVerify
theorem auditcert_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : auditcert_lensMint st amt val = none := by
  simp [auditcert_lensMint, hLock]

theorem auditcert_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * auditcert_lensUnitCostWei) : auditcert_lensMint st amt val = none := by
  unfold auditcert_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem auditcert_lens_zero_owner_rejected (st : ContractState) :
    auditcert_lensAcceptOwner st 0 = none := by
  simp [auditcert_lensAcceptOwner]
end LeanVerify
