-- Grounded in gateway-lunar-station-bus (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gateway_lunar_station_busUnitCostWei : Nat := 100000
def gateway_lunar_station_busMaxCap : Nat := 10000
def gateway_lunar_station_busDecimals : Nat := 18
inductive GatewayLunarStationBusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
