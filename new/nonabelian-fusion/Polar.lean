import Fibers
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Tactic.LinearCombination

/- The indefinite form in the noncompact conjugate comb representation.
   Bit true is τ. The paired channel order is τ, 1. -/
set_option autoImplicit false
noncomputable section
namespace Polar
open Fibers Grading
open scoped ComplexConjugate
variable {d : ℕ}

def sign (a : Ch d) : ℂ := (-1 : ℂ) ^ vacua a.val

def H (x y : Fiber d) : ℂ := ∑ a, sign a * conj (x a) * y a

theorem hermitian (x y : Fiber d) : conj (H x y) = H y x := by
  simp only [H,map_sum,map_mul,sign,map_pow,map_neg,map_one,starRingEnd_self_apply]
  apply Finset.sum_congr rfl
  intros
  ring

theorem linear (x y z : Fiber d) (r : ℂ) : H x (y + r • z) = H x y + r * H x z := by
  simp only [H,Finset.mul_sum,← Finset.sum_add_distrib,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
  apply Finset.sum_congr rfl
  intros
  ring

theorem eval (x : Fiber d) (a : Ch d) : H (ket a) x = sign a * x a := by
  rw [H,Finset.sum_eq_single_of_mem a (Finset.mem_univ _)]
  · simp [ket]
  intro b _ ne
  simp [ket,ne]

theorem nondegenerate (x : Fiber d) (h : ∀ y, H y x = 0) : x = 0 := by
  funext a
  have e := h (ket a)
  rw [eval] at e
  exact (mul_eq_zero.mp e).resolve_left (pow_ne_zero _ (by simp))

theorem definite {j : ℕ} (x : E d j) :
    H x.val x.val = (-1 : ℂ)^j * ((∑ a, ‖x.val a‖^2 : ℝ) : ℂ) := by
  rw [H,Complex.ofReal_sum,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro a _
  by_cases e : vacua a.val = j
  · rw [sign,e,mul_assoc,← Complex.normSq_eq_conj_mul_self,Complex.normSq_eq_norm_sq]
  simp [x.property a e]

def toss (i : Fin d) (a : Ch d) := a.val.set i.val (!label a i)

theorem len (a : Ch d) : a.val.length = d := ((Fibers.mem _).mp a.property).1

theorem read (i k : Fin d) (a b : Ch d) (e : b.val = toss i a) :
    label b k = if i = k then !label a i else label a k := by
  unfold label
  simp only [e,toss,List.getElem_set,Fin.ext_iff]
  rfl

def mate (i : Fin d) (a : Ch d) : Ch d :=
  if h : toss i a ∈ channels d then ⟨_,h⟩ else a

theorem flip (i : Fin d) (a : Ch d) (ne : mate i a ≠ a) :
    (mate i a).val = toss i a := by
  unfold mate at *
  split <;> simp_all

theorem back (i : Fin d) : Function.Involutive (mate i) := by
  intro a
  by_cases e : mate i a = a
  · rw [e,e]
  have m := flip i a e
  have t : toss i (mate i a) = a.val := by
    have aux : toss i (mate i a) = a.val := by
      apply List.ext_getElem (by simp [toss,m])
      intro j _ hj
      let k : Fin d := ⟨j,by rwa [← len a]⟩
      simp only [toss,List.getElem_set]
      change (if i.val = k.val then !label (mate i a) i else label (mate i a) k) = label a k
      simp only [read i _ _ _ m,← Fin.ext_iff]
      by_cases p : i = k <;> simp [p]
    exact aux
  unfold mate at t ⊢
  simp [t,a.property]

theorem count (x y : List Bool) : vacua (x ++ y) = vacua x + vacua y := by
  induction x with
  | nil => simp [vacua]
  | cons b x ih => simp [vacua,ih,add_assoc]

theorem opposite (i : Fin d) (a : Ch d) (ne : mate i a ≠ a) :
    sign (mate i a) = -sign a := by
  have h : i.val < a.val.length := by rw [len]; exact i.isLt
  have cat : a.val = a.val.take i.val ++ label a i :: a.val.drop (i.val+1) := by
    unfold label
    rw [List.getElem_cons_drop,List.take_append_drop]
  rw [sign,sign,flip i a ne,toss,List.set_eq_take_cons_drop _ h]
  conv => rhs; rw [cat]
  rw [count,count]
  cases p : label a i <;> simp [vacua,pow_add]

def phi : ℝ := (1 + √5) / 2
def A : ℂ := phi
def B : ℂ := Complex.I * ↑(√phi)

theorem unit : A^2 + B^2 = 1 := by
  have h : phi ^ 2 - phi = 1 := by
    unfold phi
    linear_combination Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 5) / 4
  have pos : 0 ≤ phi := by unfold phi; positivity
  rw [A,B,mul_pow,Complex.I_sq,← Complex.ofReal_pow,← Complex.ofReal_pow,Real.sq_sqrt pos,neg_one_mul,← sub_eq_add_neg,
    ← Complex.ofReal_sub,h,Complex.ofReal_one]

theorem realA : conj A = A := Complex.conj_ofReal _
theorem imagB : conj B = -B := by simp [B]

def diag (a : Ch d) (i : Fin d) : ℂ := if label a i then A else -A

theorem reversed (i : Fin d) (a : Ch d) (ne : mate i a ≠ a) :
    diag (mate i a) i = -diag a i := by
  cases q : label a i <;> simp [diag,read i i _ _ (flip i a ne),q]

def F (i : Fin d) : Module.End ℂ (Fiber d) where
  toFun x a := if mate i a = a then x a else diag a i * x a + B * x (mate i a)
  map_add' x y := by
    funext a
    simp only [Pi.add_apply]
    split <;> ring
  map_smul' r x := by
    funext a
    simp only [Pi.smul_apply,smul_eq_mul,RingHom.id_apply]
    split <;> ring

theorem Fval {a : Ch d} {i : Fin d} (ne : mate i a ≠ a) (x : Fiber d) :
    F i x a = diag a i * x a + B * x (mate i a) := ite_eq_right ne

theorem Fmate {a : Ch d} {i : Fin d} (ne : mate i a ≠ a) (x : Fiber d) :
    F i x (mate i a) = -diag a i * x (mate i a) + B * x a := by
  rw [Fval (by rw [back i a]; exact Ne.symm ne),reversed i a ne,back i a]

theorem fixed {a : Ch d} {i : Fin d} (e : mate i a = a) (x : Fiber d) :
    F i x a = x a := ite_eq_left e

theorem quad (a : Ch d) (i : Fin d) : (diag a i)^2 + B^2 = 1 := by
  unfold diag
  split <;> simpa using unit

theorem Fback (i : Fin d) (x : Fiber d) : F i (F i x) = x := by
  funext a
  by_cases e : mate i a = a
  · rw [fixed e,fixed e]
  rw [Fval e,Fval e,Fmate e]
  linear_combination x a * quad a i

def h (a : Ch d) (x y : Fiber d) := sign a * conj (x a) * y a

theorem pair (i : Fin d) (a : Ch d) (x y : Fiber d) :
    h a (F i x) (F i y) + h (mate i a) (F i x) (F i y) = h a x y + h (mate i a) x y := by
  by_cases e : mate i a = a
  · rw [e]
    simp [h,fixed e]
  have r : conj (diag a i) = diag a i := by unfold diag; split <;> simp [realA]
  simp only [h,Fval e,Fmate e,opposite i a e,map_add,map_mul,map_neg,imagB,r]
  linear_combination sign a * (conj (x a) * y a - conj (x (mate i a)) * y (mate i a)) * quad a i

theorem recouple (i : Fin d) (x y : Fiber d) : H (F i x) (F i y) = H x y := by
  have sum (v w : Fiber d) :
      ∑ a, (h a v w + h (mate i a) v w) = H v w + H v w := by
    rw [Finset.sum_add_distrib]
    exact congrArg (H v w + ·) (Equiv.sum_comp ((back i).toPerm _) (fun a => h a v w))
  have eq := Finset.sum_congr (rfl : (Finset.univ : Finset (Ch d)) = _)
      (fun a _ => pair i a x y)
  rw [sum,sum,← two_mul,← two_mul] at eq
  exact mul_left_cancel₀ (by norm_num : (2:ℂ) ≠ 0) eq

def D (r : Ch d → ℂ) : Module.End ℂ (Fiber d) where
  toFun x a := r a * x a
  map_add' x y := by funext a; simp [mul_add]
  map_smul' s x := by funext a; simp [mul_left_comm]

theorem unitNorm {r : ℂ} (n : ‖r‖ = 1) : conj r * r = 1 := by
  rw [← Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_norm_sq,n]
  simp

theorem diagonal (r : Ch d → ℂ) (n : ∀ a, ‖r a‖ = 1) (x y : Fiber d) :
    H (D r x) (D r y) = H x y := by
  apply Finset.sum_congr rfl
  intro a _
  change sign a * conj (r a * x a) * (r a * y a) = _
  rw [map_mul]
  linear_combination sign a * conj (x a) * y a * unitNorm (n a)

theorem inertia (g : Inertia d) (x y : Fiber d) : H (rotate g x) (rotate g y) = H x y := by
  apply diagonal (phase g)
  intro a
  apply Complex.norm_eq_one_of_pow_eq_one (n := 5) _ (by decide)
  unfold phase
  rw [← Finset.prod_pow]
  apply Finset.prod_eq_one
  intro i _
  split
  · exact congrArg Units.val (show (g i).val ^ 5 = 1 from (g i).property)
  · exact one_pow _

def z : ℂ := Complex.exp ((2 * Real.pi / 5 : ℝ) * Complex.I)

theorem fifth : z ^ 5 = 1 := by
  rw [z,← Complex.exp_nat_mul]
  push_cast
  convert Complex.exp_two_pi_mul_I using 2
  ring

theorem distinct : z ≠ 1 := by
  intro bad
  rw [z,← Complex.exp_zero] at bad
  have h := Complex.exp_inj_of_neg_pi_lt_of_le_pi
    (by simp; linarith [Real.pi_pos]) (by simp; linarith [Real.pi_pos])
    (by simp [Real.pi_pos]) (by simp [Real.pi_pos.le]) bad
  have im := congrArg Complex.im h
  simp at im

def omega : ↥(rootsOfUnity 5 ℂ) :=
  ⟨Units.mk0 z (Complex.exp_ne_zero _),show (Units.mk0 z (Complex.exp_ne_zero _))^5 = 1 from
    Units.ext fifth⟩

def R (tau : Bool) : ℂ := if tau then -(z^3) else z

theorem Runit (b : Bool) : ‖R b‖ = 1 := by
  have u := Complex.norm_eq_one_of_pow_eq_one fifth (by decide)
  cases b <;> simp [R,norm_pow,u]

theorem ratio : (R false)^2 = z * (R true)^2 := by
  simp only [R, Bool.false_eq_true,↓reduceIte,neg_sq]
  calc
    z^2 = z^2 * z^5 := by rw [fifth,mul_one]
    _ = _ := by ring

/-- An R crossing diagonal in the i-th channel squared is the actual
named rotation of Fibers up to the framing factor. -/
theorem square (i : Fin d) (x : Fiber d) :
    D (fun a => R (label a i)) (D (fun a => R (label a i)) x) =
      (R true)^2 • rotate (generator omega i) x := by
  funext a
  change R (label a i) * (R (label a i) * x a) =
    (R true)^2 * (phase (generator omega i) a * x a)
  rw [generator_phase,← mul_assoc,← sq]
  cases label a i
  · rw [ratio]
    change z * R true ^ 2 * x a = R true ^ 2 * (z * x a)
    ring
  simp

inductive Slot (d : ℕ)
  | left
  | inner (i : Fin d)
  | right

/-- For the inner generator the neighbor labels start at τ and end at τ.
When both are vacuum the new pair is vacuum despite the old middle τ. -/
def output : Slot d → Ch d → Bool
  | .left, a => a.val.getD 0 true
  | .right, a => a.val.getD (d-1) true
  | .inner i, a => label a i && (i.val == 0 ||
      a.val.getD (i.val-1) true || a.val.getD (i.val+1) true)

def turn : Slot d → Module.End ℂ (Fiber d)
  | .inner i => F i
  | _ => LinearMap.id

theorem turnBack (s : Slot d) (x : Fiber d) : turn s (turn s x) = x := by
  cases s with
  | inner i => exact Fback i x
  | _ => rfl

theorem turnH (s : Slot d) (x y : Fiber d) : H (turn s x) (turn s y) = H x y := by
  cases s with
  | inner i => exact recouple i x y
  | _ => rfl

def r (s : Slot d) (positive : Bool) (a : Ch d) : ℂ :=
  if positive then R (output s a) else conj (R (output s a))

def cross (s : Slot d) (positive : Bool) : Module.End ℂ (Fiber d) :=
  (turn s).comp ((D (r s positive)).comp (turn s))

theorem undo (s : Slot d) (p : Bool) (x : Fiber d) :
    cross s (!p) (cross s p x) = x := by
  simp only [cross,LinearMap.comp_apply,turnBack]
  have h (y : Fiber d) : D (r s (!p)) (D (r s p) y) = y := by
    funext a
    change r s (!p) a * (r s p a * y a) = y a
    rw [← mul_assoc]
    cases p <;> simp [r,unitNorm (Runit _),mul_comm (R _) (conj _)]
  rw [h,turnBack]

def letter (s : Slot d) (p : Bool) : Fiber d ≃ₗ[ℂ] Fiber d where
  toLinearMap := cross s p
  invFun := cross s (!p)
  left_inv := undo s p
  right_inv := by
    intro x
    change cross s p (cross s (!p) x) = x
    simpa only [Bool.not_not] using undo s (!p) x

theorem letterH (s : Slot d) (p : Bool) (x y : Fiber d) :
    H (letter s p x) (letter s p y) = H x y := by
  change H (cross s p x) (cross s p y) = _
  simp only [cross,LinearMap.comp_apply,turnH]
  rw [diagonal,turnH]
  intro a
  cases p <;> simp [r,Runit]

def word : List (Slot d × Bool) → Fiber d ≃ₗ[ℂ] Fiber d
  | [] => LinearEquiv.refl ℂ _
  | (i,p) :: xs => (letter i p).trans (word xs)

theorem wordH (xs : List (Slot d × Bool)) (x y : Fiber d) :
    H (word xs x) (word xs y) = H x y := by
  induction xs generalizing x y with
  | nil => rfl
  | cons s xs ih =>
    rcases s with ⟨i,p⟩
    rw [word,LinearEquiv.trans_apply,LinearEquiv.trans_apply,ih,letterH]

/-- The next flag after a vacuum is τ, including the exterior flag. -/
theorem after (l : List Bool) (start : Bool) (s : separated start l)
    (j : ℕ) (v : l.getD j true = false) : l.getD (j+1) true = true := by
  induction l generalizing j start with
  | nil => simp [List.getD_eq_getElem?_getD] at v
  | cons b l ih =>
    simp only [separated,Bool.and_eq_true_iff] at s
    cases j with
    | zero =>
      simp only [List.getD_cons_zero] at v
      subst b
      cases l with
      | nil => rfl
      | cons c l =>
        simp [separated] at s
        exact s.2.1
    | succ k => exact ih b s.2 k v

theorem outputPair {i : Fin d} {a : Ch d} (ne : mate i a ≠ a) :
    output (.inner i) a = label a i := by
  cases e : label a i with
  | false => simp [output,e]
  | true =>
    have vac : (mate i a).val.getD i.val true = false := by
      rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem (by rw [len]; exact i.isLt)]
      change label (mate i a) i = false
      simp [read i i _ _ (flip i a ne),e]
    have next := after _ _ ((Fibers.mem _).mp (mate i a).property).2 i.val vac
    rw [flip i a ne,toss,List.getD_eq_getElem?_getD,List.getElem?_set] at next
    simp only [Nat.ne_of_lt (Nat.lt_succ_self _),↓reduceIte] at next
    simp [output,e,next]

