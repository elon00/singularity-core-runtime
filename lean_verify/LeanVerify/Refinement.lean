import LeanVerify.Correctness
namespace LeanVerify
def singularity_core_runtimeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (singularity_core_runtimeMint singularity_core_runtimeInit 2 (2 * singularity_core_runtimeUnitCostWei)).isSome = true := by decide
example : singularity_core_runtimeMint { singularity_core_runtimeInit with locked := 2 } 1 singularity_core_runtimeUnitCostWei = none := by decide
example : singularity_core_runtimeAcceptOwner singularity_core_runtimeInit 0 = none := by decide
end LeanVerify
