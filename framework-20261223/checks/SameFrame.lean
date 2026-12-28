/-! # Which disclosure does not matter, and two planes with one member between them are a disclosure (steps 62, 68).
Lean 4.15.0 core, no Mathlib. The matches are written down, so no classification of charges is cited. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace SameFrame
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

/-! ## Two further planes, x and y, with one member between them: "u with u", x = y = u (step 68). -/
def member (W : Wd) : (fresh (fresh W)).V := ((W.z, true, false), true, false)
/-- What is read off a profile that is silent to the member. -/
def readOff (W : Wd) (p : (fresh (fresh W)).V) : (ext W true).V := (p.1.1, p.1.2.2, xor p.1.2.1 p.2.1)
/-- **Two planes with one member between them are a disclosure, in any frame.** On profiles silent to the member, `readOff` keeps fusion, comparison and
charge, reaches every profile of the disclosed frame, and forgets exactly the member. -/
theorem two_planes_and_a_member_is_a_disclosure (W : Wd) :
    (∀ p p', (fresh (fresh W)).B p (member W) = false → (fresh (fresh W)).B p' (member W) = false →
      readOff W ((fresh (fresh W)).add p p') = (ext W true).add (readOff W p) (readOff W p') ∧
      (ext W true).B (readOff W p) (readOff W p') = (fresh (fresh W)).B p p' ∧ (ext W true).q (readOff W p) = (fresh (fresh W)).q p ∧
      (readOff W p = readOff W p' → p' = p ∨ p' = (fresh (fresh W)).add p (member W))) ∧
    ∀ y, ∃ p, (fresh (fresh W)).B p (member W) = false ∧ readOff W p = y := by
  constructor
  · rintro ⟨⟨v, a, b⟩, c, d⟩ ⟨⟨v', a', b'⟩, c', d'⟩ h h'
    have bz : ∀ x, W.B x W.z = false := fun x => by rw [W.Bsymm, W.Bz]
    have e : b = d := by simp only [fresh, member, bz] at h; cases b <;> cases d <;> cases a <;> cases c <;> simp_all
    have e' : b' = d' := by simp only [fresh, member, bz] at h'; cases b' <;> cases d' <;> cases a' <;> cases c' <;> simp_all
    subst e; subst e'
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [readOff, fresh, ext]; cases a <;> cases a' <;> cases c <;> cases c' <;> rfl
    · simp only [readOff, fresh, ext]
      cases W.B v v' <;> cases a <;> cases a' <;> cases b <;> cases b' <;> cases c <;> cases c' <;> rfl
    · simp only [readOff, fresh, ext]; cases W.q v <;> cases a <;> cases b <;> cases c <;> rfl
    · intro k
      have k1 : v = v' := congrArg (fun t => t.1) k
      have k2 : b = b' := congrArg (fun t => t.2.1) k
      have k3 : xor a c = xor a' c' := congrArg (fun t => t.2.2) k
      subst k1; subst k2; revert k3
      simp only [fresh, member, W.addz]
      cases a <;> cases a' <;> cases c <;> cases c' <;> cases b <;> simp
  · rintro ⟨v, a, b⟩
    refine ⟨((v, b, a), false, a), ?_, ?_⟩
    · have bz : W.B v W.z = false := by rw [W.Bsymm, W.Bz]
      simp only [fresh, member, bz]; cases a <;> cases b <;> rfl
    · simp [readOff]
end SameFrame
#print axioms SameFrame.only_the_number_matters
#print axioms SameFrame.two_planes_and_a_member_is_a_disclosure
