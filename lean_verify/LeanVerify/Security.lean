import LeanVerify.Invariants
namespace LeanVerify
theorem anglerfish_deep_lure_canary_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : anglerfish_deep_lure_canaryMint st amt val = none := by
  simp [anglerfish_deep_lure_canaryMint, hLock]

theorem anglerfish_deep_lure_canary_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * anglerfish_deep_lure_canaryUnitCostWei) : anglerfish_deep_lure_canaryMint st amt val = none := by
  unfold anglerfish_deep_lure_canaryMint
  simp [Nat.not_le_of_lt hUnder]

theorem anglerfish_deep_lure_canary_zero_owner_rejected (st : ContractState) :
    anglerfish_deep_lure_canaryAcceptOwner st 0 = none := by
  simp [anglerfish_deep_lure_canaryAcceptOwner]
end LeanVerify
