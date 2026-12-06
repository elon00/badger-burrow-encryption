import LeanVerify.State
namespace LeanVerify
def badger_burrow_encryptionMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * badger_burrow_encryptionUnitCostWei then none
  else if st.totalSupply + amount > badger_burrow_encryptionMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def badger_burrow_encryptionAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
