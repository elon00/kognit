-- Grounded in kognit (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kognitUnitCostWei : Nat := 1
def kognitMaxCap : Nat := 10000
def kognitDecimals : Nat := 9
inductive KognitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
