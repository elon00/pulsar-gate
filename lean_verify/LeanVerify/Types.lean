-- Grounded in pulsar-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pulsar_gateUnitCostWei : Nat := 100000
def pulsar_gateMaxCap : Nat := 10000
def pulsar_gateDecimals : Nat := 18
inductive PulsarGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
