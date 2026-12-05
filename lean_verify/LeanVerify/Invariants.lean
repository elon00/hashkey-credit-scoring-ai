import LeanVerify.Transitions
namespace LeanVerify
def hashkey_credit_scoring_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_credit_scoring_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
