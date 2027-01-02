import Std

namespace Expend
abbrev Tail := Nat → Nat
def Le (x y : Tail) := ∀ i, x i ≤ y i
def plus (x y : Tail) : Tail := fun i => x i + y i
abbrev Family := Tail → Prop
def Under (A B : Family) := ∀ y, B y → ∃ x, A x ∧ Le x y

theorem transit {A B C : Family} (p : Under A B) (q : Under B C) : Under A C := by
  intro z hz
  obtain ⟨y,hy,ey⟩ := q z hz
  obtain ⟨x,hx,ex⟩ := p y hy
  exact ⟨x,hx,fun j => Nat.le_trans (ex j) (ey j)⟩

-- Alternatives in a cell, one choice of actor at a time.
theorem actors {I : Type} (A B : I → Family) (p : ∀ i, Under (A i) (B i)) :
    Under (fun x => ∃ i, A i x) (fun y => ∃ i, B i y) := by
  rintro y ⟨i,h⟩
  obtain ⟨x,hx,e⟩ := p i y h
  exact ⟨x,⟨i,hx⟩,e⟩

def join (A B : Family) : Family :=
  fun z => ∃ x y, A x ∧ B y ∧ z = plus x y

-- Separate controllers are allowed after distinct observations.
theorem independent {A B C D : Family} (p : Under A B) (q : Under C D) :
    Under (join A C) (join B D) := by
  rintro z ⟨x,y,hx,hy,rfl⟩
  obtain ⟨u,hu,eu⟩ := p x hx
  obtain ⟨v,hv,ev⟩ := q y hy
  exact ⟨plus u v, ⟨u,v,hu,hv,rfl⟩, fun j => Nat.add_le_add (eu j) (ev j)⟩

-- A finite projection can close the infinite problem when its witnesses have stopped.
theorem unbounded {A B : Family} (k : Nat)
    (bounded : ∀ y, B y → ∃ x, A x ∧ (∀ i, i ≤ k → x i ≤ y i))
    (stopped : ∀ x, A x → x k = 0)
    (mono : ∀ x, A x → ∀ i j, i ≤ j → x j ≤ x i) :
    Under A B := by
  intro y hy
  obtain ⟨x,hx,e⟩ := bounded y hy
  refine ⟨x,hx,?_⟩
  intro i
  cases Nat.le_total i k with
  | inl h => exact e i h
  | inr h =>
    have l := mono x hx k i h
    rw [stopped x hx] at l
    exact Nat.le_trans l (Nat.zero_le _)

theorem truncate (n : Nat) : n = min n 7 + (n-7) := by omega

theorem joint (reads peak turns worst : Nat)
    (hits misses : Nat) (split : reads = hits+misses)
    (h : 4*4320 ≤ hits) (m : 270*15*16 ≤ 2*misses)
    (r : 15+4 ≤ peak) (w : 6 ≤ worst) (t : 12736 ≤ turns) :
    49680 ≤ reads ∧ 19 ≤ peak ∧ 12736 ≤ turns ∧ 6 ≤ worst := by omega

theorem means (r t : Nat) (hr : 49680 ≤ r) (ht : 12736 ≤ t)
    (readPrice turnPrice : Nat) :
    readPrice*49680 + turnPrice*12736 ≤ readPrice*r + turnPrice*t :=
  Nat.add_le_add (Nat.mul_le_mul_left _ hr) (Nat.mul_le_mul_left _ ht)

-- Tail dominance plus equality of totals restricts the profile to A or B.
theorem atMinimum (a b c d : Nat)
    (x : (640 ≤ a ∧ 224 ≤ b) ∨ (576 ≤ a ∧ 288 ≤ b) ∨
      (576 ≤ a ∧ 256 ≤ b ∧ 128 ≤ c) ∨ (576 ≤ a ∧ 256 ≤ b ∧ 64 ≤ c ∧ 32 ≤ d))
    (tight : a+b+c+d ≤ 864) :
    ((a=640 ∧ b=224) ∨ (a=576 ∧ b=288)) ∧ c=0 ∧ d=0 := by omega

theorem prices (a b c d : Nat) :
    let base := 576*a+224*b
    640*a+224*b = base+32*(2*a) ∧
    576*a+288*b = base+32*(2*b) ∧
    576*a+256*b+128*c = base+32*(b+4*c) ∧
    576*a+256*b+64*c+32*d = base+32*(b+2*c+d) := by dsimp;omega

-- An arbitrary weak ranking of the four policies can be realized with positive increments.
theorem arbitrary (w x y z : Nat) (hw : w ≤ 3) (hx : x ≤ 3) (hy : y ≤ 3)
    (hz : z ≤ 3) :
    ∃ a b c d : Nat, 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧
      2*a = 80+8*w ∧ 2*b = 80+8*x ∧ b+4*c = 80+8*y ∧ b+2*c+d = 80+8*z := by
  refine ⟨40+4*w,40+4*x,10+2*y-x,20+8*z-2*x-4*y,?_⟩
  omega

end Expend
#print axioms Expend.transit
#print axioms Expend.actors
#print axioms Expend.independent
#print axioms Expend.unbounded
#print axioms Expend.truncate
#print axioms Expend.joint
#print axioms Expend.means
#print axioms Expend.atMinimum
#print axioms Expend.prices
#print axioms Expend.arbitrary
