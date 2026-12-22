import ReturnReading

/-! Sixteen states in four visible fibres. Products act rightmost first.
Only the two indicated triangles are queried. Their reversals must
persist, but no relabeling symmetry or common square is stipulated. -/
namespace TwistStudy.Memory.Return
open Circuit
abbrev X := V × V
abbrev Move := X → X
def Covers (f : Move) (v : V) := (∀ x, (f x).1 = xor x.1 v) ∧
  (∀ x y, f x = f y → x = y) ∧ ∀ y, ∃ x, f x = y
structure Machine where
  P : Move
  Q : Move
  R : Move
  p : Covers P 1
  q : Covers Q 2
  r : Covers R 3
  repeats : ∀ x, P (P x) ≠ x ∧ Q (Q x) ≠ x ∧ R (R x) ≠ x
  persists : ∀ x, P (Q (R x)) ≠ x ∧ Q (P (R x)) ≠ x ∧
    R (Q (P x)) ≠ x ∧ R (P (Q x)) ≠ x
  order : ∀ x, P (Q x) ≠ Q (P x)
  pr : ∀ x, P (R x) ≠ R (P x)
  qr : ∀ x, Q (R x) ≠ R (Q x)

namespace Machine
variable (m : Machine)
def S (x : X) := m.P (m.P x)
def T (x : X) := m.P (m.Q (m.R x))
def U (x : X) := m.Q (m.P (m.R x))
def Test := ∀ x, Reads (panel (m.T x) (m.U x) (m.S x) (m.Q (m.Q x)) (m.R (m.R x))) tri
def Common := ∀ x, m.Q (m.Q x) = m.S x ∧ m.R (m.R x) = m.S x

theorem home (x : X) :
    (m.S x).1 = x.1 ∧ (m.Q (m.Q x)).1 = x.1 ∧ (m.R (m.R x)).1 = x.1 ∧
    (m.T x).1 = x.1 ∧ (m.U x).1 = x.1 := by
  simp only [S,T,U,m.p.1,m.q.1,m.r.1]
  generalize x.1 = v
  revert v; decide

theorem fourth (x y : X) (h : (m.S x ≠ m.T x ∧ m.S x ≠ m.U x))
    (hy : y.1 = x.1) (p : y ≠ x) (q : y ≠ m.T x) (r : y ≠ m.U x) : y = m.S x := by
  obtain ⟨hs,_,_,ht,hu⟩ := m.home x
  have ne {a b : X} (ha : a.1 = x.1) (hb : b.1 = x.1) (d : a ≠ b) : a.2 ≠ b.2 :=
    fun e => d (Prod.ext (ha.trans hb.symm) e)
  have k := m.persists x
  exact Prod.ext (hy.trans hs.symm) (WithoutRenaming.shared x.2 (m.T x).2 (m.U x).2 y.2
    (m.S x).2 (ne rfl ht (Ne.symm k.1)) (ne rfl hu (Ne.symm k.2.1))
    (ne ht hu (m.order (m.R x))) ⟨ne hy rfl p,ne hy ht q,ne hy hu r⟩
    ⟨ne hs rfl (m.repeats x).1,ne hs ht h.1,ne hs hu h.2⟩)

theorem separate (h : m.Test) (x : X) : m.S x ≠ m.T x ∧ m.S x ≠ m.U x :=
  ((panel_iff _ _ _ _ _).mp (h x)).1

theorem common (h : m.Test) : m.Common := by
  intro x
  obtain ⟨s,q,r⟩ := (panel_iff _ _ _ _ _).mp (h x)
  exact ⟨m.fourth x _ s (m.home x).2.1 (m.repeats x).2.1 q.1 q.2,
    m.fourth x _ s (m.home x).2.2.1 (m.repeats x).2.2 r.1 r.2⟩

theorem exhaust (h : m.Test) (x y : X) (he : y.1 = x.1) :
    y = x ∨ y = m.S x ∨ y = m.T x ∨ y = m.U x := by
  have := m.fourth x y (m.separate h x) he
  grind

theorem sp (x : X) : m.P (m.S x) = m.S (m.P x) := rfl
theorem sq (h : m.Test) (x : X) : m.Q (m.S x) = m.S (m.Q x) := by
  rw [← (m.common h x).1,(m.common h (m.Q x)).1]
theorem sr (h : m.Test) (x : X) : m.R (m.S x) = m.S (m.R x) := by
  rw [← (m.common h x).2,(m.common h (m.R x)).2]
theorem injS (x y : X) (e : m.S x = m.S y) : x = y :=
  m.p.2.1 _ _ (m.p.2.1 _ _ e)

-- S cubed cannot be either triangle, since the reversed triangle
-- composed with the forward one is S cubed and has no fixed point.
theorem cube (h : m.Test) (x : X) :
    m.S (m.S (m.S x)) ≠ m.T x ∧ m.S (m.S (m.S x)) ≠ m.U x := by
  have a : m.R (m.Q (m.P (m.T x))) = m.S (m.S (m.S x)) := by
    change m.R (m.Q (m.S (m.Q (m.R x)))) = _
    rw [m.sq h,(m.common h _).1,m.sr h,m.sr h,(m.common h _).2]
  have b : m.R (m.P (m.Q (m.U x))) = m.S (m.S (m.S x)) := by
    unfold U
    rw [(m.common h _).1,m.sp]
    change m.R (m.S (m.S (m.R x))) = _
    rw [m.sr h,m.sr h,(m.common h _).2]
  exact ⟨fun e => (m.persists (m.T x)).2.2.1 (a.trans e),
    fun e => (m.persists (m.U x)).2.2.2 (b.trans e)⟩

theorem involution (h : m.Test) (x : X) : m.S (m.S x) = x := by
  have same (y : X) (e : y.1 = x.1) := m.exhaust h x (m.S y) ((m.home y).1.trans e)
  obtain ⟨hs,_,_,ht,hu⟩ := m.home x
  have a := same _ hs
  have b := same _ ((m.home (m.S x)).1.trans hs)
  have c := same _ ht
  have d := same _ hu
  have e := m.cube h x
  have f := m.separate h x
  have fix (y : X) : m.S y ≠ y := (m.repeats y).1
  have hinj := m.injS
  have ne : m.T x ≠ m.U x := m.order (m.R x)
  have p : m.T x ≠ x := (m.persists x).1
  have q : m.U x ≠ x := (m.persists x).2.1
  grind only

theorem other (h : m.Test) (x : X) : m.S (m.T x) = m.U x := by
  have he := m.exhaust h x (m.S (m.T x)) (((m.home _).1).trans (m.home x).2.2.2.1)
  have a := m.involution h x
  have b := m.separate h x
  have c : m.S (m.T x) ≠ m.T x := (m.repeats _).1
  have d : m.T x ≠ x := (m.persists _).1
  have hinj := m.injS
  grind only

#print axioms common
#print axioms involution
#print axioms other
end Machine
end TwistStudy.Memory.Return
