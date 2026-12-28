/-! # Two bare pairs are two disclosures. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
The frame `Wd`, a disclosure `ext`, a further bare pair `fresh` and "the same up to renaming" `Same` are copied from `SameFrame.lean` (steps 62, 68).
New here: from "The trade" on. The mathematics is known: a frame with a charge is fixed by its rank and its Arf invariant (Arf 1941). A bare pair has Arf invariant 1,
and the pair that a disclosure adds has 0. New is the reading, and the explicit renaming on the register's own definitions. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace PairsForDisclosures
structure Wd where
  V : Type
  add : V → V → V
  z : V
  B : V → V → Bool
  q : V → Bool
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zadd : ∀ a, add z a = a
  self : ∀ a, add a a = z
  Bsymm : ∀ x y, B x y = B y x
  Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  Bself : ∀ x, B x x = false
  charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)

namespace Wd
variable (W : Wd)
theorem addz (a : W.V) : W.add a W.z = a := by rw [W.comm, W.zadd]
theorem cancel (a b : W.V) : W.add a (W.add a b) = b := by rw [← W.assoc, W.self, W.zadd]
theorem BaddR (x y w : W.V) : W.B w (W.add x y) = xor (W.B w x) (W.B w y) := by
  rw [W.Bsymm, W.Badd, W.Bsymm x, W.Bsymm y]
theorem Bz (x : W.V) : W.B W.z x = false := by
  have h := W.Badd x x x; rw [W.self] at h; have k := W.Badd x x
  rw [W.self] at k; rw [k x]; cases W.B x x <;> rfl
theorem qz : W.q W.z = false := by
  have h := W.charge W.z W.z; rw [W.self, W.Bself] at h; cases k : W.q W.z <;> rw [k] at h <;> simp at h ⊢
theorem same {a b : W.V} (h : W.add a b = W.z) : a = b := by
  have k := W.cancel a b; rw [h, W.addz] at k; exact k
end Wd

/-- One disclosure (steps 59, 62). The new meanings are v + a·r + b·ρ: r is the difference between the trace and its meaning, uncharged and silent
to the old frame; ρ is silent to the old frame, other to r, with any charge c. -/
def ext (W : Wd) (c : Bool) : Wd where
  V := W.V × Bool × Bool
  add x y := (W.add x.1 y.1, xor x.2.1 y.2.1, xor x.2.2 y.2.2)
  z := (W.z, false, false)
  B x y := xor (W.B x.1 y.1) (xor (x.2.1 && y.2.2) (x.2.2 && y.2.1))
  q x := xor (W.q x.1) (xor (x.2.1 && x.2.2) (x.2.2 && c))
  assoc := by rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩ ⟨d, d1, d2⟩; simp [W.assoc]
  comm := by rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp [W.comm a b, Bool.xor_comm a1, Bool.xor_comm a2]
  zadd := by rintro ⟨a, a1, a2⟩; simp [W.zadd]
  self := by rintro ⟨a, a1, a2⟩; simp [W.self]
  Bsymm := by
    rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp only [W.Bsymm a b]
    cases W.B b a <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> rfl
  Badd := by
    rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩ ⟨d, d1, d2⟩; simp only [W.Badd]
    cases W.B a d <;> cases W.B b d <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> cases d1 <;> cases d2 <;> rfl
  Bself := by rintro ⟨a, a1, a2⟩; simp only [W.Bself]; cases a1 <;> cases a2 <;> rfl
  charge := by
    rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp only [W.charge]
    cases W.q a <;> cases W.q b <;> cases W.B a b <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> cases c <;> rfl

