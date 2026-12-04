import LeanVerify.Invariants
namespace LeanVerify
theorem kognit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kognitMint st amt val = none := by
  simp [kognitMint, hLock]

theorem kognit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kognitUnitCostWei) : kognitMint st amt val = none := by
  unfold kognitMint
  simp [Nat.not_le_of_lt hUnder]

theorem kognit_zero_owner_rejected (st : ContractState) :
    kognitAcceptOwner st 0 = none := by
  simp [kognitAcceptOwner]
end LeanVerify
