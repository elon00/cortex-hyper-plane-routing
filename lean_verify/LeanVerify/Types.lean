-- Grounded in cortex-hyper-plane-routing (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cortex_hyper_plane_routingUnitCostWei : Nat := 100000
def cortex_hyper_plane_routingMaxCap : Nat := 10000
def cortex_hyper_plane_routingDecimals : Nat := 18
inductive CortexHyperPlaneRoutingErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
