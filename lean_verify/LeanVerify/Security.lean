import LeanVerify.Invariants
namespace LeanVerify
theorem turbox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : turboxMint st amt val = none := by
  simp [turboxMint, hLock]

theorem turbox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * turboxUnitCostWei) : turboxMint st amt val = none := by
  unfold turboxMint
  simp [Nat.not_le_of_lt hUnder]

theorem turbox_zero_owner_rejected (st : ContractState) :
    turboxAcceptOwner st 0 = none := by
  simp [turboxAcceptOwner]
end LeanVerify
