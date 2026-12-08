import Mathlib.Data.Rat.Defs
import Mathlib.GroupTheory.Complement
import Mathlib.GroupTheory.Index

/-- The subsets of `G` that meet each left and each right coset of `H` exactly once. -/
def ALMCommonTransversals {G : Type} [Group G] (H : Subgroup G) : Type :=
  {T : Set G // Subgroup.IsComplement T (H : Set G) ∧
    Subgroup.IsComplement (H : Set G) T}

/-- The probability that a uniformly chosen left transversal of `H` is two-sided. -/
noncomputable def almCommonTransversalProbability {G : Type} [Group G] [Finite G]
    (H : Subgroup G) : ℚ :=
  (Nat.card (ALMCommonTransversals H) : ℚ) / (Nat.card H : ℚ) ^ H.index

/-- Problem 5.2 of Aivazidis, Loukaki and Müller. The join `H ⊔ N` is `HN`
when `N` is normal. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (H N : Subgroup G),
    N.Normal → almCommonTransversalProbability H ≤ almCommonTransversalProbability (H ⊔ N)
