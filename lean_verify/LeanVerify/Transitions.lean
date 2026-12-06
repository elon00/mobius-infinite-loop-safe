import LeanVerify.State
namespace LeanVerify
def mobius_infinite_loop_safeMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * mobius_infinite_loop_safeUnitCostWei then none
  else if st.totalSupply + amount > mobius_infinite_loop_safeMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def mobius_infinite_loop_safeAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
