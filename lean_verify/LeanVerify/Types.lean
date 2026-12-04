-- Grounded in life (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lifeUnitCostWei : Nat := 1
def lifeMaxCap : Nat := 10000
def lifeDecimals : Nat := 9
inductive LifeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
