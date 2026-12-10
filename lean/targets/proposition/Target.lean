import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Permanent

/-- Horizontal concatenation of two copies of A, with distinct column indices. -/
def kahnDoubleColumns {F : Type*} {n : ℕ} (A : Matrix (Fin n) (Fin n) F) :
    Matrix (Fin n) (Fin n ⊕ Fin n) F :=
  fun i j => Sum.elim (A i) (A i) j

/-- Conjecture 26: some n-column square submatrix of AA has nonzero permanent. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type*) [Field F] (n : ℕ) (A : Matrix (Fin n) (Fin n) F),
    A.det ≠ 0 →
      ∃ c : Fin n ↪ (Fin n ⊕ Fin n),
        Matrix.permanent ((kahnDoubleColumns A).submatrix
          (fun i : Fin n => i) (fun j : Fin n => c j)) ≠ 0
