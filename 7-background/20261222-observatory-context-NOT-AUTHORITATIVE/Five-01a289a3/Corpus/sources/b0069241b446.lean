import Circular
namespace Identity
open Reality Circular Obelisk
set_option autoImplicit false
variable {X M : Type}

-- Nonempty difference on a silent diagonal ensures two genuinely different rows.
theorem distinct (B : Rel X) (silent : ∀ x, ¬ B x x)
    {x y : X} (h : B x y) : B x ≠ B y := by
  intro eq
  exact silent y (Eq.mp (congrFun eq y) h)

-- Forgetting labels, can B be defined on the attained R-profiles themselves?
def Profile (R : Rel X) := {r // ∃ x, R x = r}
def cls (R : Rel X) (x : X) : Profile R := ⟨R x,x,rfl⟩
def descends (B R : Rel X) :=
  ∃ d : Rel (Profile R), ∀ x y, d (cls R x) (cls R y) ↔ B x y

theorem quotient_iff (B R : Rel X) (sym : ∀ x y, B x y → B y x) :
    descends B R ↔ Recovers R B := by
  constructor
  · rintro ⟨d,h⟩
    rw [Recovers,recovery_iff_constant_on_fibres]
    intro x u eq
    have e : cls R x = cls R u := Subtype.ext eq
    funext y
    apply propext
    rw [← h,← h,e]
  · intro recover
    have same := (recovery_iff_constant_on_fibres R B).mp recover
    have pair : Recovers (fun p : X × X => (R p.1,R p.2)) (fun p => B p.1 p.2) := by
      rw [Recovers,recovery_iff_constant_on_fibres]
      rintro ⟨x,y⟩ ⟨u,v⟩ e
      obtain ⟨l,r⟩ := Prod.mk.inj e
      have a := same x u l
      have b := same y v r
      change B x y = B u v
      rw [a]
      apply propext
      constructor
      · intro k
        exact sym _ _ (Eq.mp (congrFun b u) (sym _ _ k))
      · intro k
        exact sym _ _ (Eq.mpr (congrFun b u) (sym _ _ k))
    obtain ⟨d,h⟩ := pair
    have pair_exists (p q : Profile R) : ∃ z : X × X, (R z.1,R z.2) = (p.val,q.val) := by
      obtain ⟨x,hx⟩ := p.property
      obtain ⟨y,hy⟩ := q.property
      exact ⟨(x,y),Prod.ext hx hy⟩
    refine ⟨fun p q => d ⟨(p.val,q.val),pair_exists p q⟩,?_⟩
    intro x y
    exact Iff.of_eq (h (x,y))

theorem empty_iff (B : Rel X) (silent : ∀ x, ¬ B x x) :
    Recovers (emptyR (X := X)) B ↔ ∀ x y, ¬ B x y := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  constructor
  · intro h x y e
    exact distinct B silent e (h x y rfl)
  · intro none x y _
    funext z
    exact propext (iff_of_false (none x z) (none y z))

theorem empty_repair (B : Rel X) (m : X → M) :
    Recovers (fun x => (emptyR (X := X) x,m x)) B ↔
    ∀ x y, m x = m y → B x = B y := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  exact ⟨fun h x y e => h x y (Prod.ext rfl e),fun h x y e => h x y (Prod.mk.inj e).2⟩

theorem active (B R : Rel X) (silent : ∀ x, ¬ B x x)
    (pos : ∃ x y, B x y) (recov : Recovers R B) : ∃ x y, R x y := by
  apply Classical.byContradiction
  intro none
  have eq : R = emptyR := by
    funext x y
    exact propext ⟨fun e => (none ⟨x,y,e⟩).elim,fun e => False.elim e⟩
  rw [eq] at recov
  obtain ⟨x,y,h⟩ := pos
  exact (empty_iff B silent).mp recov x y h

theorem forced (B R : Rel X) (silent : ∀ x, ¬ B x x)
    (sym : ∀ x y, B x y → B y x) (pos : ∃ x y, B x y)
    (h : solution B R) (uniform : homogeneous B R) (constituted : descends B R) :
    R = ordinary B :=
  live_unique B R h uniform (active B R silent pos ((quotient_iff B R sym).mp constituted))

-- A single relation used for both roles is a separate interpretation.
theorem single (B : Rel X) : solution B B ↔ ∀ x y, B x y → common B x y := by
  constructor
  · intro e x y h
    exact (greatest B B e x y h).2
  · intro h
    unfold solution
    funext x y
    exact propext ⟨fun w => w.1,fun w => ⟨w,h x y w⟩⟩

-- Inequality on Bool already refutes the inference from static identity alone.
example : let B : Rel Bool := fun x y => x ≠ y
          (∀ x y, B x = B y → x = y) ∧ solution B emptyR ∧ ¬ descends B emptyR := by
  intro B
  refine ⟨?_,off_fixed B,?_⟩
  · intro x y e
    exact Classical.byContradiction fun n => distinct B (fun _ h => h rfl) n e
  · intro h
    have r := (quotient_iff B emptyR (fun _ _ e => Ne.symm e)).mp h
    exact (empty_iff B (fun _ e => e rfl)).mp r false true Bool.false_ne_true

end Identity
#print axioms Identity.quotient_iff
#print axioms Identity.empty_iff
#print axioms Identity.empty_repair
#print axioms Identity.active
#print axioms Identity.forced
#print axioms Identity.single
