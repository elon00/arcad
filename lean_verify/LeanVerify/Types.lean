-- Grounded in arcad (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def arcadUnitCostWei : Nat := 1
def arcadMaxCap : Nat := 10000
def arcadDecimals : Nat := 9
inductive ArcadErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
