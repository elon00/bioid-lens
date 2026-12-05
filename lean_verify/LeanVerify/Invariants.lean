import LeanVerify.Transitions
namespace LeanVerify
def bioid_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bioid_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
