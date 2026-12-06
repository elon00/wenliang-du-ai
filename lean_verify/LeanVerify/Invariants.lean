import LeanVerify.Transitions
namespace LeanVerify
def wenliang_du_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wenliang_du_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
