import LeanVerify.Invariants
namespace LeanVerify
theorem singularity_core_runtime_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : singularity_core_runtimeMint st amt val = none := by
  simp [singularity_core_runtimeMint, hLock]

theorem singularity_core_runtime_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * singularity_core_runtimeUnitCostWei) : singularity_core_runtimeMint st amt val = none := by
  unfold singularity_core_runtimeMint
  simp [Nat.not_le_of_lt hUnder]

theorem singularity_core_runtime_zero_owner_rejected (st : ContractState) :
    singularity_core_runtimeAcceptOwner st 0 = none := by
  simp [singularity_core_runtimeAcceptOwner]
end LeanVerify
