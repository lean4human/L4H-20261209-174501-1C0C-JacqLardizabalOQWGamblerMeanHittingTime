import Mathlib

open scoped BigOperators ComplexOrder Matrix ENNReal

/-- Branch operator in time order, with the last step composed on the left. -/
noncomputable def JacqLardizabalOQW.wordOperator
    (l r : Matrix (Fin 2) (Fin 2) ℂ) (w : List Bool) : Matrix (Fin 2) (Fin 2) ℂ :=
  (w.map (fun b => if b then r else l)).reverse.prod

/-- Position after the first t steps, with true meaning a step to the right. -/
def JacqLardizabalOQW.position (k : ℕ) (w : List Bool) (t : ℕ) : ℤ :=
  (k : ℤ) + ((w.take t).map (fun b => if b then (1 : ℤ) else -1)).sum

/-- The last step reaches a boundary and all strict prefixes stay in the interior. -/
def JacqLardizabalOQW.firstAbsorbs (m k : ℕ) (w : List Bool) : Prop :=
  (∀ t, t < w.length →
    0 < JacqLardizabalOQW.position k w t ∧ JacqLardizabalOQW.position k w t < (m : ℤ)) ∧
    (JacqLardizabalOQW.position k w w.length = 0 ∨
      JacqLardizabalOQW.position k w w.length = (m : ℤ))

/-- Probability of first absorption at step n, summed over the corresponding branches. -/
noncomputable def JacqLardizabalOQW.absorbedMass (l r : Matrix (Fin 2) (Fin 2) ℂ) (m k : ℕ)
    (ρ : Matrix (Fin 2) (Fin 2) ℂ) (n : ℕ) : ℝ := by
  classical
  exact (((List.replicate n [false, true]).sections).map (fun w =>
    if JacqLardizabalOQW.firstAbsorbs m k w then
      (Matrix.trace (JacqLardizabalOQW.wordOperator l r w * ρ *
        (JacqLardizabalOQW.wordOperator l r w)ᴴ)).re else 0)).sum

/-- First-absorption series with each probability weighted by its step number. -/
noncomputable def JacqLardizabalOQW.meanHittingTime (l r : Matrix (Fin 2) (Fin 2) ℂ) (m k : ℕ)
    (ρ : Matrix (Fin 2) (Fin 2) ℂ) : ℝ≥0∞ :=
  ∑' n : ℕ, (n : ℝ≥0∞) * ENNReal.ofReal (JacqLardizabalOQW.absorbedMass l r m k ρ n)

/-- Positive semidefinite complex matrix of trace one. -/
def JacqLardizabalOQW.IsDensity (ρ : Matrix (Fin 2) (Fin 2) ℂ) : Prop :=
  ρ.PosSemidef ∧ Matrix.trace ρ = 1

/-- The proposed universal formula in Jacq and Lardizabal, Remark 5.3. -/
def wishpool_target_prop : Prop :=
  ∀ l r : Matrix (Fin 2) (Fin 2) ℂ, lᴴ * l + rᴴ * r = 1 →
    ∀ m : ℕ, 3 ≤ m → ∃ h j : ℕ → ℕ → ℝ,
      (∀ k, 1 ≤ k → k ≤ m - 1 → j m k = -j m (m - k)) ∧
      ∀ k, 1 ≤ k → k ≤ m - 1 → ∀ ρ : Matrix (Fin 2) (Fin 2) ℂ,
        JacqLardizabalOQW.IsDensity ρ →
        JacqLardizabalOQW.meanHittingTime l r m k ρ ≠ ⊤ ∧
        (JacqLardizabalOQW.meanHittingTime l r m k ρ).toReal =
          1 + h m (m - k) * (ρ 0 0).re + h m k * (ρ 1 1).re + j m k * (ρ 0 1).re
