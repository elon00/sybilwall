import LeanVerify.Invariants
namespace LeanVerify
theorem sybilwall_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sybilwallMint st amt val = none := by
  simp [sybilwallMint, hLock]

theorem sybilwall_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sybilwallUnitCostWei) : sybilwallMint st amt val = none := by
  unfold sybilwallMint
  simp [Nat.not_le_of_lt hUnder]

theorem sybilwall_zero_owner_rejected (st : ContractState) :
    sybilwallAcceptOwner st 0 = none := by
  simp [sybilwallAcceptOwner]
end LeanVerify
