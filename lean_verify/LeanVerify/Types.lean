-- Grounded in allian (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def allianUnitCostWei : Nat := 1
def allianMaxCap : Nat := 10000
def allianDecimals : Nat := 9
inductive AllianErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
