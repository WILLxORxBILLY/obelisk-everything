import Absence
open Absence
namespace Four
inductive Name where | A | B | C | D deriving DecidableEq, Repr
open Name
def cmp (x y : Name) := decide (x ≠ y)
def swap : Name → Name
  | C => D
  | D => C
  | x => x

theorem distinct (x y : Name) (eq : ∀ t, cmp t x = cmp t y) : x = y := by
  have e := eq x
  simpa [cmp] using e

theorem holes (x : Name) : Missing cmp A B x ↔ x = C ∨ x = D := by
  rw [absent_iff]
  cases x
  · exact iff_of_false (fun k => k ⟨B,fun _ => rfl⟩) (by decide)
  · exact iff_of_false (fun k => k ⟨A,by intro t; cases t <;> rfl⟩) (by decide)
  · refine iff_of_true ?_ (by decide)
    rintro ⟨y,k⟩
    have a := k A
    have b := k B
    cases y <;> contradiction
  · refine iff_of_true ?_ (by decide)
    rintro ⟨y,k⟩
    have a := k A
    have b := k B
    cases y <;> contradiction

-- Every positive pair still exchanges with no excess movement.
def exchange (p q t : Name) := if t = p then q else if t = q then p else t

theorem all_pairs (p q : Name) (ne : p ≠ q) :
    exchange p q p = q ∧ (∀ t, exchange p q (exchange p q t) = t) ∧
    (∀ x y, cmp (exchange p q x) (exchange p q y) = cmp x y) ∧
    (∀ t, exchange p q t = t ↔ cmp t p = cmp t q) := by
  have inv (x : Name) : exchange p q (exchange p q x) = x := by
    by_cases a : x = p
    · simp [a,exchange,Ne.symm ne]
    by_cases b : x = q
    · simp [b,exchange,Ne.symm ne]
    simp [exchange,a,b]
  have inj : Function.Injective (exchange p q) := by
    intro x y e
    have k := congrArg (exchange p q) e
    rwa [inv,inv] at k
  refine ⟨by simp [exchange],inv,?_,?_⟩
  · intro x y
    simp [cmp,inj.eq_iff]
  · intro t
    by_cases a : t = p
    · simp [cmp,exchange,a,ne,Ne.symm ne]
    by_cases b : t = q
    · simp [cmp,exchange,b,ne,Ne.symm ne]
    simp [cmp,exchange,a,b]

theorem smallest (x y : Name) (ne : x ≠ y)
    (sub : ∀ t, cmp t A = cmp t B → cmp t x = cmp t y) :
    ∀ t, gap cmp x y t = gap cmp A B t := by
  have c := sub C rfl
  have d := sub D rfl
  cases x <;> cases y <;> first | contradiction | (intro t; cases t <;> rfl)

def c : Failure cmp A B := ⟨C,(holes C).mpr (.inl rfl)⟩
def d : Failure cmp A B := ⟨D,(holes D).mpr (.inr rfl)⟩

theorem invariant_collision {Y : Type} (read : Failure cmp A B → Y)
    (same : read c = read d) : ¬ Rec read (goal cmp A B) := by
  intro r
  have eq := (Obelisk.recovery_iff_constant_on_fibres read (goal cmp A B)).mp r c d same
  have bad := congrFun eq C
  contradiction

theorem one_bit : Rec (fun x : Failure cmp A B => cmp C x.val) (goal cmp A B) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  rintro ⟨x,hx⟩ ⟨y,hy⟩ e
  rcases (holes x).mp hx with rfl|rfl <;> rcases (holes y).mp hy with rfl|rfl <;>
    first | rfl | contradiction

def cut := separates cmp A B C D

theorem no_single (u : Name) : ¬ Rec (fun t => cmp t u) cut := by
  intro r
  have k := (Obelisk.recovery_iff_constant_on_fibres _ cut).mp r
  cases u
  · have e := k B C rfl; contradiction
  · have e := k A C rfl; contradiction
  · have e := k A D rfl; contradiction
  · have e := k A C rfl; contradiction

theorem two_suffice : Rec (fun t => (cmp t C,cmp t D)) cut :=
  two_readings cmp A B C D

theorem unmarked : swap A = A ∧ swap B = B ∧ swap C = D ∧ swap D = C ∧
    (∀ x y, cmp (swap x) (swap y) = cmp x y) ∧ ∀ t, cut (swap t) = cut t := by
  refine ⟨rfl,rfl,rfl,rfl,?_,?_⟩
  · intro x y; cases x <;> cases y <;> rfl
  · intro x; cases x <;> rfl
end Four
#print axioms Four.holes
#print axioms Four.all_pairs
#print axioms Four.smallest
#print axioms Four.invariant_collision
#print axioms Four.one_bit
#print axioms Four.no_single
#print axioms Four.two_suffice
#print axioms Four.unmarked
