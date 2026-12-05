import LeanVerify.Invariants
namespace LeanVerify
theorem bioid_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bioid_lensMint st amt val = none := by
  simp [bioid_lensMint, hLock]

theorem bioid_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bioid_lensUnitCostWei) : bioid_lensMint st amt val = none := by
  unfold bioid_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem bioid_lens_zero_owner_rejected (st : ContractState) :
    bioid_lensAcceptOwner st 0 = none := by
  simp [bioid_lensAcceptOwner]
end LeanVerify
