import LeanVerify.Invariants
namespace LeanVerify
theorem mobius_infinite_loop_safe_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mobius_infinite_loop_safeMint st amt val = none := by
  simp [mobius_infinite_loop_safeMint, hLock]

theorem mobius_infinite_loop_safe_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mobius_infinite_loop_safeUnitCostWei) : mobius_infinite_loop_safeMint st amt val = none := by
  unfold mobius_infinite_loop_safeMint
  simp [Nat.not_le_of_lt hUnder]

theorem mobius_infinite_loop_safe_zero_owner_rejected (st : ContractState) :
    mobius_infinite_loop_safeAcceptOwner st 0 = none := by
  simp [mobius_infinite_loop_safeAcceptOwner]
end LeanVerify
