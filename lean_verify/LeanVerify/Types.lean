-- Grounded in anglerfish-deep-lure-canary (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def anglerfish_deep_lure_canaryUnitCostWei : Nat := 100000
def anglerfish_deep_lure_canaryMaxCap : Nat := 10000
def anglerfish_deep_lure_canaryDecimals : Nat := 18
inductive AnglerfishDeepLureCanaryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
