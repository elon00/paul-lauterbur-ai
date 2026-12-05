import LeanVerify.Invariants
namespace LeanVerify
theorem paul_lauterbur_ai_curve_price_nonzero (supply : Nat) :
    paul_lauterbur_aiCurvePrice supply > 0 := by
  unfold paul_lauterbur_aiCurvePrice paul_lauterbur_aiInitialPrice
  omega

theorem paul_lauterbur_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : paul_lauterbur_aiDisburse st caller amt = none := by
  simp [paul_lauterbur_aiDisburse, hAuth]

theorem paul_lauterbur_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : paul_lauterbur_aiDisburse st caller amt = none := by
  unfold paul_lauterbur_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
