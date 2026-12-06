import LeanVerify.Transitions
namespace LeanVerify
def yaskawa_motion_daemonSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= yaskawa_motion_daemonMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
