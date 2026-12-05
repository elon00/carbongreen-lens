import LeanVerify.Transitions
namespace LeanVerify
def carbongreen_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= carbongreen_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
