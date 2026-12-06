import LeanVerify.Correctness
namespace LeanVerify
def cyclops_monocular_indexerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cyclops_monocular_indexerMint cyclops_monocular_indexerInit 2 (2 * cyclops_monocular_indexerUnitCostWei)).isSome = true := by decide
example : cyclops_monocular_indexerMint { cyclops_monocular_indexerInit with locked := 2 } 1 cyclops_monocular_indexerUnitCostWei = none := by decide
example : cyclops_monocular_indexerAcceptOwner cyclops_monocular_indexerInit 0 = none := by decide
end LeanVerify
