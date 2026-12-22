import Contact
import Obelisk.Recovery

namespace Visibility
open Obelisk Obelisk.One
variable {P I X J : Type} {H : Op P}

noncomputable def closedPair (H : Op P) (u a b : P) : Prop :=
  s H u a (Contact.probe H u a a b) = Contact.probe H u a a b

theorem diagonal (h : Axiom H) (room : Room P) (u a : P) :
    closedPair H u a a := by
  by_cases e : u = a
  · subst u
    simp [closedPair, s]
  exact (Contact.split h room e e e).mpr rfl

theorem bank (h : Axiom H) (room : Room P) (slots : I → P) (a b : P)
    (rich : a ≠ b → ∃ i, slots i ≠ a ∧ slots i ≠ b) :
    (∀ i, closedPair H (slots i) a b) ↔ a = b := by
  constructor
  · intro all
    by_contra e
    obtain ⟨i, ia, ib⟩ := rich e
    exact e ((Contact.split h room ia ib ia).mp (all i))
  · rintro rfl i
    exact diagonal h room _ _

abbrev Rec {Y Z : Type} (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

theorem visible (h : Axiom H) (room : Room P) (slots : X → I → P) (a b : X → J → P)
    (rich : ∀ x j, a x j ≠ b x j → ∃ i, slots x i ≠ a x j ∧ slots x i ≠ b x j) :
    Rec (fun x j i => closedPair H (slots x i) (a x j) (b x j))
      (fun x j => a x j = b x j) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y same
  funext j
  apply propext
  rw [← bank h room (slots x) _ _ (rich x j), ← bank h room (slots y) _ _ (rich y j)]
  exact forall_congr' fun i => Iff.of_eq (congrFun (congrFun same j) i)

abbrev State := Bool × Bool × Bool
def tick (s : State) : State := (s.2.1, s.2.2, s.2.2 ^^ (s.1 ^^ s.2.1))
def change (s : State) := s.1 ^^ s.2.1
def target (s : State) := (change s, change (tick s))
def radii (_ : State) := ((1,1,1) : Nat × Nat × Nat)

theorem cycle : ∀ s, tick (tick (tick (tick s))) = s := by decide
theorem collision : ¬ Rec radii target := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro f
  have e := f (false,false,false) (false,true,false) rfl
  contradiction

def rep (b : Bool × Bool) : State := (b.1,false,b.2)

theorem lower {R : Type} (repair : State → R)
    (ok : Rec (fun s => (radii s, repair s)) target) :
    Function.Injective (fun b => repair (rep b)) := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres] at ok
  have sectionLaw : ∀ b, target (rep b) = b := by decide
  intro b c same
  have e := ok (rep b) (rep c) (Prod.ext rfl same)
  simpa only [sectionLaw] using e

def pairSquare (s : State) : Nat := if s.1 = s.2.1 then 0 else 4
theorem upper : Rec (fun s => (radii s, pairSquare s, pairSquare (tick s))) target := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  decide

theorem oneTick : ¬ Rec (fun s => (radii s, pairSquare s)) target := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro f
  have e := f (false,false,false) (false,false,true) rfl
  contradiction

#print axioms visible
#print axioms collision
#print axioms lower
#print axioms upper
#print axioms oneTick
end Visibility

namespace Visibility
open Obelisk Obelisk.One
variable {P I : Type} {H : Op P}

theorem three (slots : I → P) (i j k : I)
    (ij : slots i ≠ slots j) (ik : slots i ≠ slots k) (jk : slots j ≠ slots k)
    (a b : P) : ∃ l, slots l ≠ a ∧ slots l ≠ b := by
  by_cases ia : slots i = a <;> by_cases ib : slots i = b
  all_goals try exact ⟨i,ia,ib⟩
  all_goals by_cases ja : slots j = a <;> by_cases jb : slots j = b
  all_goals first | exact ⟨j,ja,jb⟩ | exact ⟨k,by grind,by grind⟩

theorem exceptional (h : Axiom H) (room : Room P) (u a b : P)
    (e : u = a ∨ u = b) : closedPair H u a b := by
  have law := (axiom_iff H).mp h
  rcases e with rfl | rfl
  · simp [closedPair, s]
  · by_cases ua : u = a
    · subst a
      exact diagonal h room u u
    have fix := (law.sym u a a).trans (law.anchor room a u (Ne.symm ua))
    simp only [closedPair, Contact.probe, show s H u u a = a by simp [s], fix]

theorem twoStep : ∀ s, target (tick (tick s)) = target s := by decide

theorem future (n : Nat) (s t : State) (e : target s = target t) :
    change (tick^[n] s) = change (tick^[n] t) := by
  have next : ∀ x, target (tick x) = ((target x).2,(target x).1) := by decide
  suffices k : target (tick^[n] s) = target (tick^[n] t) from congrArg Prod.fst k
  induction n with
  | zero => exact e
  | succ n ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply',next,next,ih]

#print axioms three
#print axioms exceptional
#print axioms future
end Visibility
