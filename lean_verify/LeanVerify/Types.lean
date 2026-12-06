-- Grounded in yaskawa-motion-daemon (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def yaskawa_motion_daemonUnitCostWei : Nat := 100000
def yaskawa_motion_daemonMaxCap : Nat := 10000
def yaskawa_motion_daemonDecimals : Nat := 18
inductive YaskawaMotionDaemonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
