import Mathlib

/-- The ordinary real bilateral series in Bala's OEIS conjecture. -/
def wishpool_target_prop : Prop :=
  ∀ (x : ℝ) (a : {a : ℝ // a ≠ 0}), |x| < 1 → |(a : ℝ)| < 1 →
    let b : {n : ℤ // n ≠ 0} → ℝ :=
      fun n => (x - (a : ℝ) ^ (n : ℤ)) ^ (n : ℤ) / (n : ℤ)
    Summable (fun n => ‖b n‖) ∧ HasSum b (-Real.log (1 - x))
