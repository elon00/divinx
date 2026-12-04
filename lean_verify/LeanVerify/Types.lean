-- Grounded in divinx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def divinxUnitCostWei : Nat := 1
def divinxMaxCap : Nat := 10000
def divinxDecimals : Nat := 9
inductive DivinxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
