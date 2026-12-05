import LeanVerify.Correctness
namespace LeanVerify
def erwin_schrodinger_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (erwin_schrodinger_aiMint erwin_schrodinger_aiInit 2 (2 * erwin_schrodinger_aiUnitCostWei)).isSome = true := by decide
example : erwin_schrodinger_aiMint { erwin_schrodinger_aiInit with locked := 2 } 1 erwin_schrodinger_aiUnitCostWei = none := by decide
example : erwin_schrodinger_aiAcceptOwner erwin_schrodinger_aiInit 0 = none := by decide
end LeanVerify