theorem lowerMate {a b : Ch d} (step : Lower a b) :
    ∃ i, mate i a = b ∧ b ≠ a ∧ label a i = true := by
  obtain ⟨i,hi,lo,agree⟩ := lowerEdge step
  have e : toss i a = b.val := by
    apply List.ext_getElem (by simp [toss,len])
    intro j _ hj
    let k : Fin d := ⟨j,by rwa [← len b]⟩
    simp only [toss,List.getElem_set]
    change (if i.val = k.val then !label a i else label a k) = label b k
    by_cases q : k = i
    · rw [q,hi,lo]; simp
    rw [ite_eq_right (mt Fin.ext (Ne.symm q)),agree k q]
  refine ⟨i,?_,?_,hi⟩
  · simp [mate,e,b.property]
  · intro eq; rw [eq,hi] at lo; contradiction

theorem ketF {i : Fin d} {a : Ch d} (ne : mate i a ≠ a) :
    F i (ket a) = diag a i • ket a + B • ket (mate i a) := by
  funext c
  by_cases ca : c = a
  · subst c
    rw [Fval ne]; simp [ket,ne,Ne.symm ne]
  by_cases cb : c = mate i a
  · subst c
    rw [Fmate ne]; simp [ket,ne]
  have diff : mate i c ≠ a := by
    intro e
    exact cb ((back i c).symm.trans (congrArg (mate i) e))
  by_cases q : mate i c = c
  · rw [fixed q]; simp [ket,ca,cb]
  rw [Fval q]; simp [ket,ca,cb,diff]

