import Obelisk.Readings.PortAxiom
import Obelisk.Recovery

namespace Residue
open Obelisk.One
variable {P I : Type} {H : Op P}

-- Current contents of every live port, including working registers.
abbrev State (I P : Type) := I → P
structure Gate (I : Type) where
  l : I
  r : I
  t : I

-- No requirement that the three addresses differ.
noncomputable def fire [DecidableEq I] (H : Op P) (g : Gate I) (x : State I P) : State I P :=
  fun i => if i = g.t then s H (x g.l) (x g.r) (x g.t) else x i

theorem ends (h : Axiom H) (m : Room P) (x y : P) :
    s H x y x = x ∧ s H x y y = y := by
  by_cases w : x = y
  · simp [w]
  have L := (axiom_iff _).mp h
  exact ⟨L.anchor m x y w,(L.fixed m x y w y).mpr (.inr rfl)⟩

-- Closure is a predicate on ports. No execution order, stored history or
-- witness to the production of a port is part of the network state.
inductive Gen (H : Op P) (x : State I P) : P → Prop where
  | live (i : I) : Gen H x (x i)
  | build {a b z} : Gen H x a → Gen H x b → Gen H x z → Gen H x (s H a b z)

theorem lift {J : Type} {x : State I P} {y : State J P} (f : ∀ i, Gen H y (x i)) {p : P} (g : Gen H x p) :
    Gen H y p := by
  induction g with
  | live i => exact f i
  | build _ _ _ a b z => exact .build a b z

def Thin (x : State I P) := ∃ a b, ∀ i, x i = a ∨ x i = b

theorem onlyTwo (h : Axiom H) (m : Room P) {x : State I P} {a b : P}
    (f : ∀ i, x i = a ∨ x i = b) {p : P} (g : Gen H x p) : p = a ∨ p = b := by
  induction g with
  | live i => exact f i
  | build _ _ _ u v w =>
    rcases u with U|U <;> rcases v with V|V <;> rcases w with W|W <;>
      simp [U,V,W,(ends h m a b).1,(ends h m a b).2,(ends h m b a).1,(ends h m b a).2]

section Internal
variable [DecidableEq I]
theorem anchors (h : Axiom H) (m : Room P) (g : Gate I) (x : State I P) :
    fire H g x g.l = x g.l ∧ fire H g x g.r = x g.r := by
  constructor
  · by_cases e : g.l = g.t
    · simp [fire,e,(ends h m (x g.t) (x g.r)).1]
    · simp [fire,e]
  · by_cases e : g.r = g.t
    · simp [fire,e,(ends h m (x g.l) (x g.t)).2]
    · simp [fire,e]

theorem undo (h : Axiom H) (m : Room P) (g : Gate I) (x : State I P) :
    fire H g (fire H g x) = x := by
  obtain ⟨l,r⟩ := anchors h m g x
  funext i
  change (if i = g.t then s H (fire H g x g.l) (fire H g x g.r) (fire H g x g.t)
    else fire H g x i) = x i
  rw [l,r]
  by_cases e : i = g.t <;> simp [e,fire,((axiom_iff H).mp h).twice]

theorem forward (g : Gate I) (x : State I P) (i : I) : Gen H x (fire H g x i) := by
  unfold fire
  split
  · exact .build (.live g.l) (.live g.r) (.live g.t)
  · exact .live i

noncomputable def run (H : Op P) : List (Gate I) → State I P → State I P
  | [],x => x
  | g :: q,x => run H q (fire H g x)

theorem run_injective (h : Axiom H) (m : Room P) (q : List (Gate I)) :
    Function.Injective (run H q) := by
  induction q with
  | nil => exact fun _ _ eq => eq
  | cons g q ih =>
    intro x y eq
    have t := congrArg (fire H g) (ih (show run H q (fire H g x) = run H q (fire H g y) from eq))
    simpa only [undo h m] using t

-- This is pointwise in each path, including any adaptive choice of word and length.
theorem span (h : Axiom H) (m : Room P) (q : List (Gate I)) (x : State I P) (p : P) :
    Gen H (run H q x) p ↔ Gen H x p := by
  induction q generalizing x with
  | nil => exact Iff.rfl
  | cons g q ih =>
    rw [run,ih]
    refine ⟨lift (forward g x),lift ?_⟩
    intro i
    have v := forward (H := H) g (fire H g x) i
    rwa [undo h m] at v

