import Mathlib

open Matrix
open scoped BigOperators ComplexOrder

noncomputable def tau (n k : ℕ) [NeZero n] : Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin n) (Fin n) ℂ :=
  ((n : ℂ) - k) • ((Matrix.diagonalLinearMap (Fin n) ℂ ℂ) ∘ₗ
    (Matrix.diagLinearMap (Fin n) ℂ ℂ)) +
    (∑ i ∈ Finset.Icc 1 k, ((Matrix.diagonalLinearMap (Fin n) ℂ ℂ) ∘ₗ
      (Matrix.diagLinearMap (Fin n) ℂ ℂ)) ∘ₗ ((LinearMap.mulLeft ℂ ((Matrix.of fun a b : Fin n => if a = b + 1 then 1 else 0) ^ i)) ∘ₗ
    (LinearMap.mulRight ℂ (((Matrix.of fun a b : Fin n => if a = b + 1 then 1 else 0) ^ i)ᴴ)))) - LinearMap.id

noncomputable def hadamardMap (n : ℕ) (v : Fin n → ℂ) :
    Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin n) (Fin n) ℂ where
  toFun X := (Matrix.vecMulVec v (star v)) ⊙ X
  map_add' X Y := by
    ext i j
    simp [Matrix.hadamard, mul_add]
  map_smul' c X := by
    ext i j
    simp [Matrix.hadamard]
    ring

noncomputable def vr (n r : ℕ) (j : Fin n) : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I * r * ((j : ℕ) : ℂ) / 3) / Real.sqrt n

def mapIsPositive {n : ℕ}
    (f : Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin n) (Fin n) ℂ) : Prop :=
  ∀ X, X.PosSemidef → (f X).PosSemidef

def IsLambdaMax (n k : ℕ) [NeZero n] (v : Fin n → ℂ) (lam : ℝ) : Prop :=
  IsGreatest {l : ℝ | 0 ≤ l ∧ mapIsPositive (tau n k - (l : ℂ) • hadamardMap n v)} lam

def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ) [NeZero n], 1 ≤ k → k < n → Nat.gcd n k = 3 →
    ∀ α β : ℂ, ‖α‖ ^ 2 + ‖β‖ ^ 2 = 1 → ‖α‖ = ‖β‖ →
      IsLambdaMax n k (fun j => α * vr n 1 j + β * vr n 2 j)
        ((n : ℝ) - k + ((n : ℝ) - 3) / ((n : ℝ) - 2 / 3 * k))
