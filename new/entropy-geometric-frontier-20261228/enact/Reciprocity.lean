import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring

/-! Two simultaneous colour differences travel along one braid schedule.
Store the target FIRST in the list by reading the word from right to left. -/
set_option autoImplicit false
namespace Reciprocity
abbrev K := ZMod 3
abbrev P := K × K
def alt : List P → P
  | [] => (0,0)
  | x :: r => x - alt r

def area : List P → K
  | [] => 0
  | x :: r => x.1*(alt r).2 - x.2*(alt r).1 + area r

inductive Path : List P → List P → Prop
  | refl (x : List P) : Path x x
  | step (x y : P) (r : List P) : Path (x::y::r) (y::(y+y-x)::r)
  | skip (x : P) {u v : List P} : Path u v → Path (x::u) (x::v)
  | trans {u v w} : Path u v → Path v w → Path u w
  | symm {u v} : Path u v → Path v u

theorem preserved {u v} (p : Path u v) : alt u = alt v ∧ area u = area v := by
  induction p with
  | refl => exact ⟨rfl,rfl⟩
  | step x y r =>
    constructor
    · ext <;> simp [alt] <;> ring
    · simp [area,alt]
      ring
  | skip x _ h =>
    simp [alt,area,h.1,h.2]
  | trans _ _ a b => exact ⟨a.1.trans b.1,a.2.trans b.2⟩
  | symm _ a => exact ⟨a.1.symm,a.2.symm⟩

/-- A unit forward change and a unit backwards change of the target.
On each side the other coordinate of the difference may be arbitrary. -/
theorem reciprocity (a b : K) (u v : List P)
    (h : Path ((1,b)::u) ((a,1)::v)) (left : (alt u).1=0) (right : (alt v).2=0)
    (l : area u=0) (r : area v=0) : a+b=2 := by
  have h1 := congrArg Prod.fst (preserved h).1
  have h2 := congrArg Prod.snd (preserved h).1
  have e := (preserved h).2
  simp [area,alt,left,right,l,r] at h1 h2 e
  calc
    a+b = (a-(alt v).1)+(b-(alt u).2)+((alt u).2+(alt v).1) := by ring
    _ = 2 := by rw [← h1,h2,e]; ring

theorem zero_left (u : List P) (h : ∀ x ∈ u, x.1=0) :
    (alt u).1=0 ∧ area u=0 := by
  induction u with
  | nil => exact ⟨rfl,rfl⟩
  | cons x r ih =>
    have a := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp [alt,area,a.1,a.2,h x (by simp)]

theorem zero_right (u : List P) (h : ∀ x ∈ u, x.2=0) :
    (alt u).2=0 ∧ area u=0 := by
  induction u with
  | nil => exact ⟨rfl,rfl⟩
  | cons x r ih =>
    have a := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp [alt,area,a.1,a.2,h x (by simp)]

/-- On the two target colours 1,2, twice the number of successes
per fair sign pair is encoded here as the count 0,1,2. -/
def changes (f g : K) : Nat := (if f=1 then 0 else 1) + (if g=2 then 0 else 1)

theorem table : ∀ f g p q : K, f ≠ 0 → g ≠ 0 → p ≠ 0 → q ≠ 0 →
    (g-f)+(q-p)=2 → changes f g = changes p q → f=1 ∧ g=2 := by
  have cases3 (x : K) (h : x ≠ 0) : x=1 ∨ x=2 := by
    have t : ∀ n : Fin 3, n ≠ 0 → n = 1 ∨ n = 2 := by decide
    exact t x h
  intro f g p q hf hg hp hq
  rcases cases3 f hf with rfl|rfl <;> rcases cases3 g hg with rfl|rfl <;>
    rcases cases3 p hp with rfl|rfl <;> rcases cases3 q hq with rfl|rfl <;> decide

theorem no_constant_schedule (f g p q : K) (u v : List P)
    (run : Path ((1,q-p)::u) ((g-f,1)::v))
    (h : ∀ x ∈ u, x.1=0) (k : ∀ x ∈ v, x.2=0)
    (hf : f ≠ 0) (hg : g ≠ 0) (hp : p ≠ 0) (hq : q ≠ 0)
    (same_rate : changes f g = changes p q) : f=1 ∧ g=2 :=
  table f g p q hf hg hp hq
    (reciprocity _ _ u v run (zero_left u h).1 (zero_right v k).1
      (zero_left u h).2 (zero_right v k).2) same_rate

#print axioms preserved
#print axioms reciprocity
#print axioms zero_left
#print axioms zero_right
#print axioms table
#print axioms no_constant_schedule
end Reciprocity
