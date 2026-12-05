import LeanVerify.Correctness
namespace LeanVerify
def gasmaster_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gasmaster_lensMint gasmaster_lensInit 2 (2 * gasmaster_lensUnitCostWei)).isSome = true := by decide
example : gasmaster_lensMint { gasmaster_lensInit with locked := 2 } 1 gasmaster_lensUnitCostWei = none := by decide
example : gasmaster_lensAcceptOwner gasmaster_lensInit 0 = none := by decide
end LeanVerify
