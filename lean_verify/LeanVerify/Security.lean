import LeanVerify.Invariants
namespace LeanVerify
theorem galen_of_pergamon_ai_curve_price_nonzero (supply : Nat) :
    galen_of_pergamon_aiCurvePrice supply > 0 := by
  unfold galen_of_pergamon_aiCurvePrice galen_of_pergamon_aiInitialPrice
  omega

theorem galen_of_pergamon_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : galen_of_pergamon_aiDisburse st caller amt = none := by
  simp [galen_of_pergamon_aiDisburse, hAuth]

theorem galen_of_pergamon_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : galen_of_pergamon_aiDisburse st caller amt = none := by
  unfold galen_of_pergamon_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
