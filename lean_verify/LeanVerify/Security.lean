import LeanVerify.Invariants
namespace LeanVerify
theorem compact_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compactMint st amt val = none := by
  simp [compactMint, hLock]

theorem compact_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compactUnitCostWei) : compactMint st amt val = none := by
  unfold compactMint
  simp [Nat.not_le_of_lt hUnder]

theorem compact_zero_owner_rejected (st : ContractState) :
    compactAcceptOwner st 0 = none := by
  simp [compactAcceptOwner]
end LeanVerify
