import LeanVerify.Security
namespace LeanVerify
theorem scrape_files_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : scrape_filesMint st amt val = some st') :
    st'.totalSupply <= scrape_filesMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold scrape_filesMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem scrape_files_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : scrape_filesMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold scrape_filesMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
