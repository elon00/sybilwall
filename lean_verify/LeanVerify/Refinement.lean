import LeanVerify.Correctness
namespace LeanVerify
def sybilwallInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sybilwallMint sybilwallInit 2 (2 * sybilwallUnitCostWei)).isSome = true := by decide
example : sybilwallMint { sybilwallInit with locked := 2 } 1 sybilwallUnitCostWei = none := by decide
example : sybilwallAcceptOwner sybilwallInit 0 = none := by decide
end LeanVerify
