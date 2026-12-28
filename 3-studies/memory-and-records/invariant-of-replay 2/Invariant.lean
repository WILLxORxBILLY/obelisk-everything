import Unbounded
import Persistence
import Root

/-! The largest part of the observable future distinguishable by
persistent binary comparisons. No property of the dynamics is assumed.
Deleting a double word is a rule on conserved tests, never an assertion
that the experiment itself replays. -/
namespace ChangeQuestion.Invariant
open Return Record Triangle Factor Cut Persistence Separation
set_option autoImplicit false
variable {Q S : Type} (M : Machine Q S) (s : S)

inductive Fuse : List Q → List Q → Prop where
  | observed {u v} : Same M (go M s u) (go M s v) → Fuse u v
  | erase (u w) : Fuse (u ++ w ++ w) u
  | symm {u v} : Fuse u v → Fuse v u
  | trans {u v w} : Fuse u v → Fuse v w → Fuse u w
  | append {u v} : Fuse u v → ∀ w, Fuse (u ++ w) (v ++ w)

def quotient : Relation Q where
  eq := Fuse M s
  refl _ := .observed (same_refl M _)
  symm := Fuse.symm
  trans := Fuse.trans
  right := Fuse.append
  square := Fuse.erase

variable {M s} {u v : List Q}
theorem prefixing (h : Fuse M s u v) (a : List Q) : Fuse M s (a ++ u) (a ++ v) :=
  .trans ((quotient M s).commute a u)
    (.trans (.append h a) ((quotient M s).commute v a))

theorem silent (p : Fuse M s u v) (f : Q → Bool) (obs : readable M s f) :
    parity f u = parity f v := by
  induction p with
  | observed e => exact obs _ _ e
  | erase => simp [parity_append]
  | symm _ ih => exact ih.symm
  | trans _ _ a b => exact a.trans b
  | append _ _ ih => rw [parity_append,parity_append,ih]

/-- A difference survives all forced identifications precisely when
some observable binary test persistently distinguishes the histories. -/
theorem witness (ne : ¬ Fuse M s u v) :
    ∃ D : Test Q, Binary D ∧ Persists D ∧ Observable M s D ∧ D u v = true := by
  let R := quotient M s
  let z := u ++ v
  have apart : ¬ R.eq [] z := by
    intro e
    exact ne ((R.cancel u v v).mp (R.trans (R.symm e) (R.symm (R.square [] v))))
  obtain ⟨T,inc,out,atoms⟩ := Relation.two_classes z apart
  have b : Binary T.test := (binary_iff _).mpr ⟨T.bit,fun _ _ => rfl⟩
  refine ⟨T.test,b,(rigid _ b).mpr (T.preserved z atoms),?_,?_⟩
  · intro i j a c e g
    unfold Relation.test
    rw [T.constant (inc (Fuse.observed e)),T.constant (inc (Fuse.observed g))]
  · have ne' : T.bit u ≠ T.bit v := by
      intro e
      have eq := (T.bit_eq z atoms u v).mp e
      exact out (T.symm (T.trans (T.right eq v) (T.square [] v)))
    unfold Relation.test
    revert ne'
    cases T.bit u <;> cases T.bit v <;> decide

theorem complete : Fuse M s u v ↔ Linked M s u v := by
  constructor
  · intro h
    exact (linked_iff u v).mpr (silent h)
  · intro h
    apply Classical.byContradiction
    intro ne
    obtain ⟨D,b,p,o,e⟩ := witness ne
    have k : D u v = D [] [] := h D ⟨b,(rigid _ b).mp p,o⟩ [] []
    have d := b [] [] []
    rw [Bool.xor_self] at d
    exact Bool.noConfusion (d.trans (k.symm.trans e))

/-- No return premise. This one class determines the joint values
of every persistent binary difference. -/
theorem pair {a b : List Q} :
    Fuse M s (u ++ v) (a ++ b) ↔
    ∀ D : Test Q, Binary D → Persists D → Observable M s D → D u v = D a b := by
  rw [complete,linked_iff]
  constructor
  · intro h D x y z
    obtain ⟨f,read,rfl⟩ := (characterize D).mp ⟨x,y,z⟩
    have e := h f read
    rw [parity_append,parity_append] at e
    exact e
  · intro h f read
    obtain ⟨x,y,z⟩ := (characterize _).mpr ⟨f,read,rfl⟩
    rw [parity_append,parity_append]
    exact h _ x y z

theorem faithful :
    (∀ a b, Fuse M s a b → Same M (go M s a) (go M s b)) ↔ Replay M s := by
  simp only [complete]
  exact Unbounded.equivalence

/-- Replay solely from the origin identifies the maximal binary
quotient with the one controlling all observable pair invariants. -/
theorem at_origin (rp : Root.Replay M s) : Fuse M s u v ↔ Root.R M s u v := by
  constructor
  · intro p
    induction p with
    | observed e => exact .agree e
    | erase u w => exact Root.right_cancel rp u w
    | symm _ ih => exact ih.symm
    | trans _ _ i j => exact i.trans j
    | append _ w ih => exact ih.right w
  · intro p
    induction p with
    | agree e => exact .observed e
    | symm _ ih => exact ih.symm
    | trans _ _ i j => exact i.trans j
    | left a _ ih => exact prefixing ih a

theorem operational (rp : Root.Replay M s) :
    Linked M s u v ↔ Root.Loop M s (u ++ v) := by
  rw [← complete,at_origin rp,Root.test rp]

theorem all_pairs (rp : Root.Replay M s) (a b : List Q) :
    (∀ D : Test Q, Binary D → Persists D → Observable M s D → D u v = D a b) ↔
    ∀ F : List Q → List Q → Prop, Observable M s F →
      (∀ i j k, F (i ++ k) (j ++ k) = F i j) → (F u v ↔ F a b) := by
  rw [← pair,at_origin rp,Root.test rp,Root.complete rp]

end ChangeQuestion.Invariant
#print axioms ChangeQuestion.Invariant.prefixing
#print axioms ChangeQuestion.Invariant.silent
#print axioms ChangeQuestion.Invariant.witness
#print axioms ChangeQuestion.Invariant.complete
#print axioms ChangeQuestion.Invariant.pair
#print axioms ChangeQuestion.Invariant.faithful
#print axioms ChangeQuestion.Invariant.at_origin
#print axioms ChangeQuestion.Invariant.operational
#print axioms ChangeQuestion.Invariant.all_pairs
