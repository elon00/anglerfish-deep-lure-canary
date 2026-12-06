import LeanVerify.Transitions
namespace LeanVerify
def anglerfish_deep_lure_canarySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anglerfish_deep_lure_canaryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
