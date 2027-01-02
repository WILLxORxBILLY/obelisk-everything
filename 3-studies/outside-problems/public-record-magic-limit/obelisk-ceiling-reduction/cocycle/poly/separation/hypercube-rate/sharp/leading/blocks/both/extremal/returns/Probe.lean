import Obelisk
import Moments
import Packed

noncomputable section
namespace Cube.Holonomy
open Finset
variable {D : Type} [DecidableEq D] {G : Type} [AddCommGroup G]

abbrev Field (D G : Type) := X D → D → G
def flux (s : Field D G) (x : X D) (i j : D) :=
  s x i + s (flip x i) j - s x j - s (flip x j) i

def oriented (s : Field D G) := ∀ x i, s (flip x i) i = -s x i

theorem integrate (s : Field D G) (rev : oriented s)
    (flat : ∀ x i j, flux s x i j = 0) (u : Finset D) :
    ∃ p : X D → G, ∀ x i, i ∈ u → s x i = p x - p (flip x i) := by
  induction u using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert i u hi ih =>
    obtain ⟨p,hp⟩ := ih
    let r := fun x => s x i - p x + p (flip x i)
    let q := fun x => if x i then r x else 0
    have qi (x) : q x - q (flip x i) = r x := by
      have a : r (flip x i) = -r x := by
        unfold r
        rw [rev,twice]
        abel
      have e : flip x i i = !(x i) := by simp [flip]
      unfold q
      rw [a,e]
      cases x i <;> simp
    refine ⟨fun x => p x + q x, ?_⟩
    intro x j hj
    rcases mem_insert.mp hj with e|m
    · subst j
      have w := qi x
      unfold r at w
      rw [add_sub_add_comm,w]
      abel
    have ne : j ≠ i := fun eq => hi (eq ▸ m)
    have a : r (flip x j) = r x := by
      have b := flat x i j
      unfold flux at b
      rw [hp _ j m,hp _ j m] at b
      unfold r
      rw [swap x j i]
      rw [show s (flip x j) i = _ from (sub_eq_zero.mp b).symm]
      abel
    have e : q (flip x j) = q x := by
      unfold q
      rw [a,show flip x j i = x i by simp [flip,ne]]
    change s x j = p x + q x - (p (flip x j) + q (flip x j))
    rw [e,hp _ _ m]
    abel

def finish (x : X D) : List D → X D
  | [] => x
  | i :: w => finish (flip x i) w

def weight (s : Field D G) (x : X D) : List D → G
  | [] => 0
  | i :: w => s x i + weight s (flip x i) w

theorem transport (s t : Field D G) (p : X D → G)
    (h : ∀ x i, s x i - t x i = p x - p (flip x i)) (x : X D) (w : List D) :
    weight s x w - weight t x w = p x - p (finish x w) := by
  induction w generalizing x with
  | nil => simp [weight,finish]
  | cons i w ih =>
    rw [weight,weight,add_sub_add_comm,h,ih,finish]
    abel

