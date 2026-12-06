-- Grounded in love-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def love_aiUnitCostWei : Nat := 1
def love_aiMaxCap : Nat := 10000
def love_aiDecimals : Nat := 9
inductive LoveAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
