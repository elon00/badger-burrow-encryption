import LeanVerify.Correctness
namespace LeanVerify
def badger_burrow_encryptionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (badger_burrow_encryptionMint badger_burrow_encryptionInit 2 (2 * badger_burrow_encryptionUnitCostWei)).isSome = true := by decide
example : badger_burrow_encryptionMint { badger_burrow_encryptionInit with locked := 2 } 1 badger_burrow_encryptionUnitCostWei = none := by decide
example : badger_burrow_encryptionAcceptOwner badger_burrow_encryptionInit 0 = none := by decide
end LeanVerify
