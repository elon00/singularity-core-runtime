-- Grounded in singularity-core-runtime (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def singularity_core_runtimeUnitCostWei : Nat := 100000
def singularity_core_runtimeMaxCap : Nat := 10000
def singularity_core_runtimeDecimals : Nat := 18
inductive SingularityCoreRuntimeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
