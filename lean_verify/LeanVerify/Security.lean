import LeanVerify.Invariants
namespace LeanVerify
theorem allian_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : allianMint st amt val = none := by
  simp [allianMint, hLock]

theorem allian_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * allianUnitCostWei) : allianMint st amt val = none := by
  unfold allianMint
  simp [Nat.not_le_of_lt hUnder]

theorem allian_zero_owner_rejected (st : ContractState) :
    allianAcceptOwner st 0 = none := by
  simp [allianAcceptOwner]
end LeanVerify
