import Mathlib

open scoped BigOperators

/-- Ordered tuples of positive bases. Each base is at most the represented integer. -/
noncomputable def erdos322RepresentationCount (k n : ℕ) : ℕ :=
  ((Finset.univ : Finset (Fin k → Fin (n + 1))).filter
    (fun a => (∀ i, 0 < (a i : ℕ)) ∧ (∑ i, (a i : ℕ) ^ k) = n)).card

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 3 ≤ k → ∃ c : ℝ, 0 < c ∧
    Set.Infinite {n : ℕ | (n : ℝ) ^ c < (erdos322RepresentationCount k n : ℝ)}
