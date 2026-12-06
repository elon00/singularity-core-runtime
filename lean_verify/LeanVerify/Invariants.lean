import LeanVerify.Transitions
namespace LeanVerify
def singularity_core_runtimeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= singularity_core_runtimeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
