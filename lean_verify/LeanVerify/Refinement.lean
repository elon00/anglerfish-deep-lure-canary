import LeanVerify.Correctness
namespace LeanVerify
def anglerfish_deep_lure_canaryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anglerfish_deep_lure_canaryMint anglerfish_deep_lure_canaryInit 2 (2 * anglerfish_deep_lure_canaryUnitCostWei)).isSome = true := by decide
example : anglerfish_deep_lure_canaryMint { anglerfish_deep_lure_canaryInit with locked := 2 } 1 anglerfish_deep_lure_canaryUnitCostWei = none := by decide
example : anglerfish_deep_lure_canaryAcceptOwner anglerfish_deep_lure_canaryInit 0 = none := by decide
end LeanVerify
