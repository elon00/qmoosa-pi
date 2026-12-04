import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_piSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_piMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
