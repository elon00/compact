import LeanVerify.Transitions
namespace LeanVerify
def compactSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= compactMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
