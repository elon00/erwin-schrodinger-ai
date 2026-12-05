-- Grounded in erwin-schrodinger-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def erwin_schrodinger_aiUnitCostWei : Nat := 1
def erwin_schrodinger_aiMaxCap : Nat := 10000
def erwin_schrodinger_aiDecimals : Nat := 9
inductive ErwinSchrodingerAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
