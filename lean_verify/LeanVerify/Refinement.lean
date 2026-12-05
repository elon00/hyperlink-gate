import LeanVerify.Correctness
namespace LeanVerify
def hyperlink_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hyperlink_gateMint hyperlink_gateInit 2 (2 * hyperlink_gateUnitCostWei)).isSome = true := by decide
example : hyperlink_gateMint { hyperlink_gateInit with locked := 2 } 1 hyperlink_gateUnitCostWei = none := by decide
example : hyperlink_gateAcceptOwner hyperlink_gateInit 0 = none := by decide
end LeanVerify
