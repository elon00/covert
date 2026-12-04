import LeanVerify.Invariants
namespace LeanVerify
theorem covert_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : covertMint st amt val = none := by
  simp [covertMint, hLock]

theorem covert_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * covertUnitCostWei) : covertMint st amt val = none := by
  unfold covertMint
  simp [Nat.not_le_of_lt hUnder]

theorem covert_zero_owner_rejected (st : ContractState) :
    covertAcceptOwner st 0 = none := by
  simp [covertAcceptOwner]
end LeanVerify
