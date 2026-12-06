import LeanVerify.Transitions
namespace LeanVerify
def mobius_infinite_loop_safeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mobius_infinite_loop_safeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
