import LeanVerify.Security
namespace LeanVerify
theorem yaskawa_motion_daemon_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : yaskawa_motion_daemonMint st amt val = some st') :
    st'.totalSupply <= yaskawa_motion_daemonMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold yaskawa_motion_daemonMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem yaskawa_motion_daemon_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : yaskawa_motion_daemonMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold yaskawa_motion_daemonMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
