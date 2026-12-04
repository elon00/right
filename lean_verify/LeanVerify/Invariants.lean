import LeanVerify.Transitions
namespace LeanVerify
def rightSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rightMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