def pureStep (i : Fin d) : Module.End ℂ (Fiber d) :=
  let t := cross (.inner i) true
  t.comp t

theorem pureEigen {i : Fin d} {a : Ch d} (ne : mate i a ≠ a) :
    pureStep i (F i (ket a)) = R (label a i)^2 • F i (ket a) := by
  have evalD : D (r (.inner i) true) (ket a) = R (label a i) • ket a := by
    funext c
    change r (.inner i) true c * ket a c = R (label a i) * ket a c
    by_cases e : c = a
    · subst c; rw [r,ite_eq_left rfl,outputPair ne]
    simp [ket,e]
  simp only [pureStep,cross,LinearMap.comp_apply,turn,Fback,evalD,map_smul,smul_smul,sq]

structure Invariant (d : ℕ) where
  Q : Fiber d → Fiber d → ℂ
  addL : ∀ x y z, Q (x+y) z = Q x z + Q y z
  addR : ∀ x y z, Q x (y+z) = Q x y + Q x z
  scale : ∀ a b : ℂ, ∀ x y, Q (a • x) (b • y) = conj a * b * Q x y
  root : ∀ i x y, Q (rotate (generator omega i) x) (rotate (generator omega i) y) = Q x y
  pure : ∀ i x y, Q (pureStep i x) (pureStep i y) = Q x y

