import LeanVerify.Correctness
namespace LeanVerify
def pulsar_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pulsar_gateMint pulsar_gateInit 2 (2 * pulsar_gateUnitCostWei)).isSome = true := by decide
example : pulsar_gateMint { pulsar_gateInit with locked := 2 } 1 pulsar_gateUnitCostWei = none := by decide
example : pulsar_gateAcceptOwner pulsar_gateInit 0 = none := by decide
end LeanVerify
