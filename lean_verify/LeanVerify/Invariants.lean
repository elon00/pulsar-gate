import LeanVerify.Transitions
namespace LeanVerify
def pulsar_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pulsar_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
