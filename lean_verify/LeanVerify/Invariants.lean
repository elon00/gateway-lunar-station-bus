import LeanVerify.Transitions
namespace LeanVerify
def gateway_lunar_station_busSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gateway_lunar_station_busMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
