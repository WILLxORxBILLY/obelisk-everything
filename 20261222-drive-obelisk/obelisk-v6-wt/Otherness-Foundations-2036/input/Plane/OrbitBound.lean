import QuarterBound

/-! Passage from points to distinct triples for a common linear cycle.
Representatives are explicit. For the upper bound they need not exhaust
the space. Pairwise disjointness is encoded by injective indexing. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Return.Quarter
variable {V I : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V} {J : V →ₗ[F] V}

def Cycles (J : V →ₗ[F] V) := ∀ x : V, J (J x) = x + J x

theorem rotates (a : B.IsAlt) (cycle : Cycles J) (x : V) :
    score B J (J x) = score B J x := by
  unfold score
  rw [cycle x,map_add,a.self_eq_zero,add_zero,symm a (J x) x]

theorem third_power (cycle : Cycles J) (x : V) : J (J (J x)) = x := by
  rw [cycle (J x),cycle x,add_comm x,← add_assoc,double,zero_add]

theorem flat_cycle (a : B.IsAlt) (cycle : Cycles J)
    (off : ∀ u v, polar B J u v = 0) (x : V) : score B J x = 0 := by
  have h := rotates a cycle (J x)
  rw [cycle x,split,rotates a cycle x,off,double,zero_add] at h
  exact h.symm

/-- All three comparisons have the same value. -/
theorem line (a : B.IsAlt) (cycle : Cycles J) (x : V) :
    B x (J x) = score B J x ∧ B (J x) (x+J x) = score B J x ∧
    B (x+J x) x = score B J x := by
  refine ⟨rfl,?_,?_⟩
  · rw [← cycle x]
    exact rotates a cycle x
  · rw [map_add,LinearMap.add_apply,a.self_eq_zero,zero_add,symm a (J x) x]
    rfl

def visit (J : V →ₗ[F] V) (x : V) (i : Fin 3) :=
  if i = 0 then x else if i = 1 then J x else J (J x)

theorem same (a : B.IsAlt) (cycle : Cycles J) (x : V) (i : Fin 3) :
    score B J (visit J x i) = score B J x := by
  unfold visit
  split
  · rfl
  split
  · exact rotates a cycle x
  exact (rotates a cycle (J x)).trans (rotates a cycle x)

variable [Fintype V] [Fintype I]

def activeLines (B : LinearMap.BilinForm F V) (J : V →ₗ[F] V) (p : I → V) :=
  Fintype.card {i : I // score B J (p i) = 1}

def enumerate (J : V →ₗ[F] V) (p : I → V) (r : I × Fin 3) : V := visit J (p r.1) r.2

def positive (a : B.IsAlt) (cycle : Cycles J) (p : I → V)
    (r : {i : I // score B J (p i) = 1} × Fin 3) : {x : V // score B J x = 1} :=
  ⟨visit J (p r.1.val) r.2,(same a cycle _ _).trans r.1.property⟩

omit [Fintype V] [Fintype I] in
theorem positive_inj (a : B.IsAlt) (cycle : Cycles J) (p : I → V)
    (disjoint : Function.Injective (enumerate J p)) :
    Function.Injective (positive a cycle p) := by
  intro x y e
  have h : (x.1.val,x.2) = (y.1.val,y.2) :=
    disjoint (congrArg Subtype.val e)
  exact Prod.ext (Subtype.ext (Prod.mk.inj h).1) (Prod.mk.inj h).2

theorem points (a : B.IsAlt) (cycle : Cycles J) (p : I → V)
    (disjoint : Function.Injective (enumerate J p)) :
    activeLines B J p * 3 ≤ count B J := by
  have h := Fintype.card_le_of_injective (positive a cycle p) (positive_inj a cycle p disjoint)
  rw [Fintype.card_prod,Fintype.card_fin] at h
  exact h

theorem counts (a : B.IsAlt) (cycle : Cycles J) (p : I → V)
    (disjoint : Function.Injective (enumerate J p))
    (cover : ∀ x : V, x ≠ 0 → ∃ r, enumerate J p r = x) :
    activeLines B J p * 3 = count B J := by
  have onto : Function.Surjective (positive a cycle p) := by
    intro x
    have nx : x.val ≠ 0 := by
      intro h
      have z := x.property
      rw [h,score,map_zero,LinearMap.zero_apply] at z
      exact zero_ne_one z
    obtain ⟨⟨i,j⟩,h⟩ := cover x.val nx
    have hi : score B J (p i) = 1 := by
      rw [← same a cycle (p i) j]
      exact (congrArg (score B J) h).trans x.property
    exact ⟨(⟨i,hi⟩,j),Subtype.ext h⟩
  have eq := Fintype.card_congr (Equiv.ofBijective (positive a cycle p)
    ⟨positive_inj a cycle p disjoint,onto⟩)
  rw [Fintype.card_prod,Fintype.card_fin] at eq
  exact eq

theorem line_bound (a : B.IsAlt) (cycle : Cycles J) (p : I → V)
    (disjoint : Function.Injective (enumerate J p)) :
    4 * activeLines B J p ≤ Fintype.card V := by
  have h := points a cycle p disjoint
  have k := bound B J
  omega

theorem sixty_four [FiniteDimensional F V] (dim : Module.finrank F V = 8)
    (a : B.IsAlt) (cycle : Cycles J) (p : I → V)
    (disjoint : Function.Injective (enumerate J p)) :
    count B J ≤ 192 ∧ activeLines B J p ≤ 64 := by
  have m := size8 dim
  have h := line_bound a cycle p disjoint
  exact ⟨bound256 B J m,by omega⟩

end Otherness.Return.Quarter
#print axioms Otherness.Return.Quarter.flat_cycle
#print axioms Otherness.Return.Quarter.line
#print axioms Otherness.Return.Quarter.points
#print axioms Otherness.Return.Quarter.counts
#print axioms Otherness.Return.Quarter.line_bound
#print axioms Otherness.Return.Quarter.sixty_four