/-- The first charge plane: u, v, u + v, all charged. -/
def pair : Wd where
  V := Bool × Bool
  add x y := (xor x.1 y.1, xor x.2 y.2)
  z := (false, false)
  B x y := xor (x.1 && y.2) (x.2 && y.1)
  q x := x.1 || x.2
  assoc := by rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩; simp
  comm := by rintro ⟨a, b⟩ ⟨c, d⟩; simp [Bool.xor_comm a, Bool.xor_comm b]
  zadd := by rintro ⟨a, b⟩; simp
  self := by rintro ⟨a, b⟩; simp
  Bsymm := by rintro ⟨a, b⟩ ⟨c, d⟩; cases a <;> cases b <;> cases c <;> cases d <;> rfl
  Badd := by rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩; cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
  Bself := by rintro ⟨a, b⟩; cases a <;> cases b <;> rfl
  charge := by rintro ⟨a, b⟩ ⟨c, d⟩; cases a <;> cases b <;> cases c <;> cases d <;> rfl

/-- A further started plane: silent to everything before it. -/
def fresh (W : Wd) : Wd where
  V := W.V × Bool × Bool
  add x y := (W.add x.1 y.1, xor x.2.1 y.2.1, xor x.2.2 y.2.2)
  z := (W.z, false, false)
  B x y := xor (W.B x.1 y.1) (xor (x.2.1 && y.2.2) (x.2.2 && y.2.1))
  q x := xor (W.q x.1) (x.2.1 || x.2.2)
  assoc := by rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩ ⟨d, d1, d2⟩; simp [W.assoc]
  comm := by rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp [W.comm a b, Bool.xor_comm a1, Bool.xor_comm a2]
  zadd := by rintro ⟨a, a1, a2⟩; simp [W.zadd]
  self := by rintro ⟨a, a1, a2⟩; simp [W.self]
  Bsymm := by
    rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp only [W.Bsymm a b]
    cases W.B b a <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> rfl
  Badd := by
    rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩ ⟨d, d1, d2⟩; simp only [W.Badd]
    cases W.B a d <;> cases W.B b d <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> cases d1 <;> cases d2 <;> rfl
  Bself := by rintro ⟨a, a1, a2⟩; simp only [W.Bself]; cases a1 <;> cases a2 <;> rfl
  charge := by
    rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp only [W.charge]
    cases W.q a <;> cases W.q b <;> cases W.B a b <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> rfl


/-- Two frames are the same up to renaming: a one-to-one renaming that keeps fusion, comparison and charge. -/
structure Same (W U : Wd) where
  to : W.V → U.V
  back : U.V → W.V
  left : ∀ x, back (to x) = x
  right : ∀ y, to (back y) = y
  keepsAdd : ∀ x y, to (W.add x y) = U.add (to x) (to y)
  keepsB : ∀ x y, U.B (to x) (to y) = W.B x y
  keepsQ : ∀ x, U.q (to x) = W.q x

def Same.refl (W : Wd) : Same W W := ⟨id, id, fun _ => rfl, fun _ => rfl, fun _ _ => rfl, fun _ _ => rfl, fun _ => rfl⟩
def Same.trans {W U X : Wd} (s : Same W U) (t : Same U X) : Same W X where
  to := t.to ∘ s.to
  back := s.back ∘ t.back
  left x := by simp [t.left, s.left]
  right x := by simp [s.right, t.right]
  keepsAdd x y := by simp [s.keepsAdd, t.keepsAdd]
  keepsB x y := by simp [s.keepsB, t.keepsB]
  keepsQ x := by simp [s.keepsQ, t.keepsQ]

/-- **What the reader reads does not matter.** The disclosed meaning m does not enter the frame `ext W c` at all, and the reader's row w enters only
through the bit c. The renaming ρ ↦ ρ + r turns one value of c into the other. -/
def reader_does_not_matter (W : Wd) (c : Bool) : Same (ext W c) (ext W (!c)) where
  to x := (x.1, xor x.2.1 x.2.2, x.2.2)
  back x := (x.1, xor x.2.1 x.2.2, x.2.2)
  left := by rintro ⟨v, a, b⟩; cases a <;> cases b <;> rfl
  right := by rintro ⟨v, a, b⟩; cases a <;> cases b <;> rfl
  keepsAdd := by rintro ⟨v, a, b⟩ ⟨w, d, e⟩; cases a <;> cases b <;> cases d <;> cases e <;> rfl
  keepsB := by
    rintro ⟨v, a, b⟩ ⟨w, d, e⟩; simp only [ext]
    cases W.B v w <;> cases a <;> cases b <;> cases d <;> cases e <;> rfl
  keepsQ := by rintro ⟨v, a, b⟩; simp only [ext]; cases W.q v <;> cases a <;> cases b <;> cases c <;> rfl

