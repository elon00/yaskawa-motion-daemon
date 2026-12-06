import LeanVerify.Invariants
namespace LeanVerify
theorem yaskawa_motion_daemon_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : yaskawa_motion_daemonMint st amt val = none := by
  simp [yaskawa_motion_daemonMint, hLock]

theorem yaskawa_motion_daemon_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * yaskawa_motion_daemonUnitCostWei) : yaskawa_motion_daemonMint st amt val = none := by
  unfold yaskawa_motion_daemonMint
  simp [Nat.not_le_of_lt hUnder]

theorem yaskawa_motion_daemon_zero_owner_rejected (st : ContractState) :
    yaskawa_motion_daemonAcceptOwner st 0 = none := by
  simp [yaskawa_motion_daemonAcceptOwner]
end LeanVerify
