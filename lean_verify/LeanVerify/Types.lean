-- Grounded in qmoosa-pi (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, contracts/src/lib.rs)
namespace LeanVerify
def qmoosa_piUnitCostWei : Nat := 100000
def qmoosa_piMaxCap : Nat := 10000
def qmoosa_piDecimals : Nat := 9
inductive QmoosaPiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
