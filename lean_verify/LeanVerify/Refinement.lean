import LeanVerify.Correctness
namespace LeanVerify
def auditcert_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (auditcert_lensMint auditcert_lensInit 2 (2 * auditcert_lensUnitCostWei)).isSome = true := by decide
example : auditcert_lensMint { auditcert_lensInit with locked := 2 } 1 auditcert_lensUnitCostWei = none := by decide
example : auditcert_lensAcceptOwner auditcert_lensInit 0 = none := by decide
end LeanVerify
