import Mathlib.Analysis.Matrix.Order

open Matrix
open scoped ComplexOrder

def LMTQ93.pickMatrix {X : Type} (k : Matrix X X ℂ) {n m : ℕ}
    (z : Fin n → X) (W : Fin n → Matrix (Fin m) (Fin m) ℂ) :
    Matrix (Fin n × Fin m) (Fin n × Fin m) ℂ :=
  fun p q => ((1 - W p.1 * (W q.1).conjTranspose) p.2 q.2) * k (z p.1) (z q.1)

def LMTQ93.IsContractiveMultiplier {X : Type} (ell : Matrix X X ℂ) (m : ℕ)
    (Phi : X → Matrix (Fin m) (Fin m) ℂ) : Prop :=
  Matrix.PosSemidef (fun p q : X × Fin m =>
    ((1 - Phi p.1 * (Phi q.1).conjTranspose) p.2 q.2) * ell p.1 q.1)

def LMTQ93.CompletePseudoPick {X : Type} (k ell : Matrix X X ℂ) : Prop :=
  ∀ (n : ℕ), 0 < n → ∀ (m : ℕ), 0 < m →
    ∀ (z : Fin n → X) (W : Fin n → Matrix (Fin m) (Fin m) ℂ),
      (LMTQ93.pickMatrix k z W).PosSemidef →
      ∃ Phi : X → Matrix (Fin m) (Fin m) ℂ,
        LMTQ93.IsContractiveMultiplier ell m Phi ∧ ∀ i : Fin n, Phi (z i) = W i

def wishpool_target_prop : Prop :=
  ∀ (X : Type) (k ell : Matrix X X ℂ),
    k.PosSemidef → ell.PosSemidef →
    (∀ (x y : X), k x y ≠ 0) → LMTQ93.CompletePseudoPick k ell →
    Matrix.PosSemidef (fun x y : X => ell x y / k x y)
