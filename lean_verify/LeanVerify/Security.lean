import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_pi_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_piMint st amt val = none := by
  simp [qmoosa_piMint, hLock]

theorem qmoosa_pi_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_piUnitCostWei) : qmoosa_piMint st amt val = none := by
  unfold qmoosa_piMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_pi_zero_owner_rejected (st : ContractState) :
    qmoosa_piAcceptOwner st 0 = none := by
  simp [qmoosa_piAcceptOwner]
end LeanVerify
