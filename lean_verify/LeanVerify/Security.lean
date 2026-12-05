import LeanVerify.Invariants
namespace LeanVerify
theorem carbongreen_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : carbongreen_lensMint st amt val = none := by
  simp [carbongreen_lensMint, hLock]

theorem carbongreen_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * carbongreen_lensUnitCostWei) : carbongreen_lensMint st amt val = none := by
  unfold carbongreen_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem carbongreen_lens_zero_owner_rejected (st : ContractState) :
    carbongreen_lensAcceptOwner st 0 = none := by
  simp [carbongreen_lensAcceptOwner]
end LeanVerify
