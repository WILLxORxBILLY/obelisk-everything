import OrbitTransport

/-! Two alternative one-site faces may need thirty-seconds for a
one-site comparison. The extra division can be necessary even though
comparison on the two-site cover only needs sixteenths. -/
namespace Resolve
open Cross Junction
set_option maxHeartbeats 1600000

def Law32 (R H : Obj) (p : Arrow) := ∀ i j k,
  (p j k - p i k + p i j - 4*(H i j k - R i j k))%32=0
def increment (D : Obj) (a i : K4) := D a i (turn i)
def third (a : K4) := turn (halfTurn a)
def size (D : Obj) (a : K4) :=
  increment D a a + increment D a (turn a) + increment D a (halfTurn a) +
    increment D a (third a)
def primitive32 (D : Obj) : Arrow := fun a b =>
  let u := size D a
  if b = a then 4*increment D a a else
  if b = turn a then u else if b = halfTurn a then 2*u-4*increment D a (turn a)
  else 3*u-4*increment D a (turn a)-4*increment D a (halfTurn a)

theorem cycleCases : ∀ a b : K4, b = a ∨ b = turn a ∨ b = halfTurn a ∨ b = third a := by decide

theorem step32 (D : Obj) (a b : K4) :
    primitive32 D a (turn b) - primitive32 D a b = size D a - 4*D a b (turn b) := by
  have n : ∀ i, turn i ≠ i ∧ halfTurn i ≠ i ∧ halfTurn i ≠ turn i ∧
      third i ≠ i ∧ third i ≠ turn i ∧ third i ≠ halfTurn i ∧
      turn (turn i) = halfTurn i ∧ turn (third i) = i := by decide
  obtain ⟨h,j,k,l,m,p,q,u⟩ := n a
  have f : turn (halfTurn a) = third a := rfl
  rcases cycleCases a b with v|v|v|v <;> subst b <;>
    simp only [primitive32,increment,size,q,u,f,h,j,k,l,m,p,ite_true,ite_false] <;> omega

theorem shift32 {D : Obj} (v : rotF D = D) :
    ∀ a b, primitive32 D (turn a) (turn b) = primitive32 D a b := by
  have c (i j k) : D (turn i) (turn j) (turn k) = D i j k :=
    congrFun (congrFun (congrFun v i) j) k
  have g : ∀ i j, turn i = turn j ↔ i = j := by decide
  have h : ∀ i, halfTurn (turn i) = turn (halfTurn i) := by decide
  have u : ∀ i, third (turn i) = turn (third i) := by decide
  intro a b
  simp only [primitive32,size,increment,u,h,c,g]

theorem sizeEq {D : Obj} (v : rotF D = D) (a b : K4) : size D a = size D b := by
  have s (i) : size D (turn i) = size D i := by
    have c (x y z) : D (turn x) (turn y) (turn z) = D x y z :=
      congrFun (congrFun (congrFun v x) y) z
    have h : ∀ j, halfTurn (turn j) = turn (halfTurn j) := by decide
    have u : ∀ j, third (turn j) = turn (third j) := by decide
    simp only [size,increment,u,h,c]
  have t : ∀ i, turn (turn i) = halfTurn i := by decide
  rcases cycleCases a b with e|e|e|e <;> subst b <;> simp only [third,← t,s]

theorem integrate {D : Obj} (v : rotF D = D)
    (z : ∀ a b c d, df D a b c d % 8 = 0) (a b c : K4) :
    (primitive32 D b c - primitive32 D a c + primitive32 D a b - 4*D a b c)%32=0 := by
  let P := fun i => (primitive32 D b i - primitive32 D a i + primitive32 D a b - 4*D a b i)%32=0
  have start : P b := by
    have h := z a b b (turn b)
    unfold df at h
    have k : primitive32 D b b = 4 * D b b (turn b) := by simp [primitive32,increment]
    unfold P
    omega
  have go (i) (x : P i) : P (turn i) := by
    have h := z a b i (turn i)
    unfold df at h
    have f := step32 D a i
    have g := step32 D b i
    have e := sizeEq v a b
    unfold P at x ⊢
    omega
  have t : turn (turn b) = halfTurn b := (by decide : ∀ j, turn (turn j) = halfTurn j) b
  have y : P (halfTurn b) := t ▸ go _ (go _ start)
  rcases cycleCases b c with h|h|h|h <;> subst c
  · exact start
  · exact go _ start
  · exact y
  · exact go _ y

variable {t : Fin 2} (B : Box t) (s : Bool)

theorem oneCompare {F H : Obj} (f : valid B s F) (g : valid B s H)
    (u : rotF F = F) (v : rotF H = H) :
    ∃ q, Law32 F H q ∧ ∀ a b, q (turn a) (turn b) = q a b := by
  have i : rotF (diff F H) = diff F H := by
    have h : rotF (diff F H) = diff (rotF F) (rotF H) := rfl
    rw [h,u,v]
  have z (a b c d) : df (diff F H) a b c d % 8 = 0 := by
    have m := f a b c d
    have n := g a b c d
    unfold df diff
    omega
  exact ⟨_,integrate i z,shift32 i⟩

def carry : Obj := fun i j k => (((j-i).val + (k-j).val : Nat)/4 : Nat)
def plusCarry (F : Obj) : Obj := fun i j k => F i j k + carry i j k

theorem precision {F : Obj} (h : valid B s F) (v : rotF F = F) :
    valid B s (plusCarry F) ∧ rotF (plusCarry F) = plusCarry F ∧
    ¬ ∃ q, ArrowLaw F (plusCarry F) q ∧ ∀ a b, (q (turn a) (turn b) - q a b)%16=0 := by
  refine ⟨?_,?_,?_⟩
  · intro a b c d
    have k := h a b c d
    have l := (by decide : ∀ i j k l, df carry i j k l = 0) a b c d
    unfold df at l
    unfold plusCarry
    omega
  · have q : rotF (plusCarry F) = plusCarry (rotF F) := by
      funext i j k
      have e : ∀ a b c, carry (turn a) (turn b) (turn c) = carry a b c := by decide
      simp only [rotF,pull,plusCarry,e]
    rw [q,v]
  · rintro ⟨q,a,b⟩
    have i := a 0 0 1
    have j := a 0 1 2
    have k := a 0 2 3
    have l := a 0 3 0
    have x : (q 1 2-q 0 1)%16=0 := b 0 1
    have y : (q 2 3-q 1 2)%16=0 := b 1 2
    have z : (q 3 0-q 2 3)%16=0 := b 2 3
    simp only [plusCarry,show carry 0 0 1 = 0 by decide,show carry 0 1 2 = 0 by decide,
      show carry 0 2 3 = 0 by decide,show carry 0 3 0 = 1 by decide] at i j k l
    omega
end Resolve
#print axioms Resolve.cycleCases
#print axioms Resolve.step32
#print axioms Resolve.shift32
#print axioms Resolve.sizeEq
#print axioms Resolve.integrate
#print axioms Resolve.oneCompare
#print axioms Resolve.precision
