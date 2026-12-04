import LeanVerify.Transitions
namespace LeanVerify
def covertSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= covertMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
