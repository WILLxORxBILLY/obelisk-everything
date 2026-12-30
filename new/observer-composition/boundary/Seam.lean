import Std

/- The inputs in this file are comparison answers, never owner identifiers.
   No probabilities, clocks, chosen continuation, or finite dimension.
   xor is F4. Boolean multiplication is used to *state* the cross table. -/
namespace Seam

variable {L R X : Type}

-- One witnessed rectangle determines its two attachment tests.
theorem rectify (C : L → R → Bool) (a : L) (b : R)
    (h : ∀ x y, C x y = (C x b && C a y)) :
    ∃ (p : L → Bool) (q : R → Bool), ∀ x y, C x y = (p x && q y) :=
  ⟨fun x => C x b, fun y => C a y, h⟩

theorem unique (C : L → R → Bool) (a : L) (b : R)
    (pos : C a b = true) (p : L → Bool) (q : R → Bool)
    (cross : ∀ x y, C x y = (p x && q y)) :
    p = (fun x => C x b) ∧ q = C a := by
  rw [cross, Bool.and_eq_true] at pos
  constructor
  · funext x; simp [cross, pos.2]
  · funext y; simp [cross, pos.1]

-- F8 restricted to the two probe families. An actual positive pair
-- supplies both contact bits. No private state is queried by the formula.
def leftRow (A : L → L → Bool) (p : L → Bool) (q : R → Bool)
    (x : L) (y : R) : L → Bool := fun t => xor (A x t) (p t && q y)

theorem decode (A : L → L → Bool) (p : L → Bool) (q : R → Bool)
    (x : L) (y : R) (pos : (p x && q y) = true) :
    ∀ t, xor (leftRow A p q x y t) (p t) = A x t := by
  rw [Bool.and_eq_true] at pos
  intro t
  unfold leftRow
  rw [pos.2]
  cases A x t <;> cases p t <;> rfl

theorem both (A : L → L → Bool) (D : R → R → Bool) (p : L → Bool) (q : R → Bool)
    (x x' : L) (y y' : R) (h : (p x && q y) = true) (k : (p x' && q y') = true)
    (l : leftRow A p q x y = leftRow A p q x' y')
    (r : leftRow D q p y x = leftRow D q p y' x') :
    (A x = A x' ∧ p x = p x') ∧ (D y = D y' ∧ q y = q y') := by
  have hx := h; rw [Bool.and_eq_true] at hx
  have hy := k; rw [Bool.and_eq_true] at hy
  refine ⟨⟨?_, hx.1.trans hy.1.symm⟩, ⟨?_, hx.2.trans hy.2.symm⟩⟩
  · funext t
    rw [← decode A p q x y h t, l, decode A p q x' y' k t]
  · funext t
    rw [← decode D q p y x (by rw [hx.2,hx.1]; rfl) t, r,
        decode D q p y' x' (by rw [hy.2,hy.1]; rfl) t]

-- Marks are a mathematical way of naming the effect of a test at the cut.
structure Side (X : Type) where
  B : X → X → Bool
  p : X → Bool
  o : X
  symm : ∀ x y, B x y = B y x
  alt : ∀ x, B x x = false
  empty : ∀ x, B o x = false
  absent : p o = false

namespace Side
def K (s : Side X) (x y : X) : Bool := xor (s.B x y) (s.p x && s.p y)
def marked (s : Side X) (x y : X) := s.B x = s.B y ∧ s.p x = s.p y
def visible (s : Side X) := ∀ x y, s.B x = s.B y → s.p x = s.p y
def cert (s : Side X) (h : X) := s.K h = s.p

theorem diag (s : Side X) (x : X) : s.K x x = s.p x := by
  simp [K, s.alt]
theorem sym (s : Side X) (x y : X) : s.K x y = s.K y x := by
  unfold K; rw [s.symm x y, Bool.and_comm]
theorem exactK (s : Side X) (x y : X) : s.K x = s.K y ↔ s.marked x y := by
  constructor
  · intro h
    have e : s.p x = s.p y := by
      rw [← s.diag x, h, s.sym y x, h, s.diag y]
    refine ⟨?_,e⟩
    funext z
    have d := congrFun h z
    unfold K at d
    rw [e] at d
    cases v : s.B x z <;> cases w : s.B y z <;> cases u : (s.p y && s.p z) <;>
      simp [v,w,u] at d ⊢
  · rintro ⟨h,e⟩
    funext z; simp [K,h,e]

def join (s : Side L) (t : Side R) : Side (L × R) where
  B a b := xor (xor (s.B a.1 b.1) (t.B a.2 b.2))
               (xor (s.p a.1 && t.p b.2) (s.p b.1 && t.p a.2))
  p a := xor (s.p a.1) (t.p a.2)
  o := (s.o,t.o)
  symm a b := by
    rw [s.symm a.1 b.1,t.symm a.2 b.2,Bool.xor_comm (s.p a.1 && t.p b.2)]
  alt a := by simp [s.alt,t.alt]
  empty a := by simp [s.empty,t.empty,s.absent,t.absent]
  absent := by simp [s.absent,t.absent]

