import LeanVerify.Transitions
namespace LeanVerify
def spokex_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spokex_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
