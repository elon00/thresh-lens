import LeanVerify.Invariants
namespace LeanVerify
theorem thresh_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : thresh_lensMint st amt val = none := by
  simp [thresh_lensMint, hLock]

theorem thresh_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * thresh_lensUnitCostWei) : thresh_lensMint st amt val = none := by
  unfold thresh_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem thresh_lens_zero_owner_rejected (st : ContractState) :
    thresh_lensAcceptOwner st 0 = none := by
  simp [thresh_lensAcceptOwner]
end LeanVerify