namespace Invariant
variable (q : Invariant d)

theorem off {a b : Ch d} (ne : a ≠ b) : q.Q (ket a) (ket b) = 0 := by
  refine Hodge.orthogonal q.Q q.scale _ q.root _ _ ?_ ?_ _ _
    (ket_joint omega a) (ket_joint omega b)
  · intro i
    rw [generator_phase]
    split
    · exact Complex.norm_eq_one_of_pow_eq_one fifth (by decide)
    exact norm_one
  intro h
  apply ne
  apply distinguish
  intro i
  have e := congrFun h i
  rw [generator_phase,generator_phase] at e
  change (if label a i = false then z else 1) = (if label b i = false then z else 1) at e
  cases l : label a i <;> cases m : label b i <;> simp [l,m,distinct,Ne.symm distinct] at e ⊢

theorem pairedOff {i : Fin d} {a : Ch d} (ne : mate i a ≠ a) (hi : label a i = true) :
    q.Q (F i (ket a)) (F i (ket (mate i a))) = 0 := by
  have n : mate i (mate i a) ≠ mate i a := by rw [back i a]; exact Ne.symm ne
  have eq := q.pure i (F i (ket a)) (F i (ket (mate i a)))
  have lo : label (mate i a) i = false := by simp [read i i _ _ (flip i a ne),hi]
  rw [pureEigen ne,pureEigen n,hi,lo,q.scale,ratio,mul_left_comm,unitNorm (by simp [norm_pow,Runit]),mul_one] at eq
  by_contra nz
  exact distinct (mul_right_cancel₀ nz (eq.trans (one_mul _).symm))

