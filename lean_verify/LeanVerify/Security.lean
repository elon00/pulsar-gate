import LeanVerify.Invariants
namespace LeanVerify
theorem pulsar_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pulsar_gateMint st amt val = none := by
  simp [pulsar_gateMint, hLock]

theorem pulsar_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pulsar_gateUnitCostWei) : pulsar_gateMint st amt val = none := by
  unfold pulsar_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem pulsar_gate_zero_owner_rejected (st : ContractState) :
    pulsar_gateAcceptOwner st 0 = none := by
  simp [pulsar_gateAcceptOwner]
end LeanVerify
