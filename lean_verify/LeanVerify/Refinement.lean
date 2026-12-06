import LeanVerify.Correctness
namespace LeanVerify
def mobius_infinite_loop_safeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mobius_infinite_loop_safeMint mobius_infinite_loop_safeInit 2 (2 * mobius_infinite_loop_safeUnitCostWei)).isSome = true := by decide
example : mobius_infinite_loop_safeMint { mobius_infinite_loop_safeInit with locked := 2 } 1 mobius_infinite_loop_safeUnitCostWei = none := by decide
example : mobius_infinite_loop_safeAcceptOwner mobius_infinite_loop_safeInit 0 = none := by decide
end LeanVerify
