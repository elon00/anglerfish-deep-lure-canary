import LeanVerify.State
namespace LeanVerify
def anglerfish_deep_lure_canaryMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * anglerfish_deep_lure_canaryUnitCostWei then none
  else if st.totalSupply + amount > anglerfish_deep_lure_canaryMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def anglerfish_deep_lure_canaryAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