def coeff (a : Ch d) := q.Q (ket a) (ket a)

theorem adjacent {a b : Ch d} (step : Lower a b) : q.coeff b = -q.coeff a := by
  obtain ⟨i,rfl,ne,hi⟩ := lowerMate step
  have n : mate i (mate i a) ≠ mate i a := by rw [back i a]; exact Ne.symm ne
  have e := q.pairedOff ne hi
  rw [ketF ne,ketF n,back i a,reversed i a ne,q.addL,q.addR,q.addR,
    q.scale,q.scale,q.scale,q.scale,q.off ne,q.off (Ne.symm ne),diag,ite_eq_left hi,realA,imagB] at e
  have pos : 0 < phi := by unfold phi; positivity
  have nz : A * B ≠ 0 := by
    apply mul_ne_zero
    · unfold A; exact_mod_cast pos.ne'
    · exact mul_ne_zero Complex.I_ne_zero (by exact_mod_cast (Real.sqrt_pos.mpr pos).ne')
  apply mul_left_cancel₀ nz
  unfold coeff
  linear_combination e

theorem allCoeff (a : Ch d) : q.coeff a = sign a * q.coeff (top d) := by
  classical
  let good (b : Ch d) := q.coeff b = sign b * q.coeff (top d)
  let mark (b : Ch d) : ℚ := if good b then 1 else 0
  let p (b : Ch d) : ℚ := mark b - vacua b.val
  have gap (b c : Ch d) (e : Lower b c) : p c = p b - 1 := by
    have adj := q.adjacent e
    have sg : sign c = - sign b := by
      obtain ⟨i,rfl,ne,_⟩ := lowerMate e
      exact opposite i b ne
    have iff : good c ↔ good b := by simp [good,sg,adj]
    obtain ⟨u,v,hb,hc⟩ := e
    have step : vacua c.val = vacua b.val + 1 := by
      rw [hb,hc,count,count]
      simp [vacua]
      omega
    simp only [p,mark,step,iff,Nat.cast_add,Nat.cast_one]
    ring
  have zero (n : ℕ) : vacua (List.replicate n true) = 0 := by
    induction n with
    | zero => rfl
    | succ n ih => simp [List.replicate_succ,vacua,ih]
  have t : vacua (top d).val = 0 := zero _
  have gt : good (top d) := by simp [good,sign,t]
  have eq := type_value p gap a
  by_contra bad
  change ¬good a at bad
  simp [p,mark,t,gt,bad] at eq
  linarith

theorem unique (x y : Fiber d) : q.Q x y = q.coeff (top d) * H x y := by
  let l : Fiber d →+ ℂ := AddMonoidHom.mk' (fun v => q.Q v y) (fun v w => q.addL v w y)
  have ex : q.Q x y = ∑ a, q.Q (x a • ket a) y :=
    (congrArg l (ket_expand x)).trans (map_sum l _ _)
  rw [ex,H,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro a _
  let r : Fiber d →+ ℂ := AddMonoidHom.mk' (q.Q (x a • ket a)) (q.addR _)
  have ey : q.Q (x a • ket a) y = ∑ b, q.Q (x a • ket a) (y b • ket b) :=
    (congrArg r (ket_expand y)).trans (map_sum r _ _)
  rw [ey,Finset.sum_eq_single_of_mem a (Finset.mem_univ _),q.scale,← coeff,q.allCoeff]
  · ring
  intro b _ ne
  rw [q.scale,q.off (Ne.symm ne),mul_zero]

end Invariant

theorem addL (x y u : Fiber d) : H (x+y) u = H x u + H y u := by
  simp [H,map_add,add_mul,mul_add,Finset.sum_add_distrib]

theorem addR (x y u : Fiber d) : H x (y+u) = H x y + H x u := by
  simpa using linear x y u 1

theorem scale (a b : ℂ) (x y : Fiber d) :
    H (a • x) (b • y) = conj a * b * H x y := by
  simp only [H,Pi.smul_apply, smul_eq_mul,map_mul,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intros; ring

theorem pureH (i : Fin d) (x y : Fiber d) :
    H (pureStep i x) (pureStep i y) = H x y :=
by
  have h (u v : Fiber d) : H (cross (.inner i) true u) (cross (.inner i) true v) = H u v :=
    letterH (.inner i) true u v
  simp only [pureStep,LinearMap.comp_apply,h]

def canonical (d : ℕ) : Invariant d where
  Q := H
  addL := addL
  addR := addR
  scale := scale
  root i := inertia (generator omega i)
  pure := pureH

/-- No proper splitting can be parallel under the pure generators. -/
theorem centralizer (T : Module.End ℂ (Fiber d))
    (roots : ∀ i x, T (rotate (generator omega i) x) = rotate (generator omega i) (T x))
    (loops : ∀ i x, T (pureStep i x) = pureStep i (T x)) :
    ∃ r : ℂ, ∀ x, T x = r • x := by
  let q : Invariant d :=
    { Q := fun x y => H x (T y)
      addL := fun x y u => addL x y (T u)
      addR := fun x y u => by rw [map_add,addR]
      scale := fun a b x y => by rw [map_smul,scale]
      root := fun i x y => by rw [roots,inertia]
      pure := fun i x y => by rw [loops,pureH] }
  refine ⟨q.coeff (top d),fun x => ?_⟩
  funext a
  have h : H (ket a) (T x) = q.coeff (top d) * H (ket a) x := q.unique _ _
  rw [eval,eval,mul_left_comm (q.coeff _)] at h
  exact mul_left_cancel₀ (show sign a ≠ 0 from pow_ne_zero _ (by simp)) h

theorem noParallel (T : Module.End ℂ (Fiber d))
    (roots : ∀ i x, T (rotate (generator omega i) x) = rotate (generator omega i) (T x))
    (loops : ∀ i x, T (pureStep i x) = pureStep i (T x)) (idem : ∀ x, T (T x) = T x) :
    T = 0 ∨ T = LinearMap.id := by
  obtain ⟨r,hr⟩ := centralizer T roots loops
  have h := congrFun (idem (ket (top d))) (top d)
  rw [hr,hr] at h
  simp [ket] at h
  have f : r * (r-1) = 0 := by rw [mul_sub,h,mul_one,sub_self]
  rcases mul_eq_zero.mp f with z|z
  · left
    exact LinearMap.ext (fun x => by simp [hr,z])
  right
  exact LinearMap.ext (fun x => by simp [hr,sub_eq_zero.mp z])

def P (d j : ℕ) : Module.End ℂ (Fiber d) := D (fun a => if vacua a.val = j then 1 else 0)

theorem Pval (j : ℕ) (x : Fiber d) (a : Ch d) :
    P d j x a = if vacua a.val = j then x a else 0 := by
  change (if vacua a.val = j then (1 : ℂ) else 0) * x a = _
  split <;> simp

theorem depth (a : Ch d) : vacua a.val < d+1 := by
  suffices h : vacua a.val < a.val.length+1 from by rwa [len] at h
  generalize a.val = l
  induction l with
  | nil => simp [vacua]
  | cons b l ih => cases b <;> simp [vacua] <;> omega

def origin (d : ℕ) : Hodge.Splitting (Fin (d+1)) (Fiber d) where
  proj j := P d j.val
  total x := by
    funext a
    rw [Finset.sum_apply,Finset.sum_eq_single_of_mem (⟨vacua a.val,depth a⟩ : Fin (d+1))
      (Finset.mem_univ _)]
    · simp [Pval]
    intro b _ ne
    exact (Pval b.val x a).trans (ite_eq_right (fun h => ne (Fin.ext h.symm)))
  disjoint i j ne x := by
    funext a
    simp only [Pval,Pi.zero_apply]
    by_cases e : vacua a.val = i.val
    · rw [e,ite_eq_left rfl,ite_eq_right (mt Fin.ext ne)]
    rw [ite_eq_right e]

theorem image (j : Fin (d+1)) : LinearMap.range ((origin d).proj j) = E d j.val := by
  change LinearMap.range (P d j.val) = _
  apply le_antisymm
  · rintro _ ⟨x,rfl⟩ a ha
    rw [Pval,ite_eq_right ha]
  intro x hx
  refine ⟨x,?_⟩
  funext a
  rw [Pval]
  split
  · rfl
  · exact (hx a ‹_›).symm

theorem equivariant (g : Inertia d) (j : Fin (d+1)) (x : Fiber d) :
    (origin d).proj j (rotate g x) = rotate g ((origin d).proj j x) := by
  funext a
  change P d j.val (rotate g x) a = phase g a * P d j.val x a
  rw [Pval,Pval]
  split
  · rfl
  · simp

theorem orthogonal {j k : ℕ} (ne : j ≠ k) (x : E d j) (y : E d k) : H x.val y.val = 0 := by
  apply Finset.sum_eq_zero
  intro a _
  by_cases e : vacua a.val = j
  · rw [y.property a (e ▸ ne : vacua a.val ≠ k),mul_zero]
  simp [x.property a e]

theorem positive {j : ℕ} (x : E d j) (ne : x ≠ 0) :
    0 < ∑ a, ‖x.val a‖^2 := by
  have hu : ∃ a, x.val a ≠ 0 := by
    by_contra! e
    exact ne (Subtype.ext (funext e))
  obtain ⟨a,ha⟩ := hu
  exact Finset.sum_pos' (fun _ _ => sq_nonneg _) ⟨a,Finset.mem_univ _,sq_pos_of_ne_zero
    (norm_ne_zero_iff.mpr ha)⟩

/-- A flat subspace must split into coordinate channels. -/
theorem isolate (S : Submodule ℂ (Fiber d))
    (roots : ∀ i x, x ∈ S → rotate (generator omega i) x ∈ S)
    (x : Fiber d) (hx : x ∈ S) (a : Ch d) (nz : x a ≠ 0) : ket a ∈ S := by
  have filter (s : Finset (Fin d)) : ∃ v ∈ S, v a ≠ 0 ∧
      ∀ b, v b ≠ 0 → ∀ k ∈ s, label b k = label a k := by
    induction s using Finset.induction_on with
    | empty => exact ⟨x,hx,nz,by simp⟩
    | @insert i s _ ih =>
      obtain ⟨v,hv,n,ok⟩ := ih
      let r : ℂ := if label a i then z else 1
      let u := rotate (generator omega i) v - r • v
      have form (b : Ch d) : u b = ((if label b i = false then z else 1)-r) * v b := by
        change phase (generator omega i) b * v b - r * v b = _
        rw [generator_phase,sub_mul]
        rfl
      have test (b : Ch d) : u b ≠ 0 ↔ label b i = label a i ∧ v b ≠ 0 := by
        rw [form,mul_ne_zero_iff,sub_ne_zero]
        cases q : label a i <;> cases p : label b i <;> simp [r,q,distinct,Ne.symm distinct]
      refine ⟨u,S.sub_mem (roots _ _ hv) (S.smul_mem r hv),(test a).mpr ⟨rfl,n⟩,?_⟩
      intro b h k hk
      obtain ⟨hi,hb⟩ := (test b).mp h
      rcases Finset.mem_insert.mp hk with rfl|e
      · exact hi
      exact ok b hb k e
  obtain ⟨v,hv,n,ok⟩ := filter Finset.univ
  have expr : (v a)⁻¹ • v = ket a := by
    funext b
    by_cases eq : b = a
    · subst b; simp [ket,n]
    have zero : v b = 0 := by
      by_contra ne
      exact eq (distinguish (fun k => ok b ne k (Finset.mem_univ k)))
    simp [ket,eq,zero]
  rw [← expr]
  exact S.smul_mem _ hv

theorem crosses {i : Fin d} {a : Ch d} (ne : mate i a ≠ a) :
    pureStep i (ket a) (mate i a) ≠ 0 := by
  have n : mate i (mate i a) ≠ mate i a := by rw [back i a]; exact Ne.symm ne
  let f := fun b => R (label b i)^2
  have diff : f a ≠ f (mate i a) := by
    have neq : (R false)^2 ≠ (R true)^2 := by
      rw [ratio]
      intro h
      have nn : R true ≠ 0 := by
        intro e
        have h' := Runit true
        simp [e] at h'
      exact distinct (mul_right_cancel₀ (pow_ne_zero _ nn) (h.trans (one_mul _).symm))
    unfold f
    rw [read i i _ _ (flip i a ne)]
    cases label a i <;> simp [neq,Ne.symm neq]
  have expr : pureStep i (ket a) =
      diag a i • (f a • F i (ket a)) + B • (f (mate i a) • F i (ket (mate i a))) := by
    calc
      _ = pureStep i (F i (F i (ket a))) := by rw [Fback]
      _ = _ := by
        conv => lhs; rw [ketF ne,map_add,map_smul,map_smul,map_add,map_smul,map_smul,
          pureEigen ne,pureEigen n]
  have pos : 0 < phi := by unfold phi; positivity
  have nn : diag a i ≠ 0 := by
    have ha : A ≠ 0 := by unfold A; exact_mod_cast pos.ne'
    unfold diag; split <;> simp [ha]
  have bn : B ≠ 0 := mul_ne_zero Complex.I_ne_zero (by exact_mod_cast (Real.sqrt_pos.mpr pos).ne')
  rw [expr,Pi.add_apply,Pi.smul_apply,Pi.smul_apply,Pi.smul_apply,Pi.smul_apply,Fmate ne,Fmate ne]
  simp [ket,ne,Ne.symm ne]
  rw [show diag a i * (f a * B) + -(B * (f (mate i a) * diag a i)) =
      diag a i * B * (f a - f (mate i a)) from by ring]
  exact mul_ne_zero (mul_ne_zero nn bn) (sub_ne_zero.mpr diff)

/-- The specified pure motions alone act irreducibly on the comb. -/
theorem irreducible (S : Submodule ℂ (Fiber d))
    (roots : ∀ i x, x ∈ S → rotate (generator omega i) x ∈ S)
    (loops : ∀ i x, x ∈ S → pureStep i x ∈ S) : S = ⊥ ∨ S = ⊤ := by
  classical
  by_cases h : S = ⊥
  · exact Or.inl h
  right
  obtain ⟨x,hx,nz⟩ := Submodule.exists_mem_ne_zero_of_ne_bot h
  have ha : ∃ a, x a ≠ 0 := by
    by_contra! e
    exact nz (funext e)
  obtain ⟨a,ha⟩ := ha
  have start := isolate S roots x hx a ha
  have more (b : Ch d) (i : Fin d) (hb : ket b ∈ S) : ket (mate i b) ∈ S := by
    by_cases q : mate i b = b
    · rwa [q]
    exact isolate S roots _ (loops i _ hb) _ (crosses q)
  let m (b : Ch d) : ℚ := if ket b ∈ S then 1 else 0
  let p (b : Ch d) : ℚ := m b - vacua b.val
  have gap (b c : Ch d) (e : Lower b c) : p c = p b - 1 := by
    have iff : ket c ∈ S ↔ ket b ∈ S := by
      obtain ⟨i,rfl,_,_⟩ := lowerMate e
      exact ⟨fun k => by simpa only [back i b] using more _ i k,more b i⟩
    obtain ⟨u,v,hb,hc⟩ := e
    have step : vacua c.val = vacua b.val + 1 := by
      rw [hb,hc,count,count]
      simp [vacua]
      omega
    simp only [p,m,step,iff,Nat.cast_add,Nat.cast_one]
    ring
  have all (b : Ch d) : ket b ∈ S := by
    by_contra bad
    have e := type_value p gap a
    have f := type_value p gap b
    simp only [p,m,ite_eq_left start,ite_eq_right bad] at e f
    linarith
  apply top_unique
  intro v _
  rw [ket_expand v]
  exact S.sum_mem fun b _ => S.smul_mem _ (all b)

def rho := Complex.exp ((Real.pi/5:ℝ) * Complex.I)

theorem phaseRatio : R false = rho * R true := by
  change z = rho * -(z^3)
  rw [mul_neg,rho,z,← Complex.exp_nat_mul,← Complex.exp_add]
  have e : ((Real.pi/5:ℝ) : ℂ) * Complex.I +
      (↑(3:ℕ) : ℂ) * (((2*Real.pi/5:ℝ) : ℂ) * Complex.I) =
      (((2*Real.pi/5:ℝ) : ℂ) * Complex.I) + Real.pi * Complex.I := by push_cast; ring
  rw [e,Complex.exp_add,Complex.exp_pi_mul_I]
  ring

theorem coefficient : rho + (rho - 1)^2 * A^2 = 0 := by
  have re : rho + rho⁻¹ = A := by
    have e := congrArg Complex.ofReal Real.cos_pi_div_five
    rw [Complex.ofReal_cos,Complex.cos,neg_mul,Complex.exp_neg] at e
    change (rho + rho⁻¹) / 2 = _ at e
    rw [(div_eq_iff (by norm_num : (2:ℂ) ≠ 0)).mp e,A,phi]
    push_cast
    ring
  have u : rho^2 + 1 = A * rho := by
    rw [← re,add_mul,inv_mul_cancel₀ (show rho ≠ 0 from Complex.exp_ne_zero _),sq]
  have g : A^2 - A = 1 := by
    have hr : phi ^ 2 - phi = 1 := by
      unfold phi
      linear_combination Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 5) / 4
    rw [A,← Complex.ofReal_pow,← Complex.ofReal_sub,hr,Complex.ofReal_one]
  linear_combination A^2 * u + rho * (A - 1) * g

def twoF (v : ℂ × ℂ) : ℂ × ℂ := (A*v.1+B*v.2,B*v.1-A*v.2)
def first (v : ℂ × ℂ) : ℂ × ℂ := (v.1,rho*v.2)
def second (v : ℂ × ℂ) : ℂ × ℂ := twoF (first (twoF v))

/- The normalized rank-two Artin relation in the actual conjugate gauge. -/
set_option maxHeartbeats 1000000 in
theorem localArtin (x y : ℂ) :
    first (second (first (x,y))) = second (first (second (x,y))) := by
  apply Prod.ext <;> simp only [second,first,twoF]
  · linear_combination
      (x * (-A^2*rho^3 + 3*A^2*rho^2 - 3*A^2*rho - B^2*rho^2 - rho^2 + rho)
      + y * (2*A*B*rho^2 - 2*A*B*rho)) * unit +
      (x * (A^2*rho - A^2 - rho + 1) + y * (A*B*rho - A*B)) * coefficient
  · linear_combination
      (x * (2*A*B*rho^2 - 2*A*B*rho) +
        y * (-3*A^2*rho^2 + 3*A^2*rho - A^2 - B^2*rho + rho^2 - rho)) * unit +
      (x * (A*B*rho - A*B) + y * (-A^2*rho + A^2 + rho - 1)) * coefficient

#print axioms phaseRatio
#print axioms coefficient
#print axioms localArtin
#print axioms hermitian
#print axioms nondegenerate
#print axioms definite
#print axioms back
#print axioms unit
#print axioms Fback
#print axioms recouple
#print axioms inertia
#print axioms fifth
#print axioms distinct
#print axioms square
#print axioms undo
#print axioms wordH
#print axioms outputPair
#print axioms pureEigen
#print axioms Invariant.adjacent
#print axioms Invariant.unique
#print axioms canonical
#print axioms centralizer
#print axioms noParallel
#print axioms origin
#print axioms image
#print axioms equivariant
#print axioms orthogonal
#print axioms positive
#print axioms isolate
#print axioms crosses
#print axioms irreducible
end Polar
