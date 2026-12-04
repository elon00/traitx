import LeanVerify.Security
namespace LeanVerify
theorem traitx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : traitxMint st amt val = some st') :
    st'.totalSupply <= traitxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold traitxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem traitx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : traitxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold traitxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
