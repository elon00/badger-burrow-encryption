-- Grounded in badger-burrow-encryption (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def badger_burrow_encryptionUnitCostWei : Nat := 100000
def badger_burrow_encryptionMaxCap : Nat := 10000
def badger_burrow_encryptionDecimals : Nat := 18
inductive BadgerBurrowEncryptionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
