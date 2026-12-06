import LeanVerify.Security
namespace LeanVerify
theorem gateway_lunar_station_bus_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : gateway_lunar_station_busMint st amt val = some st') :
    st'.totalSupply <= gateway_lunar_station_busMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold gateway_lunar_station_busMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem gateway_lunar_station_bus_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : gateway_lunar_station_busMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold gateway_lunar_station_busMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
