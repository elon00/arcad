import LeanVerify.Transitions
namespace LeanVerify
def arcadSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= arcadMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
