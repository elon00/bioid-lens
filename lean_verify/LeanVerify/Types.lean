-- Grounded in bioid-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bioid_lensUnitCostWei : Nat := 100000
def bioid_lensMaxCap : Nat := 10000
def bioid_lensDecimals : Nat := 18
inductive BioidLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
