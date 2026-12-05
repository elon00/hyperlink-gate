import LeanVerify.Invariants
namespace LeanVerify
theorem hyperlink_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hyperlink_gateMint st amt val = none := by
  simp [hyperlink_gateMint, hLock]

theorem hyperlink_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hyperlink_gateUnitCostWei) : hyperlink_gateMint st amt val = none := by
  unfold hyperlink_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem hyperlink_gate_zero_owner_rejected (st : ContractState) :
    hyperlink_gateAcceptOwner st 0 = none := by
  simp [hyperlink_gateAcceptOwner]
end LeanVerify
