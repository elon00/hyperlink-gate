import LeanVerify.Transitions
namespace LeanVerify
def hyperlink_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hyperlink_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
