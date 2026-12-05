import LeanVerify.Transitions
namespace LeanVerify
def auditcert_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= auditcert_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
