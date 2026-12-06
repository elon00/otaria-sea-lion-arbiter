import LeanVerify.Security
namespace LeanVerify
theorem otaria_sea_lion_arbiter_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : otaria_sea_lion_arbiterMint st amt val = some st') :
    st'.totalSupply <= otaria_sea_lion_arbiterMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold otaria_sea_lion_arbiterMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem otaria_sea_lion_arbiter_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : otaria_sea_lion_arbiterMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold otaria_sea_lion_arbiterMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
