import LeanVerify.Transitions
namespace LeanVerify
def cyclops_monocular_indexerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cyclops_monocular_indexerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
