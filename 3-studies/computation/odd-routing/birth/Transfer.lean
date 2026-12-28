import Opening
namespace Birth
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X)
def thrice (k : Law) (x : X) (c : V) := k.add (k.add (k.add x c) c) c
-- First subtract the old reading at the receiver, using three positive writes.
-- Then form, read the new value once, and undo formation with three writes.
def block (k : Law) (w a b c y : X) : X × X :=
  let m := F a.1 b.1
  let before := thrice k y (F w.1 c.1)
  let made := k.add w m
  (thrice k made m,k.add before (F made.1 c.1))
def offered (a b c : X) := a.1 ≠ 0 ∧ b.1 ≠ 0 ∧ c.1 ≠ 0

theorem returnSite (k : Law) (w a b c y : X) : (block k w a b c y).1 = w :=
  k.cancel _ _
theorem silent (k : Law) (w a b c y : X) (off : ¬ offered a b c) :
    block k w a b c y = (w,y) := by
  have eq : F (k.add w (F a.1 b.1)).1 c.1 = F w.1 c.1 := by
    rw [k.showAdd]
    exact (by decide +kernel : ∀ w a b c : V, ¬(a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0) →
      F (xor w (F a b)) c = F w c) _ _ _ _ off
  refine Prod.ext (returnSite k w a b c y) ?_
  simp only [block,thrice,eq,k.cancel]

theorem formed (k : Law) (w a b c y : X) (empty : w.1 = 0) (on : offered a b c) :
    let m := F a.1 b.1
    let born := k.add w m
    born.1 = m ∧ m ≠ 0 ∧ F born.1 c.1 ≠ 0 ∧
    (block k w a b c y).2.1 ≠ y.1 := by
  simp only [block,thrice,k.showAdd,empty]
  exact (by decide +kernel : ∀ a b c y : V, a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0 →
    let m := F a b
    xor 0 m = m ∧ m ≠ 0 ∧ F (xor 0 m) c ≠ 0 ∧
    xor (xor (xor (xor y (F 0 c)) (F 0 c)) (F 0 c)) (F (xor 0 m) c) ≠ y) _ _ _ _ on

-- A group of four visits. Each uses the candidate as its own work site.
-- (w,a) are on one field, (b,c) on the other. The receiver y may be on either.
def visits (k : Law) (x : Quad X) (y : X) : Quad X × X :=
  let (a,b,c,d) := x
  let (a,t) := block k a b c d y
  let (b,u) := block k b a c d t
  let (c,v) := block k c d a b u
  let (d,z) := block k d c a b v
  ((a,b,c,d),z)

def flags (x : Quad V) : Quad Bool :=
  let (a,b,c,d) := x
  ((b != 0 && c != 0 && d != 0),(a != 0 && c != 0 && d != 0),
   (d != 0 && a != 0 && b != 0),(c != 0 && a != 0 && b != 0))
theorem one (x : Quad V) (h : zeros x = 1) :
    flags x = map (fun v => v == 0) x := by
  obtain ⟨a,b,c,d⟩ := x
  exact (by decide +kernel : ∀ a b c d : V, zeros (a,b,c,d) = 1 →
    flags (a,b,c,d) = map (fun v => v == 0) (a,b,c,d)) a b c d h

def once (k : Law) (y : X) (v : V) := k.add (thrice k y 0) v
def command (x : Quad V) : V :=
  let (a,b,c,d) := x
  if a = 0 then F (F b c) d else if b = 0 then F (F a c) d else
    if c = 0 then F (F d a) b else F (F c a) b

theorem onCase (k : Law) (w a b c y : X) (z : w.1 = 0) :
    block k w a b c y = (w,once k y (F (F a.1 b.1) c.1)) := by
  refine Prod.ext (returnSite k w a b c y) ?_
  simp only [block,once,k.showAdd,z,(by decide : ∀ v : V, xor 0 v = v),
    (by decide : ∀ v : V, F 0 v = 0)]

theorem oneOf (x : Quad X) (h : zeros (view x) = 1) :
    let (a,b,c,d) := x
    (a.1 = 0 ∧ offered b c d) ∨ (b.1 = 0 ∧ offered a c d) ∨
    (c.1 = 0 ∧ offered d a b) ∨ (d.1 = 0 ∧ offered c a b) := by
  obtain ⟨a,b,c,d⟩ := x
  exact (by decide +kernel : ∀ a b c d : V, zeros (a,b,c,d) = 1 →
    (a = 0 ∧ b ≠ 0 ∧ c ≠ 0 ∧ d ≠ 0) ∨ (b = 0 ∧ a ≠ 0 ∧ c ≠ 0 ∧ d ≠ 0) ∨
    (c = 0 ∧ d ≠ 0 ∧ a ≠ 0 ∧ b ≠ 0) ∨ (d = 0 ∧ c ≠ 0 ∧ a ≠ 0 ∧ b ≠ 0)) _ _ _ _ h

theorem select (k : Law) (x : Quad X) (y : X) (h : zeros (view x) = 1) :
    visits k x y = (x,once k y (command (view x))) ∧
    (visits k x y).2.1 ≠ y.1 := by
  have g := oneOf x h
  obtain ⟨a,b,c,d⟩ := x
  simp only at g
  simp only [visits,view,map,command]
  rcases g with ⟨z,o⟩|⟨z,o⟩|⟨z,o⟩|⟨z,o⟩
  · have diff := (formed k a b c d y z o).2.2.2
    rw [onCase _ _ _ _ _ _ z] at diff
    rw [onCase k a b c d _ z]
    rw [silent k b a c d _ (by simp [offered,z])]
    rw [silent k c d a b _ (by simp [offered,z])]
    rw [silent k d c a b _ (by simp [offered,z])]
    unfold offered at o
    simp only [z,o.1,o.2.1,o.2.2,ite_true,ite_false,ne_eq,not_false_eq_true] at *
    exact ⟨trivial,diff⟩
  · have diff := (formed k b a c d y z o).2.2.2
    rw [onCase _ _ _ _ _ _ z] at diff
    rw [silent k a b c d _ (by simp [offered,z])]
    rw [onCase k b a c d _ z]
    rw [silent k c d a b _ (by simp [offered,z])]
    rw [silent k d c a b _ (by simp [offered,z])]
    unfold offered at o
    simp only [z,o.1,o.2.1,o.2.2,ite_true,ite_false,ne_eq,not_false_eq_true] at *
    exact ⟨trivial,diff⟩
  · have diff := (formed k c d a b y z o).2.2.2
    rw [onCase _ _ _ _ _ _ z] at diff
    rw [silent k a b c d _ (by simp [offered,z])]
    rw [silent k b a c d _ (by simp [offered,z])]
    rw [onCase k c d a b _ z]
    rw [silent k d c a b _ (by simp [offered,z])]
    unfold offered at o
    simp only [z,o.1,o.2.1,o.2.2,ite_true,ite_false,ne_eq,not_false_eq_true] at *
    exact ⟨trivial,diff⟩
  · have diff := (formed k d c a b y z o).2.2.2
    rw [onCase _ _ _ _ _ _ z] at diff
    rw [silent k a b c d _ (by simp [offered,z])]
    rw [silent k b a c d _ (by simp [offered,z])]
    rw [silent k c d a b _ (by simp [offered,z])]
    rw [onCase k d c a b _ z]
    unfold offered at o
    simp only [z,o.1,o.2.1,o.2.2,ite_false,ne_eq,not_false_eq_true] at *
    exact ⟨trivial,diff⟩
