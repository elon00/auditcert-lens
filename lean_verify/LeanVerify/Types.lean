-- Grounded in auditcert-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def auditcert_lensUnitCostWei : Nat := 100000
def auditcert_lensMaxCap : Nat := 10000
def auditcert_lensDecimals : Nat := 18
inductive AuditcertLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