abbrev Loop (D : Type) [DecidableEq D] := {z : X D × List D // finish z.1 z.2 = z.1}
abbrev Input (D G : Type) [DecidableEq D] [AddCommGroup G] := {s : Field D G // oriented s}
def returns (s : Input D G) (z : Loop D) := weight s.val z.val.1 z.val.2
def record (s : Input D G) := flux s.val

theorem suffice [Fintype D] (s t : Input D G) (e : record s = record t) :
    returns s = returns t := by
  let f : Field D G := fun x i => s.val x i - t.val x i
  have rev : oriented f := by
    intro x i
    unfold f
    rw [s.property,t.property]
    abel
  have flat (x i j) : flux f x i j = 0 := by
    have eq : flux s.val x i j = flux t.val x i j :=
      congrFun (congrFun (congrFun e x) i) j
    rw [show flux f x i j = flux s.val x i j - flux t.val x i j by unfold flux f; abel,eq,sub_self]
  obtain ⟨p,hp⟩ := integrate f rev flat univ
  funext z
  exact sub_eq_zero.mp ((transport s.val t.val p (fun x i => hp x i (mem_univ i))
    z.val.1 z.val.2).trans (by rw [z.property,sub_self]))

theorem necessary (s t : Input D G) (h : returns s = returns t) : record s = record t := by
  funext x i j
  let z : Loop D := ⟨(x,[i,j,i,j]),by
    change flip (flip (flip (flip x i) j) i) j = x
    rw [swap x i j,twice,twice]⟩
  have a (u : Input D G) : returns u z = record u x i j := by
    change weight u.val x [i,j,i,j] = flux u.val x i j
    simp only [weight,flux]
    rw [swap x i j,u.property,twice,u.property]
    abel
  rw [← a,h,a]

theorem minimum [Fintype D] {Y : Type} (read : Input D G → Y) :
    (∃ dec : {y // ∃ x, read x = y} → (Loop D → G),
       ∀ x, dec ⟨read x,x,rfl⟩ = returns x) ↔
      ∀ s t, read s = read t → record s = record t := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun f s t h => necessary s t (f s t h),fun f s t h => suffice s t (f s t h)⟩

def exampleInput : Input (Fin 3) (ZMod 2) := ⟨fun _ _ => 0, by intro x i; simp⟩
theorem sample : returns exampleInput = fun _ => 0 := by
  have h (x : X (Fin 3)) (w : List (Fin 3)) : weight exampleInput.val x w = 0 := by
    induction w generalizing x with
    | nil => rfl
    | cons i w ih => rw [weight,ih]; simp [exampleInput]
  exact funext fun z => h z.val.1 z.val.2


-- r = 3. n counts negative faces. o says whether the minority pair is opposite.
def tau4 (n : ℤ) := 312 + 24*(6-2*n)
def tau6 (n : ℤ) (o : Bool) :=
  9888 + 1440*(6-2*n) + 96*(if n = 0 ∨ n = 6 then 12 else if o then -4 else 0)

theorem collision : tau4 2 = 360 ∧ tau6 2 true = 12384 ∧ tau6 2 false = 12768 := by
  decide

theorem decode (n : ℤ) (o : Bool) : tau6 ((456 - tau4 n) / 48) o = tau6 n o := by
  have h : (456 - tau4 n) / 48 = n := by unfold tau4; omega
  rw [h]

theorem lowerBit {Y : Type} (q : ℤ → Bool → Y) (f : ℤ → Y → ℤ)
    (correct : ∀ n o, f (tau4 n) (q n o) = tau6 n o) : q 2 true ≠ q 2 false := by
  intro e
  have h := correct 2 true
  rw [e,correct] at h
  exact (by decide : tau6 2 false ≠ tau6 2 true) h

-- For the product subspace lower bound the average of the diagonal
-- entries over a chosen orthonormal list suffices.
theorem tangent (x y : ℝ) (hy : 0 ≤ y) (k : ℕ) :
    y^(k+1) + (k+1:ℝ)*y^k*(|x|-y) ≤ |x|^(k+1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    push_cast
    have z := mul_le_mul_of_nonneg_right ih (abs_nonneg x)
    have u : 0 ≤ (k+1:ℝ)*y^k*(|x|-y)^2 := by positivity
    simp only [pow_succ] at z ⊢
    nlinarith only [u,z]

theorem manyStates {I : Type} [Fintype I] (x : I → ℝ) (y : ℝ)
    (hy : 0 ≤ y) (avg : (Fintype.card I : ℝ)*y ≤ ∑ i, x i) (k : ℕ) :
    (Fintype.card I : ℝ)*y^(k+1) ≤ ∑ i, |x i|^(k+1) := by
  have h := sum_le_sum (s := univ) (fun i _ => tangent (x i) y hy k)
  simp only [sum_add_distrib,← mul_sum,sum_sub_distrib,sum_const,card_univ,nsmul_eq_mul] at h
  exact le_trans (le_add_of_nonneg_right (mul_nonneg (by positivity)
    (sub_nonneg.mpr (avg.trans (sum_le_sum fun i _ => le_abs_self (x i)))))) h


open Cube.Packed

def eightNet (e : List Cube.Packed.Edge) : ℤ := (split e).1 - ((split e).2 : ℤ)
def relative : List (List Cube.Packed.Edge) :=
  [[(0, 8), (9, 8), (9, 11), (15, 11), (15, 7), (6, 7), (6, 4), (0, 4)],
   [(0, 8), (9, 8), (9, 11), (15, 11), (15, 7), (6, 7), (6, 2), (0, 2)],
   [(0, 8), (9, 8), (9, 11), (15, 11), (15, 7), (5, 7), (5, 4), (0, 4)],
   [(0, 8), (9, 8), (9, 11), (15, 11), (15, 7), (5, 7), (5, 1), (0, 1)],
   [(0, 8), (9, 8), (9, 11), (15, 11), (15, 7), (3, 7), (3, 2), (0, 2)],
   [(0, 8), (9, 8), (9, 11), (15, 11), (15, 7), (3, 7), (3, 1), (0, 1)]]
def touching : List Cube.Packed.Edge :=
  [(0, 8), (9, 8), (9, 1), (0, 1), (15, 7), (15, 13), (5, 13), (5, 7)]

set_option maxHeartbeats 2000000 in
theorem cycleNet : relative.map eightNet = [4480,4480,4480,1024,1024,0] := by
  decide +kernel

theorem touchingNet : eightNet touching = 5376 := by decide +kernel

theorem eighthDefect :
    4 * (6 * (relative.map eightNet).sum + 6 * (eightNet touching - 40320))
      = -466944 := by
  rw [cycleNet,touchingNet]
  decide


-- A face consists of four mutually commuting involutions with product one.
-- The three complementary pairs therefore have the same products.
theorem complement {R : Type} [Monoid R] (a b c d : R)
    (ab : a*b=b*a) (aa : a*a=1) (bb : b*b=1)
    (h : a*b*(c*d)=1) : a*b=c*d := by
  have w : a*b*(a*b) = 1 := by
    calc
      _ = a*(b*a)*b := by simp only [mul_assoc]
      _ = a*(a*b)*b := by rw [ab]
      _ = (a*a)*(b*b) := by simp only [mul_assoc]
      _ = 1 := by rw [aa,bb,one_mul]
  calc
    _ = a*b*(a*b*(c*d)) := by rw [h,mul_one]
    _ = c*d := by rw [← mul_assoc,w,one_mul]

theorem faceLoss (s t u v x : ℝ)
    (hs : s*s=1) (ht : t*t=1) (hu : u*u=1) (hv : v*v=1)
    (hx : |x| ≤ 1) :
    |2*(s*t+u*v)*x| ≤ 2*(1+s*t*u*v) := by
  have a : |s*t| = 1 := by
    have q : (s*t)^2 = 1 := by rw [mul_pow,sq,sq,hs,ht,one_mul]
    nlinarith [sq_abs (s*t),abs_nonneg (s*t)]
  have b : |u*v| = 1 := by
    have q : (u*v)^2 = 1 := by rw [mul_pow,sq,sq,hu,hv,one_mul]
    nlinarith [sq_abs (u*v),abs_nonneg (u*v)]
  have c : 0 ≤ 1+s*t*u*v := by
    have m : |s*t*u*v| = 1 := by rw [mul_assoc,abs_mul,a,b,one_mul]
    linarith [neg_le_abs (s*t*u*v)]
  have e : s*t+u*v = s*t*(1+s*t*u*v) := by
    have q : s*t*(s*t)=1 := by rw [← sq,mul_pow,sq,sq,hs,ht,one_mul]
    linear_combination -(u*v)*q
  rw [e,abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2),abs_mul,a,one_mul,abs_of_nonneg c]
  exact mul_le_of_le_one_right (by positivity) hx

theorem strip (M r Q F : ℝ) (hm : 0 < M) (hr : 0 < r)
    (h : |Q - M*r - F| ≤ 12*(M*r*(r-1)/4)) :
    |Q/(M^2*r) - F/(M^2*r)| ≤ (3*r-2)/M := by
  have a : |Q-F| ≤ 12*(M*r*(r-1)/4) + M*r := by
    calc
      _ = |(Q-M*r-F)+M*r| := by ring_nf
      _ ≤ _ := (abs_add_le _ _).trans (add_le_add h (abs_of_pos (mul_pos hm hr)).le)
  rw [← sub_div,abs_div,abs_of_pos (by positivity : 0 < M^2*r)]
  field_simp
  nlinarith only [a]

end Cube.Holonomy
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Cube.Returns.minorant
#print axioms Cube.Returns.signedNuclear
#print axioms Cube.Returns.tile
#print axioms Cube.Returns.unitList
#print axioms Cube.Returns.crossingCharge
#print axioms Cube.Returns.smooth
#print axioms Cube.Returns.angleLoss
#print axioms Cube.Returns.localRms
#print axioms Cube.Returns.rigidity
#print axioms Cube.Returns.gap
#print axioms Cube.Packed.faceCounts
#print axioms Cube.Packed.bentCounts
#print axioms Cube.Packed.skewCounts
#print axioms Cube.Packed.tenCounts
#print axioms Cube.Packed.negative
#print axioms Cube.Holonomy.integrate
#print axioms Cube.Holonomy.transport
#print axioms Cube.Holonomy.suffice
#print axioms Cube.Holonomy.necessary
#print axioms Cube.Holonomy.minimum
#print axioms Cube.Holonomy.sample
#print axioms Cube.Holonomy.collision
#print axioms Cube.Holonomy.decode
#print axioms Cube.Holonomy.lowerBit
#print axioms Cube.Holonomy.tangent
#print axioms Cube.Holonomy.manyStates
#print axioms Cube.Holonomy.cycleNet
#print axioms Cube.Holonomy.touchingNet
#print axioms Cube.Holonomy.eighthDefect
#print axioms Cube.Holonomy.complement
#print axioms Cube.Holonomy.faceLoss
#print axioms Cube.Holonomy.strip
