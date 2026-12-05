-- Grounded in gasmaster-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gasmaster_lensUnitCostWei : Nat := 100000
def gasmaster_lensMaxCap : Nat := 10000
def gasmaster_lensDecimals : Nat := 18
inductive GasmasterLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
