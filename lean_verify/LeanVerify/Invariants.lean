import LeanVerify.Transitions
namespace LeanVerify
def allianSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= allianMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
