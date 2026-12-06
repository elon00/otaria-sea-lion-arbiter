import LeanVerify.Correctness
namespace LeanVerify
def otaria_sea_lion_arbiterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (otaria_sea_lion_arbiterMint otaria_sea_lion_arbiterInit 2 (2 * otaria_sea_lion_arbiterUnitCostWei)).isSome = true := by decide
example : otaria_sea_lion_arbiterMint { otaria_sea_lion_arbiterInit with locked := 2 } 1 otaria_sea_lion_arbiterUnitCostWei = none := by decide
example : otaria_sea_lion_arbiterAcceptOwner otaria_sea_lion_arbiterInit 0 = none := by decide
end LeanVerify
