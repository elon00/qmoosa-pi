import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_piInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_piMint qmoosa_piInit 2 (2 * qmoosa_piUnitCostWei)).isSome = true := by decide
example : qmoosa_piMint { qmoosa_piInit with locked := 2 } 1 qmoosa_piUnitCostWei = none := by decide
example : qmoosa_piAcceptOwner qmoosa_piInit 0 = none := by decide
end LeanVerify
