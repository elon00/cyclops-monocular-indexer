-- Grounded in cyclops-monocular-indexer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cyclops_monocular_indexerUnitCostWei : Nat := 100000
def cyclops_monocular_indexerMaxCap : Nat := 10000
def cyclops_monocular_indexerDecimals : Nat := 18
inductive CyclopsMonocularIndexerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
