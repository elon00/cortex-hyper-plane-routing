import LeanVerify.Invariants
namespace LeanVerify
theorem cortex_hyper_plane_routing_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cortex_hyper_plane_routingMint st amt val = none := by
  simp [cortex_hyper_plane_routingMint, hLock]

theorem cortex_hyper_plane_routing_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cortex_hyper_plane_routingUnitCostWei) : cortex_hyper_plane_routingMint st amt val = none := by
  unfold cortex_hyper_plane_routingMint
  simp [Nat.not_le_of_lt hUnder]

theorem cortex_hyper_plane_routing_zero_owner_rejected (st : ContractState) :
    cortex_hyper_plane_routingAcceptOwner st 0 = none := by
  simp [cortex_hyper_plane_routingAcceptOwner]
end LeanVerify
