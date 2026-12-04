import LeanVerify.Invariants
namespace LeanVerify
theorem replix_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : replixMint st amt val = none := by
  simp [replixMint, hLock]

theorem replix_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * replixUnitCostWei) : replixMint st amt val = none := by
  unfold replixMint
  simp [Nat.not_le_of_lt hUnder]

theorem replix_zero_owner_rejected (st : ContractState) :
    replixAcceptOwner st 0 = none := by
  simp [replixAcceptOwner]
end LeanVerify
