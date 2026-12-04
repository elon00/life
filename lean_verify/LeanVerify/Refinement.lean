import LeanVerify.Correctness
namespace LeanVerify
def lifeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lifeMint lifeInit 2 (2 * lifeUnitCostWei)).isSome = true := by decide
example : lifeMint { lifeInit with locked := 2 } 1 lifeUnitCostWei = none := by decide
example : lifeAcceptOwner lifeInit 0 = none := by decide
end LeanVerify
