import LeanVerify.Security
namespace LeanVerify
theorem badger_burrow_encryption_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : badger_burrow_encryptionMint st amt val = some st') :
    st'.totalSupply <= badger_burrow_encryptionMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold badger_burrow_encryptionMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem badger_burrow_encryption_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : badger_burrow_encryptionMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold badger_burrow_encryptionMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
