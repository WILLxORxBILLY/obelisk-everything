import Std

set_option autoImplicit false
namespace Compatible
variable {n : Nat}
abbrev Form (m : Nat) := BitVec m → BitVec m → Bool

def turn (B : Form n) (a x : BitVec n) := if B a x then a ^^^ x else x
def run (B : Form n) (w : List (BitVec n)) (x : BitVec n) :=
  w.foldl (fun v a => turn B a v) x

/-- Preserving all pair comparisons is necessary, for arbitrary word length.
The equations are alternation, symmetry and left bilinearity over F₂. -/
theorem preserves (B : Form n)
    (alt : ∀ v, B v v = false) (sym : ∀ u v, B u v = B v u)
    (bil : ∀ u v z, B (u ^^^ v) z = (B u z ^^ B v z))
    (w : List (BitVec n)) (x y : BitVec n) :
    B (run B w x) (run B w y) = B x y := by
  induction w generalizing x y with
  | nil => rfl
  | cons a w ih =>
    change B (run B w (turn B a x)) (run B w (turn B a y)) = _
    rw [ih]
    have right (u v z : BitVec n) : B z (u ^^^ v) = (B z u ^^ B z v) := by
      rw [sym, bil, sym u z, sym v z]
    unfold turn
    cases ax : B a x <;> cases ay : B a y <;>
      simp [bil, right, alt, ax, ay, sym x a]

/-- In the contact code B(P,S)=B(P,R), so b-translation
forces B(P,Q)=1 and equality of the two cross entries. -/
theorem necessary (B : Form n)
    (alt : ∀ v, B v v = false) (sym : ∀ u v, B u v = B v u)
    (bil : ∀ u v z, B (u ^^^ v) z = (B u z ^^ B v z))
    (w : List (BitVec n)) (P Q R S : BitVec n)
    (hit : B R S = true) (cross : B P S = B P R)
    (hp : run B w P = R) (hq : run B w Q = S) (hs : run B w S = Q) :
    B P Q = true ∧ B P R = B Q R := by
  have h := preserves B alt sym bil w P Q
  have k := preserves B alt sym bil w P S
  rw [hp, hq, hit] at h
  rw [hp, hs, sym R Q, cross] at k
  exact ⟨h.symm,k.symm⟩

/-- Nonzero charge-zero displacement with two charge-one actors
must use both. This bound even allows arbitrary pair predicates. -/
theorem both (B : Form n) (q : BitVec n → Bool)
    (a b x : BitVec n) (ha : q a = true) (hb : q b = true)
    (move : turn B b (turn B a x) ≠ x)
    (sing : q (turn B b (turn B a x) ^^^ x) = false) :
    (turn B b (turn B a x) ^^^ x) = b ^^^ a := by
  have cancel (c : BitVec n) : c ^^^ x ^^^ x = c := by
    rw [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero]
  by_cases h : B a x = true
  · have left : turn B a x = a ^^^ x := ite_eq_left h
    rw [left] at sing ⊢
    by_cases k : B b (a ^^^ x) = true
    · rw [show turn B b (a ^^^ x) = b ^^^ (a ^^^ x) from ite_eq_left k,
          ← BitVec.xor_assoc, cancel]
    · rw [show turn B b (a ^^^ x) = a ^^^ x from ite_eq_right k, cancel, ha] at sing
      contradiction
  · have left : turn B a x = x := ite_eq_right h
    rw [left] at move sing
    by_cases k : B b x = true
    · rw [show turn B b x = b ^^^ x from ite_eq_left k, cancel, hb] at sing
      contradiction
    · exact (move (ite_eq_right k)).elim

theorem no_two (B : Form n) (q : BitVec n → Bool)
    (a b P Q R S : BitVec n) (ha : q a = true) (hb : q b = true)
    (rp : R ≠ P) (sq : S ≠ Q) (diff : R ^^^ P ≠ S ^^^ Q)
    (i : q (R ^^^ P) = false) (j : q (S ^^^ Q) = false)
    (hp : turn B b (turn B a P) = R) (hq : turn B b (turn B a Q) = S) :
    False := by
  subst R S
  exact diff ((both B q a b P ha hb rp i).trans (both B q a b Q ha hb sq j).symm)

def dot6 (x y : BitVec 6) :=
  let vals : List (BitVec 6) := [36,20,11,4,2,1]
  let row := (List.range 6).foldl
    (fun u i => if x.getLsbD i then u ^^^ (vals[i]?.getD 0) else u) (0 : BitVec 6)
  (List.range 6).foldl
    (fun t i => t ^^ (row.getLsbD i && y.getLsbD i)) false

def chart (r s : BitVec 6) (w : List (BitVec 6)) : Bool :=
  let xs := [8,52,r,s]
  xs.map (turn dot6 1) == xs &&
  xs.map (turn dot6 2) == [8,52,s,r] &&
  ([1,2].map (run dot6 [4,7]) == [2,1]) &&
  xs.map (run dot6 w) == [r,s,8,52]

set_option maxRecDepth 10000
set_option maxHeartbeats 1000000

theorem observed : chart 16 18 [57,7,31] = true ∧ chart 45 47 [27,37] = true ∧
    dot6 8 11 = false ∧ dot6 16 18 = true := by decide

#print axioms preserves
#print axioms necessary
#print axioms both
#print axioms no_two
#print axioms observed
end Compatible
