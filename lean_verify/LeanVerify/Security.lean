import LeanVerify.Invariants
namespace LeanVerify
theorem badger_burrow_encryption_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : badger_burrow_encryptionMint st amt val = none := by
  simp [badger_burrow_encryptionMint, hLock]

theorem badger_burrow_encryption_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * badger_burrow_encryptionUnitCostWei) : badger_burrow_encryptionMint st amt val = none := by
  unfold badger_burrow_encryptionMint
  simp [Nat.not_le_of_lt hUnder]

theorem badger_burrow_encryption_zero_owner_rejected (st : ContractState) :
    badger_burrow_encryptionAcceptOwner st 0 = none := by
  simp [badger_burrow_encryptionAcceptOwner]
end LeanVerify
