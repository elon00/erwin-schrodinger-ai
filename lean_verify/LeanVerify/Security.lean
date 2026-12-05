import LeanVerify.Invariants
namespace LeanVerify
theorem erwin_schrodinger_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : erwin_schrodinger_aiMint st amt val = none := by
  simp [erwin_schrodinger_aiMint, hLock]

theorem erwin_schrodinger_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * erwin_schrodinger_aiUnitCostWei) : erwin_schrodinger_aiMint st amt val = none := by
  unfold erwin_schrodinger_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem erwin_schrodinger_ai_zero_owner_rejected (st : ContractState) :
    erwin_schrodinger_aiAcceptOwner st 0 = none := by
  simp [erwin_schrodinger_aiAcceptOwner]
end LeanVerify