/-- Disclosing in the same frame, or in one that is the same up to renaming, gives the same frame. -/
def disclosures_agree {W U : Wd} (s : Same W U) (c : Bool) : Same (ext W c) (ext U c) where
  to x := (s.to x.1, x.2)
  back x := (s.back x.1, x.2)
  left := by rintro ⟨v, a⟩; simp [s.left]
  right := by rintro ⟨v, a⟩; simp [s.right]
  keepsAdd := by rintro ⟨v, a, b⟩ ⟨w, d, e⟩; simp [ext, s.keepsAdd]
  keepsB := by rintro ⟨v, a, b⟩ ⟨w, d, e⟩; simp [ext, s.keepsB]
  keepsQ := by rintro ⟨v, a, b⟩; simp [ext, s.keepsQ]

/-- The frame after a list of disclosures, given by their bits. -/
def after (W : Wd) : List Bool → Wd
  | [] => W
  | c :: l => ext (after W l) c
/-- **Only the number of disclosures matters.** -/
theorem only_the_number_matters (W : Wd) : ∀ l k : List Bool, l.length = k.length → Nonempty (Same (after W l) (after W k))
  | [], [], _ => ⟨.refl W⟩
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h
  | c :: l, d :: k, h => by
      obtain ⟨s⟩ := only_the_number_matters W l k (by simpa using h)
      have t := disclosures_agree s c
      by_cases e : c = d
      · subst e; exact ⟨t⟩
      · have : d = !c := by cases c <;> cases d <;> simp_all
        subst this; exact ⟨t.trans (reader_does_not_matter _ c)⟩

/-! ## The trade -/
def fresh_agrees {W U : Wd} (s : Same W U) : Same (fresh W) (fresh U) where
  to x := (s.to x.1, x.2)
  back x := (s.back x.1, x.2)
  left := by rintro ⟨a, b⟩; simp [s.left]
  right := by rintro ⟨a, b⟩; simp [s.right]
  keepsAdd := by rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp only [fresh, s.keepsAdd]
  keepsB := by rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp only [fresh, s.keepsB]
  keepsQ := by rintro ⟨a, a1, a2⟩; simp only [fresh, s.keepsQ]
/-- **1. Two bare pairs added to any frame are the same as two disclosures added to it.** With x1, j1 and x2, j2 for the two pairs: the first
disclosure's pair is x1 + x2 (uncharged) and j1 (charged), the second's is j1 + j2 (uncharged) and x2 (charged). -/
def two_pairs_are_two_disclosures (W : Wd) : Same (fresh (fresh W)) (ext (ext W true) true) where
  to p := ((p.1.1, p.1.2.1, xor p.1.2.2 p.2.2), p.2.2, xor p.2.1 p.1.2.1)
  back p := ((p.1.1, p.1.2.1, xor p.1.2.2 p.2.1), xor p.2.2 p.1.2.1, p.2.1)
  left := by rintro ⟨⟨v, a, b⟩, c, d⟩; simp
  right := by rintro ⟨⟨v, a, b⟩, c, d⟩; simp
  keepsAdd := by
    rintro ⟨⟨v, a, b⟩, c, d⟩ ⟨⟨v', a', b'⟩, c', d'⟩; simp only [fresh, ext]
    cases a <;> cases b <;> cases c <;> cases d <;> cases a' <;> cases b' <;> cases c' <;> cases d' <;> rfl
  keepsB := by
    rintro ⟨⟨v, a, b⟩, c, d⟩ ⟨⟨v', a', b'⟩, c', d'⟩; simp only [fresh, ext]
    cases W.B v v' <;> cases a <;> cases b <;> cases c <;> cases d <;> cases a' <;> cases b' <;> cases c' <;> cases d' <;> rfl
  keepsQ := by
    rintro ⟨⟨v, a, b⟩, c, d⟩; simp only [fresh, ext]
    cases W.q v <;> cases a <;> cases b <;> cases c <;> cases d <;> rfl
