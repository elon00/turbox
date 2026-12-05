import LeanVerify.Transitions
namespace LeanVerify
def turboxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= turboxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
