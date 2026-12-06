-- Grounded in wenliang-du-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def wenliang_du_aiUnitCostWei : Nat := 1
def wenliang_du_aiMaxCap : Nat := 10000
def wenliang_du_aiDecimals : Nat := 9
inductive WenliangDuAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
