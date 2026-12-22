namespace Persistent
set_option maxHeartbeats 800000000
set_option maxRecDepth 20000
abbrev V := Fin 4
abbrev State := V × V × V × V
def xor (p q : V) : V := ⟨(p.val ^^^ q.val) % 4, Nat.mod_lt _ (by decide)⟩
def F (p q : V) : V :=
  if p = 0 ∨ q = 0 then 0 else if p = q then p else xor p q

inductive Op where
  | xrd | xry | rxd | rxy | dxy | dry
open Op
def rot (a : V) : V := if a = 0 then 0 else if a = 1 then 2 else if a = 2 then 3 else 1
def bit (x y : V) : Nat := if x = 0 ∨ y = 0 ∨ x = y then 0 else 1
def delta (x t : V) : V := ⟨(bit x t + 2 * bit x (rot t)) % 4, Nat.mod_lt _ (by decide)⟩
abbrev H := V × V
def push (u : H) (a : V) : H := (xor u.1 a, xor u.2 (delta u.1 a))
abbrev S := H × H × H × H
def step (s : S) (op : Op) : S :=
  let (x,r,d,y) := s
  match op with
  | xrd => (push x (F r.1 d.1),r,d,y)
  | xry => (push x (F r.1 y.1),r,d,y)
  | rxd => (x,push r (F x.1 d.1),d,y)
  | rxy => (x,push r (F x.1 y.1),d,y)
  | dxy => (x,r,push d (F x.1 y.1),y)
  | dry => (x,r,push d (F r.1 y.1),y)

def route (y x : V) : V := if y = 0 then x else F y x
def shift (a : V) (u : H) : H := (u.1,xor u.2 a)
def offset (h : State) (s : S) : S :=
  (shift h.1 s.1,shift h.2.1 s.2.1,shift h.2.2.1 s.2.2.1,shift h.2.2.2 s.2.2.2)
theorem commute (h : State) (s : S) (o : Op) :
    step (offset h s) o = offset h (step s o) := by
  have ex : ∀ a b c : V, xor (xor a b) c = xor (xor a c) b := by decide +kernel
  cases o <;> simp only [step,offset,shift,push,ex]
theorem through (h : State) (s : S) (l : List Op) :
    l.foldl step (offset h s) = offset h (l.foldl step s) := by
  induction l generalizing s with
  | nil => rfl
  | cons o l ih => simp only [List.foldl_cons, commute, ih]
end Persistent

namespace BoundaryTransport
open Persistent
set_option maxHeartbeats 20000000
set_option synthInstance.maxSize 4096

-- Chronological product, with the same visible and hidden coordinates as push.
def join (p q : H) : H :=
  (xor p.1 q.1, xor (xor p.2 q.2) (delta p.1 q.1))
def atom (a : V) : H := (a,0)
def swap (a : V) := route 1 a
def shear (k : V) : V := if k = 1 then 3 else if k = 3 then 1 else k
def mirror (p : H) : H := (swap p.1,shear p.2)
def fixedMirror (p : H) : H := (swap p.1,xor p.2 (if p.1 = 0 then 0 else 2))
def cycle (p : H) : H := (rot p.1,p.2)

theorem associative : ∀ a b c i j k : V,
    join (join (a,i) (b,j)) (c,k) = join (a,i) (join (b,j) (c,k)) := by decide +kernel
theorem elementary : ∀ a i t : V, join (a,i) (atom t) = push (a,i) t := by decide +kernel

-- Even fixing the named letters as a set does not exclude a reflection.
theorem reflection :
    (∀ x i y j : V, mirror (join (x,i) (y,j)) = join (mirror (x,i)) (mirror (y,j))) ∧
    (∀ x i : V, mirror (mirror (x,i)) = (x,i)) ∧
    (∀ x : V, mirror (atom x) = atom (swap x)) ∧
    (∀ x y : V, swap (F x y) = F (swap x) (swap y)) ∧
    (∀ x i t : V, mirror (push (x,i) t) = push (mirror (x,i)) (swap t)) ∧
    mirror (0,1) = (0,3) ∧ swap 2 = 3 ∧ swap 3 = 2 := by decide +kernel

-- Alternatively fix the entire blank fibre but change the lifts of letters.
theorem fixedReflection :
    (∀ x i y j : V, fixedMirror (join (x,i) (y,j)) =
      join (fixedMirror (x,i)) (fixedMirror (y,j))) ∧
    (∀ x i : V, fixedMirror (fixedMirror (x,i)) = (x,i)) ∧
    (∀ k : V, fixedMirror (0,k) = (0,k)) ∧
    (∀ x i k : V, fixedMirror (shift k (x,i)) = shift k (fixedMirror (x,i))) ∧
    fixedMirror (atom 1) ≠ atom 1 := by decide +kernel

def natural (T : H → H) (f : V → V) : Prop :=
  ∀ p a, T (push p a) = push (T p) (f a)
def triangle (p : H) (a b c : V) := push (push (push p a) b) c
def cyclic (f : V → V) : Prop :=
  f = id ∨ f = rot ∨ f = rot ∘ rot

-- One fixed triangle detects all three odd permutations.
theorem test : ∀ a b c k : V, a ≠ 0 → b ≠ 0 → c ≠ 0 →
    a ≠ b → b ≠ c → a ≠ c →
    (triangle (0,k) a b c = shift k (triangle (0,0) 1 2 3) ↔
    (a,b,c) = (1,2,3) ∨ (a,b,c) = (2,3,1) ∨ (a,b,c) = (3,1,2)) := by decide +kernel

theorem classification (T : H → H) (f : V → V)
    (inj : ∀ a b, f a = f b → a = b) (zero : f 0 = 0)
    (blank : (T (0,0)).1 = 0)
    (offsets : ∀ k, T (0,k) = shift k (T (0,0)))
    (law : natural T f) : cyclic f := by
  have neq {a b : V} (h : a ≠ b) : f a ≠ f b := fun e => h (inj _ _ e)
  have nz {a : V} (h : a ≠ 0) : f a ≠ 0 := zero ▸ neq h
  obtain ⟨k,hk⟩ : ∃ k, T (0,0) = (0,k) := ⟨_,Prod.ext blank rfl⟩
  have t : triangle (0,k) (f 1) (f 2) (f 3) = shift k (triangle (0,0) 1 2 3) := by
    have act : T (triangle (0,0) 1 2 3) = triangle (T (0,0)) (f 1) (f 2) (f 3) := by
      unfold triangle
      rw [law,law,law]
    rw [hk] at act
    rw [← act]
    have closed : triangle (0,0) 1 2 3 = (0,1) := by decide +kernel
    rw [closed,offsets,hk]
    exact (by decide +kernel : ∀ u : V, shift 1 (0,u) = shift u (0,1)) k
  have h := (test (f 1) (f 2) (f 3) k (nz (by decide)) (nz (by decide))
    (nz (by decide)) (neq (by decide)) (neq (by decide)) (neq (by decide))).mp t
  have four : ∀ x : V, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 := by decide +kernel
  simp only [Prod.mk.injEq] at h
  rcases h with h | h | h
  · left
    funext x
    rcases four x with rfl | rfl | rfl | rfl <;> simp [zero,h]
  · right; left
    funext x
    rcases four x with rfl | rfl | rfl | rfl <;> simp [zero,h,rot]
  · right; right
    funext x
    rcases four x with rfl | rfl | rfl | rfl <;> simp [zero,h,rot]
