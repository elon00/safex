-- Grounded in safex (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def safexUnitCostWei : Nat := 100000
def safexMaxCap : Nat := 10000
def safexDecimals : Nat := 18
inductive SafexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
