import Probe
import Terms

/-! Fix the exact recursive comparison from minimum-recovery. Its answers
are obtained at one shared probe. No operation on histories is in its definition. -/
namespace Obelisk.RecProbe
open Obelisk.Grouping.CountFromContrast Obelisk.Frontier Obelisk.Continuation
open Recursive Recursive.Term

def live (x y : Bag) := !(decide (count x y = 0))
abbrev S := V 0
def B : Bag := ![0,1,0,0]
def question := diff (atom S) (atom T)
def ask (p q : Term Bag) := pair live p q

theorem off (x y : Bag) : live x y = false ↔ dark x y := by
  simp [live,dark]
theorem sym : Sym live := by
  intro x y
  unfold live
  rw [dark_swap]
theorem blank (p : Bag) : live 0 p = false :=
  (off _ _).mpr (dark_law.swap (dark_law.zero p))

/-- On a completed question the relative comparison is forced. -/
theorem relative (p q u : Term Bag) :
    ask (diff p q) u = false ↔ ask p u = ask q u := by
  rw [ask,Recursive.left]
  change (ask p u ^^ ask q u) = false ↔ _
  cases ask p u <;> cases ask q u <;> decide

theorem same_again (p q : Term Bag) :
    Same live p q ↔ ∀ u, ask (diff p q) u = false := by
  simp only [relative]
  exact Recursive.complete p q

def matchesAt (x : Bag) (u : Term Bag) := ask (atom x) u = ask question u

theorem three : ¬ ∃ x : Bag, matchesAt x (atom A) ∧ matchesAt x (atom B) ∧
    matchesAt x (atom S) := by
  rintro ⟨x,h,j,l⟩
  have a : live x A = false := h.trans (by decide)
  have b : live x B = false := j.trans (by decide)
  have e := independent (x := A) (y := B) (w := x) (by unfold dark; decide)
    (dark_law.swap ((off _ _).mp a)) (dark_law.swap ((off _ _).mp b))
  subst x
  have d : live 0 S = true := l.trans (by decide)
  rw [blank] at d
  contradiction

theorem one (u : Term Bag) : ∃ x, matchesAt x u := by
  have oz : ask (atom 0) u = false := by
    induction u with
    | atom p => exact blank p
    | diff p q ih jh => unfold ask at *; rw [right,ih,jh]; rfl
  change ∃ x, ask (atom x) u = (ask (atom S) u ^^ ask (atom T) u)
  cases h : ask (atom S) u <;> cases j : ask (atom T) u
  · exact ⟨0,oz⟩
  · exact ⟨T,j⟩
  · exact ⟨S,h⟩
  · exact ⟨0,oz⟩

theorem live_pair {x p q : Bag} (hp : live x p = false) (hq : live x q = false)
    (d : live p q = true) : x = 0 :=
  independent (x := p) (y := q) (fun h => by rw [(off _ _).mpr h] at d; contradiction)
    (dark_law.swap ((off _ _).mp hp)) (dark_law.swap ((off _ _).mp hq))

def first := diff (atom S) (atom A)
def second := diff (atom T) (atom B)

theorem two : ¬ ∃ x, matchesAt x first ∧ matchesAt x second := by
  rintro ⟨x,h,j⟩
  have p : (live x S ^^ live x A) = true := h.trans (by decide)
  have q : (live x T ^^ live x B) = true := j.trans (by decide)
  have nz : x ≠ 0 := by intro e; rw [e,blank,blank] at p; contradiction
  have r {a b : Bool} (h : (a ^^ b) = true) : a = false ∨ b = false := by
    cases a <;> cases b <;> simp_all
  rcases r p with e|e <;> rcases r q with f|f <;>
    exact nz (live_pair e f (by decide))

/-- A static recursive test can even read all nested comparisons as its input.
No such decoder uniformly returns the value of the off-origin probe. -/
theorem no_decoder :
    ¬ ∃ answer : (Term Bag → Term Bag → Bool) → Prop,
      ∀ j : ℤ, answer ask ↔ dark A (next (2*j) S T) := by
  rintro ⟨f,h⟩
  have yes := (h 0).mpr ((short_probe _).mpr (by decide))
  have no := (short_probe _).mp ((h 1).mp yes)
  contradiction

end Obelisk.RecProbe
#print axioms Obelisk.RecProbe.same_again
#print axioms Obelisk.RecProbe.three
#print axioms Obelisk.RecProbe.one
#print axioms Obelisk.RecProbe.two
#print axioms Obelisk.RecProbe.no_decoder
