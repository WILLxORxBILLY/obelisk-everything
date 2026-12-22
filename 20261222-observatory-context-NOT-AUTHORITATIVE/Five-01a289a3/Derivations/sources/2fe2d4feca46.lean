import Obelisk
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset

namespace Cycle
open Finset
open scoped Classical

variable {X R B M N U V : Type}
def Works (f : X → R) : Prop :=
  ∃ d : {r // ∃ x, f x = r} → X, ∀ x, d ⟨f x,x,rfl⟩ = x

theorem criterion (r : X → R) : Works r ↔ Function.Injective r := by
  unfold Works
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ => h _ _,fun h _ _ e => h e⟩

def cycle (p : B → M → U) (q : B → N → V) (x : B × M × N) :=
  (p x.1 x.2.1, q x.1 x.2.2)

def hides (p : B → M → U) (b c : B) := ∃ i j, p b i = p c j

def clean (p : B → M → U) := ∀ b, Function.Injective (p b)

theorem full_obstruction [Nonempty M] [Nonempty N] (p : B → M → U) (q : B → N → V) :
    Works (cycle p q) ↔ clean p ∧ clean q ∧
      ∀ b c, hides p b c → hides q b c → b = c := by
  rw [criterion]
  constructor
  · intro h
    obtain ⟨i⟩ := ‹Nonempty M›
    obtain ⟨j⟩ := ‹Nonempty N›
    refine ⟨?_,?_,?_⟩
    · intro b k l e
      exact congrArg (fun z => z.2.1) (h (a₁ := (b,k,j)) (a₂ := (b,l,j)) (Prod.ext e rfl))
    · intro b k l e
      exact congrArg (fun z => z.2.2) (h (a₁ := (b,i,k)) (a₂ := (b,i,l)) (Prod.ext rfl e))
    · rintro b c ⟨i₁,i₂,e⟩ ⟨j₁,j₂,f⟩
      exact congrArg Prod.fst (h (a₁ := (b,i₁,j₁)) (a₂ := (c,i₂,j₂)) (Prod.ext e f))
  · rintro ⟨hp,hq,h⟩ ⟨b,i,j⟩ ⟨c,k,l⟩ e
    simp only [cycle, Prod.mk.injEq] at e
    obtain rfl := h b c ⟨i,k,e.1⟩ ⟨j,l,e.2⟩
    rw [hp b e.1, hq b e.2]

/-- Exact repair condition after adjoining arbitrary fixed further path tests. -/
theorem repair [Nonempty M] [Nonempty N] {S T : Type}
    (p : B → M → U) (q : B → N → V) (s : B → M → S) (t : B → N → T) :
    Works (fun x : B × M × N => (cycle p q x, cycle s t x)) ↔
      clean (fun b i => (p b i, s b i)) ∧ clean (fun b j => (q b j, t b j)) ∧
      ∀ b c, hides (fun a i => (p a i, s a i)) b c →
        hides (fun a j => (q a j, t a j)) b c → b = c := by
  rw [← full_obstruction, criterion, criterion]
  unfold Function.Injective
  simp only [cycle, Prod.mk.injEq]
  exact ⟨fun h _ _ e => h ⟨⟨e.1.1,e.2.1⟩,e.1.2,e.2.2⟩,
    fun h _ _ e => h ⟨⟨e.1.1,e.2.1⟩,e.1.2,e.2.2⟩⟩

noncomputable def mass [Fintype M] (p : B → M → U) (b c : B) : ℕ :=
  ∑ i, ∑ j, if p b i = p c j then 1 else 0

theorem product [Fintype M] [Fintype N] (p : B → M → U) (q : B → N → V)
    (b c : B) :
    mass p b c * mass q b c =
      ∑ i : M, ∑ k : M, ∑ j : N, ∑ l : N,
       if cycle p q (b,i,j) = cycle p q (c,k,l) then (1 : ℕ) else 0 := by
  simp only [mass, cycle, Prod.mk.injEq]
  simp only [Finset.sum_mul]
  simp only [Finset.mul_sum]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro k _
  apply sum_congr rfl
  intro j _
  apply sum_congr rfl
  intro l _
  by_cases e : p b i = p c k <;> simp [e]

abbrev D := Fin 4
abbrev L := Fin 6
abbrev Boundary := L × L × D
abbrev Middle := L × D
abbrev Site := D × D × D
abbrev Menu := List Site
abbrev Square := Boundary × Middle × Middle
def lin (a : L) (i : D) : Nat :=
  if i.val = 0 then 0 else if i.val = 1 then a.val/2+1
  else if i.val = 2 then (if a.val%2 = 0 then (if a.val < 2 then 2 else 1)
    else (if a.val < 4 then 3 else 2))
  else (if a.val%2 = 1 then (if a.val < 2 then 2 else 1)
    else (if a.val < 4 then 3 else 2))
def edge (qs : Menu) (a : L) (i : Middle) (d : Nat) :=
  qs.map fun t => (lin a t.1 ^^^ lin i.1 t.2.1 ^^^ d ^^^ i.2.val) == t.2.2.val
def path (a b : Menu) (z : Boundary) (i : Middle) :=
  (edge a z.1 i 0, edge b z.2.1 i z.2.2.val)
def square (a b c d : Menu) := cycle (path a b) (path c d)

theorem square_iff (a b c d : Menu) :
    Works (square a b c d) ↔ clean (path a b) ∧ clean (path c d) ∧
      ∀ z w, hides (path a b) z w → hides (path c d) z w → z = w :=
  full_obstruction _ _

theorem collision (a b c d : Menu) (x y : Square) (hne : x ≠ y)
    (e : square a b c d x = square a b c d y) : ¬ Works (square a b c d) :=
  fun h => hne ((criterion _).mp h e)

end Cycle
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Cycle.criterion
#print axioms Cycle.full_obstruction
#print axioms Cycle.repair
#print axioms Cycle.product
#print axioms Cycle.square_iff
#print axioms Cycle.collision