/-- **A disclosure of any trace, by any reader, is `ext`.** W is the frame so far, with earlier disclosures in it. m is the meaning of the trace, any item of W, other to
earlier traces or not. w is an item of W with the same answers on W as the reader. In `ext W c` let t = (m, r) be the trace and R = (w, ρ) the reader. Then:
the trace is compared with everything in W as its meaning is (decision 2), and has its charge; the reader answers on W as w does; the reader tells the trace
from its meaning, which is what a disclosure is; and every profile is v, plus t or not, plus R or not, in exactly one way. -/
theorem any_trace_any_reader (W : Wd) (m w : W.V) (c : Bool) :
    let X := ext W c; let old := fun v : W.V => ((v, false, false) : X.V); let t : X.V := (m, true, false); let R : X.V := (w, false, true)
    (∀ v, X.B t (old v) = W.B m v) ∧ X.q t = W.q m ∧ (∀ v, X.B R (old v) = W.B w v) ∧ X.B R t = !X.B R (old m) ∧
    (∀ p : X.V, ∃ (v : W.V) (a b : Bool), p = X.add (old v) (X.add (if a then t else X.z) (if b then R else X.z))) ∧
    ∀ (v : W.V) (a b : Bool) (v' : W.V) (a' b' : Bool), X.add (old v) (X.add (if a then t else X.z) (if b then R else X.z)) =
      X.add (old v') (X.add (if a' then t else X.z) (if b' then R else X.z)) → v = v' ∧ a = a' ∧ b = b' := by
  have back : ∀ v x : W.V, W.add (W.add v x) x = v := fun v x => by rw [W.assoc, W.self, W.addz]
  refine ⟨fun v => by simp [ext], by simp [ext], fun v => by simp [ext], by simp only [ext]; cases W.B w m <;> rfl, ?_, ?_⟩
  · rintro ⟨v, a, b⟩
    refine ⟨W.add v (W.add (if a then m else W.z) (if b then w else W.z)), a, b, ?_⟩
    cases a <;> cases b <;> simp [ext, W.addz, W.zadd, back]
  · intro v a b v' a' b' h
    have h1 : a = a' := by
      have := congrArg (fun p => p.2.1) h; revert this; cases a <;> cases a' <;> cases b <;> cases b' <;> simp [ext]
    have h2 : b = b' := by
      have := congrArg (fun p => p.2.2) h; revert this; cases a <;> cases a' <;> cases b <;> cases b' <;> simp [ext]
    subst h1; subst h2
    refine ⟨?_, rfl, rfl⟩
    have k := congrArg (fun p => p.1) h
    have can : ∀ x : W.V, W.add v x = W.add v' x → v = v' := fun x e => by rw [← back v x, e, back]
    exact can _ k
/-- W with n further bare pairs -/
def more (W : Wd) : Nat → Wd
  | 0 => W
  | n + 1 => fresh (more W n)
/-- **2. So any even number of further bare pairs is that many disclosures, however they are read.** -/
theorem an_even_number (W : Wd) : ∀ (k : Nat) (l : List Bool), l.length = 2 * k → Nonempty (Same (more W (2 * k)) (after W l)) := by
  have base : ∀ k : Nat, Nonempty (Same (more W (2 * k)) (after W (List.replicate (2 * k) true))) := by
    intro k
    induction k with
    | zero => exact ⟨.refl W⟩
    | succ k ih =>
      obtain ⟨s⟩ := ih
      exact ⟨((fresh_agrees (fresh_agrees s)).trans (two_pairs_are_two_disclosures _))⟩
  intro k l h
  obtain ⟨s⟩ := base k
  obtain ⟨t⟩ := only_the_number_matters W (List.replicate (2 * k) true) l (by simp [h])
  exact ⟨s.trans t⟩
/-- **3. Three bare pairs are one bare pair with two disclosures.** -/
theorem three_pairs_are_one_disclosed_twice (c d : Bool) : Nonempty (Same (more pair 2) (after pair [c, d])) := an_even_number pair 1 [c, d] rfl

/-! ## Two bare pairs are not one with one disclosure -/
/-- two silent charged items are linked by a third charged item that is other to both -/
def Linked (W : Wd) : Prop := ∃ a b e : W.V, W.q a = true ∧ W.q b = true ∧ W.q e = true ∧ W.B a b = false ∧ a ≠ b ∧ W.B e a = true ∧ W.B e b = true
theorem linked_same {W U : Wd} (s : Same W U) (h : Linked W) : Linked U := by
  obtain ⟨a, b, e, qa, qb, qe, ab, ne, ea, eb⟩ := h
  exact ⟨s.to a, s.to b, s.to e, by rw [s.keepsQ, qa], by rw [s.keepsQ, qb], by rw [s.keepsQ, qe], by rw [s.keepsB, ab],
    fun x => ne (by rw [← s.left a, x, s.left]), by rw [s.keepsB, ea], by rw [s.keepsB, eb]⟩
/-- all triples on two bare pairs, by going through them (three times four bits) -/
theorem none_linked : ∀ a b c d a' b' c' d' x y z w : Bool,
    ((xor (a || b) (c || d)) && (xor (a' || b') (c' || d')) && (xor (x || y) (z || w)) &&
      !(xor (xor (a && b') (b && a')) (xor (c && d') (d && c'))) && !(a == a' && b == b' && c == c' && d == d') &&
      (xor (xor (x && b) (y && a)) (xor (z && d) (w && c))) && (xor (xor (x && b') (y && a')) (xor (z && d') (w && c')))) = false := by decide +kernel
/-- **4. Two bare pairs are never one bare pair with one disclosure:** after a disclosure two silent charged items can be linked by a charged one, and
on two bare pairs none are (step 92). -/
theorem two_pairs_are_not_one_disclosed (c : Bool) : ¬ Nonempty (Same (after pair [c]) (more pair 1)) := by
  rintro ⟨s⟩
  have ne0 : (((true, false), true, false) : (Bool × Bool) × Bool × Bool) ≠ ((true, false), false, false) := by decide
  have h : Linked (after pair [c]) :=
    ⟨((true, false), true, false), ((true, false), false, false), ((false, true), false, false), by cases c <;> rfl, by cases c <;> rfl, by cases c <;> rfl,
      rfl, ne0, rfl, rfl⟩
  obtain ⟨⟨⟨a, b⟩, c1, d1⟩, ⟨⟨a', b'⟩, c', d'⟩, ⟨⟨x, y⟩, z, w⟩, qa, qb, qe, ab, ne, ea, eb⟩ := linked_same s h
  have k := none_linked a b c1 d1 a' b' c' d' x y z w
  have ne' : (a == a' && b == b' && c1 == c' && d1 == d') = false := by
    cases t : (a == a' && b == b' && c1 == c' && d1 == d')
    · rfl
    · simp only [Bool.and_eq_true, beq_iff_eq] at t
      obtain ⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl⟩ := t
      exact absurd rfl ne
  simp only [more, fresh, pair] at qa qb qe ab ea eb
  rw [qa, qb, qe, ab, ea, eb, ne'] at k
  cases k
end PairsForDisclosures
#print axioms PairsForDisclosures.two_pairs_are_two_disclosures
#print axioms PairsForDisclosures.any_trace_any_reader
#print axioms PairsForDisclosures.an_even_number
#print axioms PairsForDisclosures.three_pairs_are_one_disclosed_twice
#print axioms PairsForDisclosures.two_pairs_are_not_one_disclosed
