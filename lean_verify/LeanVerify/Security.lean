import LeanVerify.Invariants
namespace LeanVerify
theorem josiah_willard_gibbs_ai_curve_price_nonzero (supply : Nat) :
    josiah_willard_gibbs_aiCurvePrice supply > 0 := by
  unfold josiah_willard_gibbs_aiCurvePrice josiah_willard_gibbs_aiInitialPrice
  omega

theorem josiah_willard_gibbs_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : josiah_willard_gibbs_aiDisburse st caller amt = none := by
  simp [josiah_willard_gibbs_aiDisburse, hAuth]

theorem josiah_willard_gibbs_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : josiah_willard_gibbs_aiDisburse st caller amt = none := by
  unfold josiah_willard_gibbs_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
