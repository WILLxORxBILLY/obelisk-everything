import Blind
namespace LocalReturn
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X)
-- Four ordinary destinations, all with the same two stable parents.
abbrev Port := Fin 4
abbrev Bank := Port → X
abbrev Bits := Port → Bool
def mark (x : Bank) : Bits := fun d => (x d).1 != 0
def switch (x : Bits) (d : Port) : Bits := fun i => if i = d then !(x i) else x i
def pulse (k : Law) (a : V) (x : Bank) (d : Port) : Bank :=
  fun i => if i = d then k.add (x i) a else x i
def cleanBank (x : Bank) := ∀ i, (x i).1 = 0
theorem follows (k : Law) (a : V) (ha : a ≠ 0)
    (x : Bank) (h : ∀ i, (x i).1 = 0 ∨ (x i).1 = a) (d : Port) :
    mark (pulse k a x d) = switch (mark x) d ∧
    ∀ i, (pulse k a x d i).1 = 0 ∨ (pulse k a x d i).1 = a := by
  have aux := (by decide : ∀ u v : V, v ≠ 0 → (u = 0 ∨ u = v) →
    ((xor u v != 0) = !(u != 0)) ∧ (xor u v = 0 ∨ xor u v = v))
  constructor
  · funext i
    by_cases e : i = d
    · simp only [mark,pulse,switch,e,ite_true,k.showAdd]
      exact (aux _ _ ha (h d)).1
    · simp [mark,pulse,switch,e]
  · intro i
    by_cases e : i = d
    · simp only [pulse,e,ite_true,k.showAdd]
      exact (aux _ _ ha (h d)).2
    · simp only [pulse,e,ite_false];exact h i

def word : List Port := [0,1,0,2,0,3,2,1,2,3,0,3,1,2,1,3]
def blank : Bits := fun _ => false
def code (x : Bits) : Nat :=
  (x 0).toNat + 2*(x 1).toNat + 4*(x 2).toNat + 8*(x 3).toNat
-- Indexed only by the actual four local occupancy bits, never by a count.
def choose (x : Bits) : Port := ([0,1,2,0,3,0,0,3,3,2,1,1,1,3,2,2] : List Port)[code x]?.getD 0
def agrees : Bits → List Port → Bool
 | x, [] => code x == 0
 | x, d::ds => (decide (code x ≠ 0) && choose x == d && agrees (switch x d) ds)
theorem lookup : choose blank = 0 ∧ agrees (switch blank 0) word.tail = true := by decide
def auto (k : Law) (a : V) (x : Bank) := pulse k a x (choose (mark x))
def turns (k : Law) (a : V) : Nat → Bank → Bank
 | 0, x => x
 | n+1, x => turns k a n (auto k a x)

theorem path (k : Law) (a : V) (ha : a ≠ 0) (w : List Port)
    (x : Bank) (h : ∀ i, (x i).1 = 0 ∨ (x i).1 = a) (q : agrees (mark x) w = true) :
    turns k a w.length x = w.foldl (pulse k a) x := by
  induction w generalizing x with
  | nil => rfl
  | cons d ds ih =>
    simp only [agrees,Bool.and_eq_true,beq_iff_eq] at q
    simp only [List.length_cons,turns,auto,q.1.2,List.foldl_cons]
    apply ih _ (follows k a ha x h d).2
    rw [(follows k a ha x h d).1];exact q.2

theorem reset (k : Law) (a : V) (x : Bank) :
    word.foldl (pulse k a) x = x := by
  funext i
  have row : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := (by decide : ∀ i : Port, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) i
  rcases row with rfl|rfl|rfl|rfl <;>
    simp (config := { decide := true }) [word,pulse,k.cancel]

theorem cycle (k : Law) (a : V) (ha : a ≠ 0) (x : Bank) (h : cleanBank x) :
    turns k a 16 x = x := by
  have e : mark x = blank := by funext i; simp [mark,h i,blank]
  have f := follows k a ha x (fun i => .inl (h i)) 0
  have b : agrees (mark (pulse k a x 0)) word.tail = true := by rw [f.1,e];exact lookup.2
  rw [turns,auto,e,lookup.1]
  exact (path k a ha _ _ f.2 b).trans (reset k a x)
