import Mathlib

/-- Linear extensions of the ambient poset, encoded by zero-based positions. -/
noncomputable def AiresKahnIdeal.linearExtensions (P : Type*) [Fintype P] [PartialOrder P] :
    Finset (P → Fin (Fintype.card P)) := by
  classical
  exact Finset.univ.filter (fun f => Function.Bijective f ∧ StrictMono f)

/-- The mean one-based rank in the uniform linear extension of the ambient poset. -/
noncomputable def AiresKahnIdeal.expectedRank {P : Type*} [Fintype P] [PartialOrder P]
    (x : P) : ℝ :=
  let extensions := AiresKahnIdeal.linearExtensions P
  (extensions.sum fun f => ((f x).val : ℝ) + 1) / (extensions.card : ℝ)

/-- Elements of the given finite set with no strictly greater element in that set. -/
noncomputable def AiresKahnIdeal.maximalElements {P : Type*} [PartialOrder P]
    (A : Finset P) : Finset P := by
  classical
  exact A.filter (fun x => ∀ y ∈ A, ¬ x < y)

/-- Aires and Kahn, Conjecture 2.11, equation (14). -/
def wishpool_target_prop : Prop :=
  ∀ (P : Type*) [Fintype P] [PartialOrder P] (A : Finset P),
    A.Nonempty →
    (∀ {x y : P}, x ≤ y → y ∈ A → x ∈ A) →
    ∃ x ∈ A,
      (A.card : ℝ) - ((AiresKahnIdeal.maximalElements A).card : ℝ) + 1 ≤
        AiresKahnIdeal.expectedRank x
