-- Grounded in mobius-infinite-loop-safe (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mobius_infinite_loop_safeUnitCostWei : Nat := 100000
def mobius_infinite_loop_safeMaxCap : Nat := 10000
def mobius_infinite_loop_safeDecimals : Nat := 18
inductive MobiusInfiniteLoopSafeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
