import Mathlib

open Filter Finset
open scoped Topology

/-- Length-`n` binary words that avoid `w` as a contiguous factor. -/
def bmrAvoidingWords (w : List Bool) (n : ℕ) : Finset (List Bool) :=
  ((Finset.univ : Finset (Fin n → Bool)).image List.ofFn).filter fun u => ¬ w <:+: u

/-- Average proportion of ones among the length-`n` words avoiding `w`. -/
noncomputable def bmrRho (w : List Bool) (n : ℕ) : ℝ :=
  (∑ u ∈ bmrAvoidingWords w n, (u.count true : ℝ)) /
    ((n : ℝ) * (bmrAvoidingWords w n).card)

/-- Every nonempty prefix that is also a suffix has equally many zeros and ones. -/
def bmrBalancedBorders (w : List Bool) : Prop :=
  ∀ b : List Bool, (b ≠ [] ∧ b <+: w ∧ b <:+ w) → 2 * b.count true = b.length

/-- Bóna–Maga–Richey, Conjecture 6.1, first sentence. -/
def wishpool_target_prop : Prop :=
  ∀ w : List Bool, w ≠ [] →
    (Tendsto (bmrRho w) atTop (𝓝 (1 / 2 : ℝ)) ↔ bmrBalancedBorders w)
