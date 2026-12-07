import LeanVerify.Security
namespace LeanVerify
theorem cortex_hyper_plane_routing_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : cortex_hyper_plane_routingMint st amt val = some st') :
    st'.totalSupply <= cortex_hyper_plane_routingMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold cortex_hyper_plane_routingMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem cortex_hyper_plane_routing_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : cortex_hyper_plane_routingMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold cortex_hyper_plane_routingMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
