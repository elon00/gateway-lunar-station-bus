import LeanVerify.Invariants
namespace LeanVerify
theorem gateway_lunar_station_bus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gateway_lunar_station_busMint st amt val = none := by
  simp [gateway_lunar_station_busMint, hLock]

theorem gateway_lunar_station_bus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gateway_lunar_station_busUnitCostWei) : gateway_lunar_station_busMint st amt val = none := by
  unfold gateway_lunar_station_busMint
  simp [Nat.not_le_of_lt hUnder]

theorem gateway_lunar_station_bus_zero_owner_rejected (st : ContractState) :
    gateway_lunar_station_busAcceptOwner st 0 = none := by
  simp [gateway_lunar_station_busAcceptOwner]
end LeanVerify
