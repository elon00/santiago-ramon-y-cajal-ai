import LeanVerify.Invariants
namespace LeanVerify
theorem santiago_ramon_y_cajal_ai_curve_price_nonzero (supply : Nat) :
    santiago_ramon_y_cajal_aiCurvePrice supply > 0 := by
  unfold santiago_ramon_y_cajal_aiCurvePrice santiago_ramon_y_cajal_aiInitialPrice
  omega

theorem santiago_ramon_y_cajal_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : santiago_ramon_y_cajal_aiDisburse st caller amt = none := by
  simp [santiago_ramon_y_cajal_aiDisburse, hAuth]

theorem santiago_ramon_y_cajal_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : santiago_ramon_y_cajal_aiDisburse st caller amt = none := by
  unfold santiago_ramon_y_cajal_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
