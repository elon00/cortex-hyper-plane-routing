import LeanVerify.Transitions
namespace LeanVerify
def cortex_hyper_plane_routingSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cortex_hyper_plane_routingMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
