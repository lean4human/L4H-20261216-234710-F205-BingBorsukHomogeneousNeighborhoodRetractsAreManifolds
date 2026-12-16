import Mathlib

/-- Every finite open cover has a finite open refinement of multiplicity at most (n + 1). -/
def bingBorsukCoveringDimensionAtMost (X : Type) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∀ (cover : Set (Set X)), cover.Finite →
    (∀ U ∈ cover, IsOpen U) → ⋃₀ cover = Set.univ →
    ∃ refinement : Set (Set X),
      refinement.Finite ∧
      (∀ V ∈ refinement, IsOpen V) ∧
      ⋃₀ refinement = Set.univ ∧
      (∀ V ∈ refinement, ∃ U ∈ cover, V ⊆ U) ∧
      ∀ x : X, {V ∈ refinement | x ∈ V}.encard ≤ (n + 1 : ℕ)

/-- Each metrizable closed embedding has a continuous left inverse on an open neighbourhood. -/
def bingBorsukIsMetrizableANR (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] [TopologicalSpace.MetrizableSpace Y]
      (e : X → Y), Topology.IsClosedEmbedding e →
    ∃ U : Set Y, IsOpen U ∧
      ∃ (containsImage : ∀ x : X, e x ∈ U) (r : U → X),
        Continuous r ∧ ∀ x : X, r ⟨e x, containsImage x⟩ = x

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X],
    Nonempty X →
    TopologicalSpace.SeparableSpace X →
    (∀ x y : X, ∃ h : Homeomorph X X, h x = y) →
    bingBorsukIsMetrizableANR X →
    bingBorsukCoveringDimensionAtMost X n →
    (∀ m : ℕ, m < n → ¬ bingBorsukCoveringDimensionAtMost X m) →
    Nonempty (ChartedSpace (Fin n → ℝ) X)
