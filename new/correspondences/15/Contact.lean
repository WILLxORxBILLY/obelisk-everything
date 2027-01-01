import Std
namespace Contact
set_option maxHeartbeats 8000000
set_option maxRecDepth 4096
-- Change of a bilinear comparison of two fixed sums under a single
-- transvection into one occupied role. w records the actor's hot columns.
def delta (l r : Bool) (u v : Bool) := (u && r) ^^ (v && l)
def foldB (row : List (Bool × Bool)) (left : Bool) : Bool :=
  row.foldr (fun p z => (if left then p.1 else p.2) ^^ z) false
def diffs (row : List (Bool × Bool)) (l r : Bool) :=
  row.foldr (fun p z => delta l r p.1 p.2 ^^ z) false

theorem distribute (a b c d e f : Bool) :
    (delta a b c d ^^ delta a b e f) = delta a b (c ^^ e) (d ^^ f) :=
 by decide +revert +kernel

theorem linearity (row : List (Bool × Bool)) (l r : Bool) :
    diffs row l r = delta l r (foldB row true) (foldB row false) := by
  induction row with
  | nil => simp [foldB, diffs, delta]
  | cons p ps ih =>
    change (delta l r p.1 p.2 ^^ diffs ps l r) = delta l r
      (p.1 ^^ foldB ps true) (p.2 ^^ foldB ps false)
    rw [ih,distribute]

theorem even (row : List (Bool × Bool)) :
    diffs row (foldB row true) (foldB row false) = false := by
  rw [linearity]
  generalize foldB row true = a
  generalize foldB row false = b
  cases a <;> cases b <;> rfl

theorem twin (p : Bool × Bool) (ps : List (Bool × Bool)) (l r : Bool)
    (hl : foldB (p::ps) true = l) (hr : foldB (p::ps) false = r)
    (yes : delta l r p.1 p.2 = true) :
    ∃ q ∈ ps, delta l r q.1 q.2 = true := by
  have h := even (p::ps)
  rw [hl,hr] at h
  change (delta l r p.1 p.2 ^^ diffs ps l r) = false at h
  rw [yes] at h
  suffices t : ∀ xs, diffs xs l r = true → ∃ q ∈ xs, delta l r q.1 q.2 = true by
    apply t
    cases z : diffs ps l r <;> simp_all
  intro xs
  induction xs with
  | nil => simp [diffs]
  | cons a as ih =>
    intro e
    change (delta l r a.1 a.2 ^^ diffs as l r) = true at e
    cases u : delta l r a.1 a.2 with
    | true => exact ⟨a,by simp,u⟩
    | false =>
      rw [u,Bool.false_xor] at e
      obtain ⟨q,hq,v⟩ := ih e
      exact ⟨q,by simp [hq],v⟩

-- When the two fused supports are disjoint, a non-X recipient cannot flip both.
theorem otherSlot (a u v : Bool) (h : (u && v) = false) :
    ((a && u) && (a && v)) = false := by cases a <;> simp_all
theorem noAffine (c u v : Bool) :
    ¬(c = false ∧ (c ^^ u) = false ∧ (c ^^ v) = false ∧
      (c ^^ u ^^ v) = true) := by decide +revert +kernel

-- Under the stated closure, only a direct use can break the silent pair.
inductive Run : Bool → Bool → Prop where
 | start : Run false false
 | next {seen old : Bool} (prior : Run seen old) (direct hot : Bool) :
      Run (seen || direct) (old ^^ (direct && hot))
theorem passage {s b : Bool} (p : Run s b) : b = true → s = true := by
  induction p with
  | start => simp
  | next p d h ih => cases d <;> simp_all

-- Every counted action is checked at the actual edge. No outside clock.
inductive Window : Bool → Nat → Prop where
 | armed : Window false 0
 | idle {b n} : Window b n → Window b n
 | issue {n} : Window false n → Window true (n+1)
theorem once {b n} (w : Window b n) : n = b.toNat := by
  induction w with
  | armed => rfl
  | idle _ ih => exact ih
  | issue _ ih => rw [ih]; rfl

def parity (c : List Bool) := c.foldr Bool.xor false
theorem marker (x a q off f : Bool) :
  (((x ^^ off) ^^ a ^^ q) ^^ ((x ^^ a ^^ q) ^^ f) ^^ off) = f :=
  by decide +revert +kernel

-- binary sphere packing arithmetic at the exact cut dimension
theorem packing (n : Nat) (h : 32*(n+1) ≤ 2^n) : 9 ≤ n := by
  by_cases k : 9 ≤ n
  · exact k
  have low : ∀ j : Fin 9, ¬ (32*(j.val+1) ≤ 2^j.val) := by decide +kernel
  exact False.elim (low ⟨n,by omega⟩ h)
#print axioms even
#print axioms twin
#print axioms otherSlot
#print axioms noAffine
#print axioms passage
#print axioms once
#print axioms marker
#print axioms packing
end Contact
