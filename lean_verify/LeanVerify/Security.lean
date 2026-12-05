import LeanVerify.Invariants
namespace LeanVerify
theorem kary_mullis_ai_curve_price_nonzero (supply : Nat) :
    kary_mullis_aiCurvePrice supply > 0 := by
  unfold kary_mullis_aiCurvePrice kary_mullis_aiInitialPrice
  omega

theorem kary_mullis_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : kary_mullis_aiDisburse st caller amt = none := by
  simp [kary_mullis_aiDisburse, hAuth]

theorem kary_mullis_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : kary_mullis_aiDisburse st caller amt = none := by
  unfold kary_mullis_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
