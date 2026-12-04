-- Grounded in novax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def novaxUnitCostWei : Nat := 1
def novaxMaxCap : Nat := 10000
def novaxDecimals : Nat := 9
inductive NovaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
