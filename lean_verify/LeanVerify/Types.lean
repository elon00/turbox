-- Grounded in turbox (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def turboxUnitCostWei : Nat := 1
def turboxMaxCap : Nat := 10000
def turboxDecimals : Nat := 9
inductive TurboxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
