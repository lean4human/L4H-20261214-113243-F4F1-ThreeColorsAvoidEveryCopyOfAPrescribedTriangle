import Mathlib.Basic.Real.Basic

def toppSqDist (u v : ℝ × ℝ) : ℝ :=
  (u.1 - v.1)^2 + (u.2 - v.2)^2

def wishpool_target_prop : Prop :=
  ∀ a b c : ℝ × ℝ,
    (b.1 - a.1) * (c.2 - a.2) ≠ (b.2 - a.2) * (c.1 - a.1) →
    ∃ color : ℝ × ℝ → Fin 3,
      ∀ x y z : ℝ × ℝ,
        toppSqDist x y = toppSqDist a b →
        toppSqDist y z = toppSqDist b c →
        toppSqDist z x = toppSqDist c a →
        ¬ (color x = color y ∧ color y = color z)
