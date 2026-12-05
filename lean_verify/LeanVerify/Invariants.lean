import LeanVerify.Transitions
namespace LeanVerify
def gasmaster_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gasmaster_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
