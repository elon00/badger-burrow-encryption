import LeanVerify.Transitions
namespace LeanVerify
def badger_burrow_encryptionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= badger_burrow_encryptionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