theorem uniform (h : Axiom H) (m : Room P) (q : List (Gate I)) (x : State I P) (z : P) :
    (∀ i, run H q x i = z) ↔ (∀ i, x i = z) := by
  constructor
  · intro flat i
    exact (onlyTwo h m (a := z) (b := z) (fun j => Or.inl (flat j))
      ((span h m q x (x i)).mpr (.live i))).elim id id
  · intro flat i
    exact (onlyTwo h m (a := z) (b := z) (fun j => Or.inl (flat j))
      ((span h m q x (run H q x i)).mp (.live i))).elim id id

theorem residue (h : Axiom H) (m : Room P) {x : State I P} (wide : ¬ Thin x)
    (q : List (Gate I)) : ¬ Thin (run H q x) := by
  rintro ⟨a,b,t⟩
  exact wide ⟨a,b,fun i => onlyTwo h m t ((span h m q x (x i)).mpr (.live i))⟩

omit [DecidableEq I] in
theorem three (x : State I P) (i j k : I)
    (u : x i ≠ x j) (v : x i ≠ x k) (w : x j ≠ x k) : ¬ Thin x := by
  rintro ⟨a,b,t⟩
  rcases t i with ei|ei <;> rcases t j with ej|ej <;> rcases t k with ek|ek <;>
    first | exact u (ei.trans ej.symm) | exact v (ei.trans ek.symm) | exact w (ej.trans ek.symm)

-- Complete-state merging is equivalent to loss of the path choice up to
-- its actual predecessor. The state need not retain redundant path names.
def Rec {X Y Z : Type} (read : X → Y) (target : X → Z) :=
  ∃ f : {v // ∃ x, read x = v} → Z, ∀ x, f ⟨read x,x,rfl⟩ = target x

noncomputable def route (H : Op P) (plan : State I P → List (Gate I)) (x : State I P) :=
  run H (plan x) x

theorem routing (h : Axiom H) (m : Room P) (plan : State I P → List (Gate I)) :
    Rec (route H plan) id ↔ Rec (route H plan) plan := by
  rw [Rec, Rec,Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f x y e
    exact congrArg plan (show x = y from f x y e)
  · intro f x y e
    have w := f x y e
    unfold route at e
    rw [w] at e
    exact run_injective h m _ e
end Internal

-- General simultaneous substitution. A site can form controls by arbitrary
-- exchange expressions in the sites on which it depends.
structure Batch (H : Op P) (x y : State I P) where
  src : I → I → Prop
  left : I → P
  right : I → P
  controls : ∀ i,
    Gen H (fun j : {j // src i j} => x j.val) (left i) ∧
    Gen H (fun j : {j // src i j} => x j.val) (right i)
  writes : ∀ i, y i = s H (left i) (right i) (x i)

theorem lost_parent (h : Axiom H) {x y : State I P} (b : Batch H x y) (i : I)
    (lost : ¬ Gen H y (x i)) : ∃ j, b.src i j ∧ ¬ Gen H y (x j) := by
  apply Classical.byContradiction
  intro none
  have keep : ∀ j : {j // b.src i j}, Gen H y (x j.val) := fun j =>
    Classical.byContradiction (fun gone => none ⟨j.val,j.property,gone⟩)
  obtain ⟨l,r⟩ := b.controls i
  have a := Gen.build (lift keep l) (lift keep r) (Gen.live (H := H) (x := y) i)
  rw [b.writes i,((axiom_iff H).mp h).twice] at a
  exact lost a

theorem ranked (h : Axiom H) {x y : State I P} (b : Batch H x y)
    (rank : I → Nat) (order : ∀ i j, b.src i j → rank j < rank i) :
    ∀ i, Gen H y (x i) := by
  have gen : ∀ n : Nat, ∀ i, rank i < n → Gen H y (x i) := by
    intro n
    induction n with
    | zero => exact fun i e => False.elim (Nat.not_lt_zero (rank i) e)
    | succ n ih =>
      intro i ri
      apply Classical.byContradiction
      intro lost
      obtain ⟨j,e,w⟩ := lost_parent h b i lost
      exact w (ih j (Nat.lt_of_lt_of_le (order i j e) (Nat.le_of_lt_succ ri)))
  exact fun i => gen _ i (Nat.lt_succ_self _)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ends
#print axioms lift
#print axioms onlyTwo
#print axioms anchors
#print axioms undo
#print axioms forward
#print axioms run_injective
#print axioms span
#print axioms uniform
#print axioms residue
#print axioms three
#print axioms routing
#print axioms lost_parent
#print axioms ranked
end Residue
