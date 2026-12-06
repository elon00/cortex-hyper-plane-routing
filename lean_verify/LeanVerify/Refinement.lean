import LeanVerify.Correctness
namespace LeanVerify
def cortex_hyper_plane_routingInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cortex_hyper_plane_routingMint cortex_hyper_plane_routingInit 2 (2 * cortex_hyper_plane_routingUnitCostWei)).isSome = true := by decide
example : cortex_hyper_plane_routingMint { cortex_hyper_plane_routingInit with locked := 2 } 1 cortex_hyper_plane_routingUnitCostWei = none := by decide
example : cortex_hyper_plane_routingAcceptOwner cortex_hyper_plane_routingInit 0 = none := by decide
end LeanVerify
