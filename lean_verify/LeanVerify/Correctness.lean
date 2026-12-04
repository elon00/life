import LeanVerify.Security
namespace LeanVerify
theorem life_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : lifeMint st amt val = some st') :
    st'.totalSupply <= lifeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold lifeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem life_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : lifeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold lifeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
