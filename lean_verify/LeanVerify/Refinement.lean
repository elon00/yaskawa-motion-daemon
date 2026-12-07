import LeanVerify.Correctness
namespace LeanVerify
def yaskawa_motion_daemonInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (yaskawa_motion_daemonMint yaskawa_motion_daemonInit 2 (2 * yaskawa_motion_daemonUnitCostWei)).isSome = true := by decide
example : yaskawa_motion_daemonMint { yaskawa_motion_daemonInit with locked := 2 } 1 yaskawa_motion_daemonUnitCostWei = none := by decide
example : yaskawa_motion_daemonAcceptOwner yaskawa_motion_daemonInit 0 = none := by decide
end LeanVerify
