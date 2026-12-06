import LeanVerify.Security
namespace LeanVerify
theorem mobius_infinite_loop_safe_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : mobius_infinite_loop_safeMint st amt val = some st') :
    st'.totalSupply <= mobius_infinite_loop_safeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold mobius_infinite_loop_safeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem mobius_infinite_loop_safe_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : mobius_infinite_loop_safeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold mobius_infinite_loop_safeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
