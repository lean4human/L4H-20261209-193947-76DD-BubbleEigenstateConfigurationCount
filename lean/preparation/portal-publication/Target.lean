import Mathlib

open scoped BigOperators

/-- Clockwise distances between distinct centres are at least five sites.
The quantification over ordered pairs imposes the condition in both directions. -/
def BubbleEigenstateConfigurationCount.Admissible (L : ℕ) (B : Finset (Fin L)) : Prop :=
  ∀ a ∈ B, ∀ b ∈ B, a ≠ b →
    5 ≤ if a.val < b.val then b.val - a.val else L + b.val - a.val

/-- Count centre sets and their subsets of centres labelled X; all other centres are Y. -/
noncomputable def BubbleEigenstateConfigurationCount.bubbleCount (L : ℕ) (E : ℤ) : ℕ := by
  classical
  exact ∑ B ∈ (Finset.univ : Finset (Finset (Fin L))).filter (BubbleEigenstateConfigurationCount.Admissible L),
    (B.powerset.filter (fun x => 2 * (x.card : ℤ) - B.card = E)).card

/-- The closed form counts placements without identifying translations. -/
def wishpool_target_prop : Prop :=
  ∀ L : ℕ, 5 ≤ L → ∀ E : ℤ,
    (BubbleEigenstateConfigurationCount.bubbleCount L E : ℤ) = (if E = 0 then 1 else 0) +
      ∑ n ∈ Finset.Icc 1 (L / 5),
        ((L * (L - 4 * n - 1).choose (n - 1) / n : ℕ) : ℤ) *
          (if ((n : ℤ) + E) % 2 = 0 ∧ |E| ≤ (n : ℤ) then
            (n.choose (((n : ℤ) + E) / 2).toNat : ℤ) else 0)
