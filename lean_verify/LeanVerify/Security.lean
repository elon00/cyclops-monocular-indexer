import LeanVerify.Invariants
namespace LeanVerify
theorem cyclops_monocular_indexer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cyclops_monocular_indexerMint st amt val = none := by
  simp [cyclops_monocular_indexerMint, hLock]

theorem cyclops_monocular_indexer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cyclops_monocular_indexerUnitCostWei) : cyclops_monocular_indexerMint st amt val = none := by
  unfold cyclops_monocular_indexerMint
  simp [Nat.not_le_of_lt hUnder]

theorem cyclops_monocular_indexer_zero_owner_rejected (st : ContractState) :
    cyclops_monocular_indexerAcceptOwner st 0 = none := by
  simp [cyclops_monocular_indexerAcceptOwner]
end LeanVerify
