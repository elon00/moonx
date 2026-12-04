-- Grounded in moonx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def moonxUnitCostWei : Nat := 1
def moonxMaxCap : Nat := 10000
def moonxDecimals : Nat := 9
inductive MoonxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
