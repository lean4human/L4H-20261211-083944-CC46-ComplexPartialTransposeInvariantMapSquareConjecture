import Mathlib

open scoped ComplexOrder

def wishpool_target_prop : Prop :=
  let amplify (n r : ℕ)
      (Phi : Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin n) (Fin n) ℂ)
      (P : Matrix (Fin n × Fin r) (Fin n × Fin r) ℂ) :
      Matrix (Fin n × Fin r) (Fin n × Fin r) ℂ :=
    Matrix.of fun a b =>
      Phi (Matrix.of fun i j => P (i, a.2) (j, b.2)) a.1 b.1
  let choi (n : ℕ)
      (Phi : Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin n) (Fin n) ℂ) :
      Matrix (Fin n × Fin n) (Fin n × Fin n) ℂ :=
    Matrix.of fun a b => Phi (Matrix.single a.1 b.1 (1 : ℂ)) a.2 b.2
  let separable (n r : ℕ) (Q : Matrix (Fin n × Fin r) (Fin n × Fin r) ℂ) : Prop :=
    ∃ (k : ℕ) (A : Fin k → Matrix (Fin n) (Fin n) ℂ)
      (B : Fin k → Matrix (Fin r) (Fin r) ℂ),
      (∀ t, (A t).PosSemidef ∧ (B t).PosSemidef) ∧
      Q = Finset.univ.sum (fun t => Matrix.kroneckerMap (fun x y : ℂ => x * y) (A t) (B t))
  ∀ (n : ℕ), 0 < n →
    ∀ (Phi : Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin n) (Fin n) ℂ),
      (∀ (s : ℕ), 0 < s →
        ∀ (P : Matrix (Fin n × Fin s) (Fin n × Fin s) ℂ),
          P.PosSemidef → (amplify n s Phi P).PosSemidef) →
      (∀ (a b : Fin n × Fin n), choi n Phi (b.1, a.2) (a.1, b.2) = choi n Phi a b) →
      ∀ (r : ℕ), 0 < r →
        ∀ (P : Matrix (Fin n × Fin r) (Fin n × Fin r) ℂ),
          P.PosSemidef → separable n r (amplify n r (Phi.comp Phi) P)
