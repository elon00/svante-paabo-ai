import LeanVerify.Invariants
namespace LeanVerify
theorem svante_paabo_ai_curve_price_nonzero (supply : Nat) :
    svante_paabo_aiCurvePrice supply > 0 := by
  unfold svante_paabo_aiCurvePrice svante_paabo_aiInitialPrice
  omega

theorem svante_paabo_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : svante_paabo_aiDisburse st caller amt = none := by
  simp [svante_paabo_aiDisburse, hAuth]

theorem svante_paabo_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : svante_paabo_aiDisburse st caller amt = none := by
  unfold svante_paabo_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
