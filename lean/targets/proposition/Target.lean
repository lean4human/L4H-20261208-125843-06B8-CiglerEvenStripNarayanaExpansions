import Mathlib.Algebra.Polynomial.Basic

open Polynomial

/-- The height after the first `k` steps, with true for up and false for down. -/
def CiglerEvenStrip.heightAfter (p : List Bool) (k : ℕ) : ℤ :=
  ((p.take k).map fun b => if b then (1 : ℤ) else -1).sum

open CiglerEvenStrip

/-- A Dyck path in the strip `0 ≤ y ≤ h` stays in the strip and ends at zero. -/
def CiglerEvenStrip.IsStripDyck (h : ℕ) (p : List Bool) : Prop :=
  (∀ k ≤ p.length, 0 ≤ heightAfter p k ∧ heightAfter p k ≤ h) ∧ heightAfter p p.length = 0

/-- Each up-step has weight one. Each down-step has weight τ at its arrival height. -/
noncomputable def CiglerEvenStrip.weight (τ : ℕ → ℤ[X]) (p : List Bool) : ℤ[X] :=
  ((List.range p.length).map fun i =>
    if p.getD i true then 1 else τ (heightAfter p (i + 1)).toNat).prod

/-- The total weight of all strip Dyck paths of semilength n. -/
noncomputable def CiglerEvenStrip.stripSum (τ : ℕ → ℤ[X]) (h n : ℕ) : ℤ[X] := by
  classical
  exact ∑ f : Fin (2 * n) → Bool, if IsStripDyck h (List.ofFn f) then weight τ (List.ofFn f) else 0

/-- The number of strip Dyck paths of semilength j. -/
noncomputable def CiglerEvenStrip.stripCount (h j : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter fun f : Fin (2 * j) → Bool => IsStripDyck h (List.ofFn f)).card

/-- Narayana weights 1, t, 1, t, ... . -/
noncomputable def CiglerEvenStrip.tauPlus (k : ℕ) : ℤ[X] :=
  if k % 2 = 0 then 1 else X

/-- The q = -1 weights 1, t, -1, -t, ... . -/
noncomputable def CiglerEvenStrip.tauMinus (k : ℕ) : ℤ[X] :=
  if k % 4 = 0 then 1 else if k % 4 = 1 then X else if k % 4 = 2 then -1 else -X

/-- Cigler, arXiv:2608.03363v2, Conjecture 3, both identities. -/
def wishpool_target_prop : Prop :=
  ∀ m n : ℕ, 1 ≤ m →
    stripSum tauPlus (2 * m) (n + 1) =
        ∑ j ∈ Finset.range (n / 2 + 1),
          C ((stripCount (m - 1) j * n.choose (2 * j) : ℕ) : ℤ) * X ^ j * (1 + X) ^ (n - 2 * j) ∧
      stripSum tauMinus (2 * m) (n + 1) =
        ∑ j ∈ Finset.range (n / 2 + 1),
          C ((-1) ^ j * ((stripCount (m - 1) j * (n / 2).choose j : ℕ) : ℤ)) * X ^ j *
            (1 + X) ^ (n - 2 * j)
