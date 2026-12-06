import LeanVerify.Transitions
namespace LeanVerify
def thresh_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thresh_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
