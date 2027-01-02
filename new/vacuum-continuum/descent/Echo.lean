import Std

namespace Echo

-- An echo tested after a grade-zero prefix forces its increment at every grade.
theorem centralLoop (p r a b q : Bool) (plain : (a ^^ b) = q)
    (extra : (((p ^^ a) ^^ r) ^^ b) = q) : p = r := by
  decide +revert

theorem cannotReset {X Y : Type} (step : X → X) (suffix : X → Y)
    (s t : X) (h : suffix (step s) ≠ suffix (step t)) : step s ≠ step t := by
  intro e
  exact h (congrArg suffix e)

-- A wanted answer difference on two continuations prohibits merging their sources.
theorem suffixSeparation {X A : Type} (run : X → List A → X) (out : X → Bool)
    (x y : X) (a : List A) (h : out (run x a) ≠ out (run y a)) :
    x ≠ y := by
  intro eq
  exact h (eq ▸ rfl)

-- Move a square at the blank to any state under conjugacy.
theorem transport {X : Type} (s : X) (u t inv z : X → X)
    (undo : ∀ x, t (inv x) = x) (central : ∀ x, t (z x) = z (t x))
    (h : inv (u (t (inv (u (t s))))) = z s) :
    u (u (t s)) = z (t s) := by
  have a := congrArg t h
  simp only [undo, central] at a
  exact a

-- Composition of permutations, without invertibility assumed as a separate hypothesis.
def bitAct {X : Type} (z : X → X) (a : Bool) (x : X) := if a then z x else x

theorem squarePolar {X : Type} (u v z : X → X) (a b c : Bool)
    (zz : ∀ x, z (z x) = x) (uz : ∀ x, u (z x) = z (u x))
    (vz : ∀ x, v (z x) = z (v x))
    (uu : ∀ x, u (u x) = bitAct z a x) (vv : ∀ x, v (v x) = bitAct z b x)
    (uv : ∀ x, u (v (u (v x))) = bitAct z c x) (x : X) :
    v (u x) = bitAct z (a ^^ b ^^ c) (u (v x)) := by
  have h := congrArg u (uv (v x))
  cases a <;> cases b <;> cases c <;>
    simp only [uu, vv, bitAct, Bool.false_eq_true, if_false, if_true, uz, vz, zz,
      Bool.false_bne, Bool.true_bne, Bool.false_xor, Bool.true_xor] at h ⊢ <;>
    first | exact h | exact (show _ from by simpa [zz] using congrArg z h)

theorem orderFlip (a b c : Bool) (q : ((a ^^ b) ^^ c) = true) (p : Bool) :
    (p ^^ (a ^^ b ^^ c)) ≠ p := by decide +revert

-- Pairwise disjoint toggles. Changing the mask selects exactly the other edge.
theorem fork (p a b : Bool) :
    let x := (p ^^ a,a)
    let y := ((!p) ^^ b,b)
    (x.1 ≠ y.1 ∧ x.2 = y.2) ∨ (x.1 = y.1 ∧ x.2 ≠ y.2) := by
  decide +revert

-- For arbitrary mixing maps, an invisible response must lie in the shared kernel.
theorem jointKernel {T M S : Type} [Zero T] [Zero S] (f : M → T → S)
    (detect : ∀ a, a ≠ 0 → ∃ m, f m a ≠ 0)
    (a : T) (h : ∀ m, f m a = 0) : a = 0 := by
  apply Classical.byContradiction
  intro bad
  obtain ⟨m, hm⟩ := detect a bad
  exact hm (h m)

theorem cancellation {X R : Type} (record : List X → R)
    (separate : ∀ a b, record a = record b → a = b)
    (a b : List X) (x y : X)
    (h : record (x :: a) = record (y :: b)) : record a = record b :=
  congrArg record (List.cons.inj (separate _ _ h)).2

#print axioms centralLoop

-- k = number of stabilizer grades, a power of two. Nine disjoint translates in J8.
theorem packing (r : Nat) (h : 9 * 2 ^ r ≤ 256) : 2 ^ r ≤ 16 := by
  by_cases h4 : r ≤ 4
  · exact Nat.pow_le_pow_right (by decide : 0 < 2) h4
  · have h5 := Nat.pow_le_pow_right (by decide : 0 < 2) (show 5 ≤ r by omega)
    omega

-- The constructive bound pins down both the stabilizer and the two-point orbits.
theorem sharpJ8 (r m s : Nat) (h : 9 * 2 ^ r ≤ 256)
    (orbit : 256 * m ≤ s * 2 ^ r) (contrast : 2 ≤ m) (upper : s ≤ 32) :
    s = 32 ∧ 2 ^ r = 16 ∧ m = 2 := by
  have k := packing r h
  have a := Nat.mul_le_mul_left s k
  have b := Nat.mul_le_mul_right (2 ^ r) upper
  omega

theorem lostPair (ai aj cross : Bool)
    (aa : ai = true) (bb : aj = true) :
    ((ai ^^ aj ^^ cross) = true) ↔ cross = true := by
  decide +revert

#print axioms packing
#print axioms sharpJ8
#print axioms lostPair
#print axioms cannotReset
#print axioms suffixSeparation
#print axioms transport
#print axioms squarePolar
#print axioms orderFlip
#print axioms fork
#print axioms jointKernel
#print axioms cancellation
end Echo
