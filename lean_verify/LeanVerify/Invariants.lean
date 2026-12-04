import LeanVerify.Transitions
namespace LeanVerify
def novaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= novaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
