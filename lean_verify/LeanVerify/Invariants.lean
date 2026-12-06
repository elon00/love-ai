import LeanVerify.Transitions
namespace LeanVerify
def love_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= love_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
