import LeanVerify.Correctness
namespace LeanVerify
def gateway_lunar_station_busInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gateway_lunar_station_busMint gateway_lunar_station_busInit 2 (2 * gateway_lunar_station_busUnitCostWei)).isSome = true := by decide
example : gateway_lunar_station_busMint { gateway_lunar_station_busInit with locked := 2 } 1 gateway_lunar_station_busUnitCostWei = none := by decide
example : gateway_lunar_station_busAcceptOwner gateway_lunar_station_busInit 0 = none := by decide
end LeanVerify
