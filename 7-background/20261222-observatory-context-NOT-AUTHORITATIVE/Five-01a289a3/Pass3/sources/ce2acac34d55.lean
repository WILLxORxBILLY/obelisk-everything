import Interaction

/-! Arbitrarily many simultaneous independent trials. Each side sees its
entire local block, including its own proposals, and may process the block
jointly. We only ask for the conjunction of all admission tests. -/
namespace Contact
open Leg Obelisk

abbrev View (I : Type) := I → Input × Rat

def leftView {p t w} {I : Type} (z : I → Trial p t w) : View I :=
  fun i => (X w (z i).e,(z i).u)
def rightView {p t w} {I : Type} (z : I → Trial p t w) : View I :=
  fun i => (Y w (z i).e,(z i).v)

variable {I M : Type} {p : Patch} {t : Fin 2} {w : Window}

/-- A cover of accepted blocks by arbitrary products of two predicates.
The witnesses need not be unique. -/
def Block (p : Patch) (t : Fin 2) (w : Window) (L R : M → View I → Prop) :=
  ∀ z : I → Trial p t w, (∃ m, L m (leftView z) ∧ R m (rightView z)) ↔
    ∀ i, result (z i)

def level (w : Window) (b : Bool) := if b then w.b else w.a

def cross (h : edge p t direct) (w : Window) (u v : I → Bool) : I → Trial p t w :=
  fun i => ⟨direct,h,level w (u i),level w (v i),by
    obtain ⟨_,_,k,_,a,_⟩ := read w
    rw [a,k]
    cases u i <;> simp [level,ends],by
    obtain ⟨_,k,_,_,_,a⟩ := read w
    rw [a,k]
    cases v i <;> simp [level,ends]⟩

theorem lowerBound (h : edge p t direct) {L R : M → View I → Prop}
    (ok : Block p t w L R) : ∃ f : (I → Bool) → M, ∀ x y, f x = f y → x = y := by
  have accept (x : I → Bool) := (ok (cross h w x x)).mpr (by
    intro i
    change IsCell (ofPair (level w (x i)) (level w (x i)) ())
    cases x i
    · exact (sites w).2.1
    · exact (sites w).2.2.1)
  let f := fun x => Classical.choose (accept x)
  have spec (x : I → Bool) := Classical.choose_spec (accept x)
  have mix (x y : I → Bool) (s : f x = f y) : ∀ i, result (cross h w x y i) := by
    apply (ok _).mp
    refine ⟨f x,(spec x).1,?_⟩
    rw [s]
    exact (spec y).2
  refine ⟨f,?_⟩
  intro x y s
  funext i
  have a := (isCell_ofPair_iff _ _ _).mp (mix x y s i)
  have b := (isCell_ofPair_iff _ _ _).mp (mix y x s.symm i)
  have g := w.gap
  change 0 < level w (x i) ∧ level w (x i) ≤ level w (y i) ∧ level w (y i) ≤ 1 at a
  change 0 < level w (y i) ∧ level w (y i) ≤ level w (x i) ∧ level w (x i) ≤ 1 at b
  cases k : x i <;> cases j : y i <;> simp [k,j,level] at a b <;> grind

theorem upperBound (p : Patch) (t : Fin 2) (w : Window) (I : Type) :
    ∃ L R : (I → Bool) → View I → Prop, Block p t w L R := by
  refine ⟨fun m x => ∀ i, first (m i) (x i).1 (x i).2,
    fun m x => ∀ i, second (m i) (x i).1 (x i).2,?_⟩
  intro z
  constructor
  · rintro ⟨m,l,r⟩ i
    exact ((two w (z i).e _ _).mp ⟨m i,l i,r i⟩).2.2
  · intro h
    have d (i : I) := (two w (z i).e _ _).mpr ⟨(z i).left,(z i).right,h i⟩
    exact ⟨fun i => Classical.choose (d i), fun i => (Classical.choose_spec (d i)).1,
      fun i => (Classical.choose_spec (d i)).2⟩

theorem constantMode (h : Covers p 1) (w : Window) (I : Type) :
    ∃ L R : Unit → View I → Prop, Block p 1 w L R := by
  refine ⟨fun _ _ => True,fun _ _ => True,?_⟩
  intro z
  constructor
  · intro _ i
    apply (corners w (z i).e _ _ (z i).left (z i).right).mpr
    rintro ⟨e,_⟩
    have k := (z i).full
    rw [e] at k
    have := (shortcut p 1 h).mp k
    contradiction
  · exact fun _ => ⟨(),trivial,trivial⟩

/-- For any encoding into messages with a single receiver, message classes
and their acceptance tests supply such a cover. -/
theorem oneWay (h : Covers p 0) (send : View I → M) (accept : M → View I → Prop)
    (ok : ∀ z : I → Trial p 0 w, accept (send (leftView z)) (rightView z) ↔
      ∀ i, result (z i)) :
    ∃ f : (I → Bool) → M, ∀ x y, f x = f y → x = y := by
  apply lowerBound (w:=w) (L:=fun m x => send x = m) (R:=accept)
    ((shortcut p 0 h).mpr rfl)
  intro z
  simp [ok z]

theorem sendBits (p : Patch) (t : Fin 2) (w : Window) (I : Type) :
    ∃ send : View I → I → Bool, ∃ accept : (I → Bool) → View I → Prop,
      ∀ z : I → Trial p t w, accept (send (leftView z)) (rightView z) ↔
      ∀ i, result (z i) := by
  refine ⟨fun x i => decide ((x i).2 = w.b),fun m y => ∀ i, m i = true → (y i).2 = w.b,?_⟩
  intro z
  apply forall_congr'
  intro i
  change (decide ((z i).u = w.b) = true → (z i).v = w.b) ↔ IsCell (ofPair (z i).u (z i).v ())
  rw [decide_eq_true_eq,isCell_ofPair_iff]
  have := range (z i)
  have := w.gap
  have := w.pos
  have := w.last
  grind

end Contact
#print axioms Contact.lowerBound
#print axioms Contact.upperBound
#print axioms Contact.constantMode
#print axioms Contact.oneWay
#print axioms Contact.sendBits
