import LeanVerify.State
namespace LeanVerify
def yaskawa_motion_daemonMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * yaskawa_motion_daemonUnitCostWei then none
  else if st.totalSupply + amount > yaskawa_motion_daemonMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def yaskawa_motion_daemonAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