private theorem balance : ∀ a b c d u v : Bool,
    xor (xor (xor u v) (xor (a && d) (c && b))) (xor a b && xor c d) =
    xor (xor u (a && c)) (xor v (b && d)) := by decide

theorem split (s : Side L) (t : Side R) (a b : L × R) :
    (s.join t).K a b = xor (s.K a.1 b.1) (t.K a.2 b.2) :=
  balance _ _ _ _ _ _

theorem product (s : Side L) (t : Side R) (a b : L × R) :
    (s.join t).marked a b ↔ s.marked a.1 b.1 ∧ t.marked a.2 b.2 := by
  rw [← exactK,← exactK,← exactK]
  constructor
  · intro h
    constructor
    · funext x
      have e := congrFun h (x,t.o)
      rw [split, split, t.sym a.2, t.sym b.2] at e
      simpa [K,t.empty,t.absent] using e
    · funext x
      have e := congrFun h (s.o,x)
      rw [split, split, s.sym a.1, s.sym b.1] at e
      simpa [K,s.empty,s.absent] using e
  · rintro ⟨l,r⟩
    funext z
    rw [split,split,l,r]

theorem combine (s : Side L) (t : Side R) (x : L) (y : R)
    (hx : s.cert x) (hy : t.cert y) : (s.join t).cert (x,y) := by
  unfold cert at *
  funext z; rw [split]; change xor (s.K x z.1) (t.K y z.2) = _
  rw [hx,hy]; rfl

theorem price (s : Side X) (h : X) (w : s.cert h) :
    s.visible ↔ s.p h = false := by
  have a (x : X) : xor (s.B h x) (s.p h && s.p x) = s.p x := congrFun w x
  constructor
  · intro v
    cases e : s.p h with
    | false => rfl
    | true =>
      have hh : s.B h = s.B s.o := by
        funext x
        have f := a x
        rw [s.empty]; rw [e] at f
        cases b : s.B h x <;> cases d : s.p x <;> simp [b,d] at f ⊢
      exact (e.symm.trans ((v h s.o hh).trans s.absent))
  · intro e x y r
    have b (z : X) : s.B z h = s.p z := by
      rw [s.symm]; simpa [e] using a z
    rw [← b x,← b y,r]

theorem parity (s : Side L) (t : Side R) (x : L) (y : R)
    (hx : s.cert x) (hy : t.cert y) :
    (s.join t).visible ↔ (s.visible ↔ t.visible) := by
  rw [price _ _ (combine s t x y hx hy), price s x hx, price t y hy]
  change xor (s.p x) (t.p y) = false ↔ _
  cases s.p x <;> cases t.p y <;> decide

end Side
end Seam

#print axioms Seam.rectify
#print axioms Seam.unique
#print axioms Seam.decode
#print axioms Seam.both
#print axioms Seam.Side.exactK
#print axioms Seam.Side.split
#print axioms Seam.Side.product
#print axioms Seam.Side.combine
#print axioms Seam.Side.price
#print axioms Seam.Side.parity

namespace Seam.Side
variable {L R X : Type}

-- There is no cancellation of a missing certificate when two sides join.
theorem restrict (s : Side L) (t : Side R) (a : L × R)
    (h : (s.join t).cert a) : s.cert a.1 ∧ t.cert a.2 := by
  constructor
  · funext x
    have e := congrFun h (x,t.o)
    rw [split, t.sym a.2] at e
    change xor (s.K a.1 x) (t.K t.o a.2) = xor (s.p x) (t.p t.o) at e
    simpa [K,t.empty,t.absent] using e
  · funext x
    have e := congrFun h (s.o,x)
    rw [split, s.sym a.1] at e
    change xor (s.K s.o a.1) (t.K a.2 x) = xor (s.p s.o) (t.p x) at e
    simpa [K,s.empty,s.absent] using e

-- In a linear Side a disagreement can be added into one word. Here its
-- two-row version avoids even assuming a choice of representative for the sum.
theorem obstruction (s : Side X) (x y : X)
    (h : s.B x = s.B y) (d : s.p x ≠ s.p y) :
    ∀ z, xor (s.K x z) (s.K y z) = s.p z := by
  intro z
  unfold K; rw [h]
  cases a : s.p x <;> cases b : s.p y <;> cases s.p z <;> cases s.B y z <;>
    simp_all

-- Same result with the same mark recovers both individual marked classes.
theorem closed (s : Side L) (t : Side R) (a b : L × R)
    (same : (s.join t).B a = (s.join t).B b)
    (bothOff : (s.join t).p a = false) (alsoOff : (s.join t).p b = false) :
    s.marked a.1 b.1 ∧ t.marked a.2 b.2 :=
  (product s t a b).mp ⟨same,bothOff.trans alsoOff.symm⟩

end Seam.Side
#print axioms Seam.Side.restrict
#print axioms Seam.Side.obstruction
#print axioms Seam.Side.closed
