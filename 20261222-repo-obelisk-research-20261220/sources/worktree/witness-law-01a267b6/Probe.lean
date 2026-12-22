import Obelisk
import Return
open Finset
namespace WitnessLaw
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Readings.PortRecovery.invol
#print axioms Return.forced

variable {X I : Type}

-- The anchor normalizes comparisons. A move translates the entire row set.
-- If y is outside the orbit of x some translating test detects it.
structure Model (X I : Type) where
  H : X → X → ℤ
  bit : I → X → ℤ
  move : I → X ≃ X
  o : X
  unit : ∀ x, H o x = 1
  sym : ∀ x y, H x y = H y x
  signs : ∀ x y, H x y = 1 ∨ H x y = -1
  act : ∀ i x y, H (move i x) y = bit i y * H x y
  free : ∀ x, Function.Injective (fun i => move i x)
  detect : ∀ x y, y ∉ Set.range (fun i => move i x) → ∃ i, bit i x ≠ bit i y

variable (M : Model X I)
theorem binary (i : I) (x : X) : M.bit i x = 1 ∨ M.bit i x = -1 := by
  simpa only [M.act,M.unit,mul_one] using M.signs (M.move i M.o) x

theorem col (i : I) (x t : X) : M.H x (M.move i t) = M.bit i x * M.H x t := by
  rw [M.sym,M.act,M.sym t x]

variable [Fintype X]
def gram (x y : X) := ∑ t, M.H x t * M.H y t
def bias (i : I) := ∑ t, M.bit i t

theorem cancel (x y : X) (h : y ∉ Set.range (fun i => M.move i x)) : gram M x y = 0 := by
  obtain ⟨i,ne⟩ := M.detect x y h
  have k : M.bit i x * M.bit i y = -1 := by
    rcases binary M i x with a|a <;> rcases binary M i y with b|b <;> first | exact (ne (a.trans b.symm)).elim | (rw [a,b]; norm_num)
  let f := fun t => M.H x t * M.H y t
  have w : ∑ t, f (M.move i t) = - ∑ t, f t := by
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro t _
    simp only [f,col]
    rw [mul_mul_mul_comm,k,neg_one_mul]
  rw [Equiv.sum_comp (M.move i) f] at w
  change gram M x y = - gram M x y at w
  omega

theorem inside (x : X) (i : I) : gram M x (M.move i x) = bias M i := by
  apply Finset.sum_congr rfl
  intro t _
  rw [M.act]
  rcases M.signs x t with e|e <;> simp [e]

theorem cube (x y : X) : ∑ t, gram M x t * M.H t y = ∑ t, gram M y t * M.H t x := by
  simp only [gram,Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [M.sym i j,M.sym j y,M.sym i x]
  ring

variable [Fintype I]

theorem reduceCube (x y : X) :
    ∑ i, bias M i * M.H (M.move i x) y = ∑ t, gram M x t * M.H t y := by
  apply Fintype.sum_of_injective _ (M.free x)
  · intro t h
    simp only [cancel M x t h,zero_mul]
  · intro i
    rw [inside]

-- The total bias of translating tests that reverse any chosen answer is zero.
theorem conservation (y : X) : ∑ i, bias M i * (1 - M.bit i y) = 0 := by
  have e := cube M M.o y
  rw [← reduceCube,← reduceCube] at e
  have r (i : I) : M.H (M.move i y) M.o = 1 := (M.sym _ _).trans (M.unit _)
  simp only [r,M.act _ M.o,M.unit,mul_one] at e
  simp only [mul_sub,mul_one,Finset.sum_sub_distrib,e,sub_self]

def OneSide (s : ℤ) := ∀ i, (∃ x, M.bit i x = -1) → 0 ≤ s * bias M i

theorem neutral (s : ℤ) (nz : s ≠ 0) (one : OneSide M s) (j : I)
    (h : ∃ y, M.bit j y = -1) : bias M j = 0 := by
  obtain ⟨y,v⟩ := h
  have total := congrArg (fun n : ℤ => s*n) (conservation M y)
  simp only [Finset.mul_sum,mul_zero,← mul_assoc] at total
  have pos : ∀ i ∈ (Finset.univ : Finset I), 0 ≤ s * bias M i * (1 - M.bit i y) := by
    intro i _
    rcases binary M i y with b|b
    · simp [b]
    · rw [b]
      exact mul_nonneg (one i ⟨y,b⟩) (by decide)
  have q := (Finset.sum_eq_zero_iff_of_nonneg pos).mp total j (mem_univ j)
  rw [v] at q
  exact (mul_eq_zero.mp ((mul_eq_zero.mp q).resolve_right (by decide))).resolve_left nz

theorem balance (s : ℤ) (nz : s ≠ 0) (one : OneSide M s)
    (sep : Function.Injective M.H) (x y : X) (ne : x ≠ y) : gram M x y = 0 := by
  by_cases h : y ∈ Set.range (fun i => M.move i x)
  · obtain ⟨i,rfl⟩ := h
    rw [inside]
    apply neutral M s nz one
    by_contra k
    apply ne
    apply sep
    funext t
    have b := (binary M i t).resolve_right (fun e => k ⟨t,e⟩)
    rw [M.act,b,one_mul]
  · exact cancel M x y h

omit [Fintype I] in
theorem orbitBias (i j : I) (e : X ≃ X) (h : ∀ t, M.bit i t = M.bit j (e t)) :
    bias M i = bias M j := by
  unfold bias
  simp only [h,Equiv.sum_comp]

omit [Fintype I] in
theorem unprivileged
    (tr : ∀ i j, (∃ x, M.bit i x = -1) → (∃ x, M.bit j x = -1) →
      ∃ e : X ≃ X, ∀ t, M.bit i t = M.bit j (e t)) : OneSide M 1 ∨ OneSide M (-1) := by
  by_cases h : OneSide M 1
  · exact Or.inl h
  right
  unfold OneSide at h
  push Not at h
  obtain ⟨i,hi,neg⟩ := h
  intro j hj
  obtain ⟨e,eq⟩ := tr i j hi hj
  rw [← orbitBias M i j e eq]
  omega

theorem minimal {W R T : Type} (record : W → R) (target : W → T) (u v : W)
    (same : record u = record v) (diff : target u ≠ target v) :
    ¬ Split.Recovers record target ∧ Split.Recovers (fun w => (record w,target w)) target := by
  simp only [Split.Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h => diff (h u v same),fun _ _ e => (Prod.mk.inj e).2⟩
end WitnessLaw

namespace Local
-- A plane consists of the three labels u, v, u+v.
-- Fix P=(a,b,a+b). Evaluate it against the three planes
-- (a,c,a+c), (b,c,b+c), (a+c,b+c,a+b). Each meets P.
theorem common (a b ab c ac bc r : Bool) (self : (a ^^ b ^^ ab) = false)
    (u : (a ^^ c ^^ ac) = r) (v : (b ^^ c ^^ bc) = r)
    (w : (ac ^^ bc ^^ ab) = r) : r = false := by
  have h : ∀ i j k l m n s : Bool, (i ^^ j ^^ k) = false →
      (i ^^ l ^^ m) = s → (j ^^ l ^^ n) = s → (m ^^ n ^^ k) = s → s = false := by
    decide +kernel
  exact h a b ab c ac bc r self u v w

theorem transfer (a b ab s aa abs : Bool) (u : (a ^^ s ^^ aa) = false)
    (v : (ab ^^ s ^^ abs) = false) :
    (aa ^^ b ^^ abs) = (a ^^ b ^^ ab) := by
  have h : ∀ i j k l m n : Bool, (i ^^ l ^^ m) = false →
    (k ^^ l ^^ n) = false → (m ^^ j ^^ n) = (i ^^ j ^^ k) := by decide +kernel
  exact h a b ab s aa abs u v

abbrev Mask := BitVec 55
def Linear (f : Mask → Bool) := ∀ a b, f (a ^^^ b) = (f a ^^ f b)
theorem combine {f : Mask → Bool} (add : Linear f) {a b : Mask}
    (ha : f a = false) (hb : f b = false) : f (a ^^^ b) = false := by
  rw [add,ha,hb]; rfl

theorem together {f : Mask → Bool} (add : Linear f) {a b : Mask}
    (h : f (a ^^^ b) = false) : f a = f b := by
  rw [add] at h
  exact (by decide +kernel : ∀ u v : Bool, (u ^^ v) = false → u = v) _ _ h

-- Input linear queries in the order recorded in certificate.json
structure Tests (f : Mask → Bool) : Prop where
  t0 : f 1 = false
  t1 : f 6 = false
  t2 : f 8 = false
  t3 : f 48 = false
  t4 : f 192 = false
  t5 : f 768 = false
  t6 : f 2 = false
  t7 : f 16 = false
  t8 : f 320 = false
  t9 : f 3072 = false
  t10 : f 4096 = false
  t11 : f 24576 = false
  t12 : f 98304 = false
  t13 : f 393216 = false
  t14 : f 1024 = false
  t15 : f 32768 = false
  t16 : f 139264 = false
  t17 : f 135266304 = false
  t18 : f 811597824 = false
  t19 : f 3246391296 = false
  t20 : f 12985565184 = false
  t21 : f 524288 = false
  t22 : f 4329046016 = false
  t23 : f 1353187328 = false
  t24 : f 51539607552 = false
  t25 : f 206158430208 = false
  t26 : f 824633720832 = false
  t27 : f 17179869184 = false
  t28 : f 68719476736 = false
  t29 : f 274878955520 = false
  t30 : f 112150186033152 = false
  t31 : f 448600744132608 = false
  t32 : f 1099511627776 = false
  t33 : f 150633093005312 = false
  t34 : f 38482913263616 = false
  t35 : f 16888498602639360 = false
  t36 : f 6192449487634432 = false
  t37 : f 562949953421312 = false
  t38 : f 569547048353792 = false
  t39 : f 21392098230009856 = false
  t40 : f 18040786788548608 = false
  t41 : f 18014398610145280 = false
  t42 : f 2097152 = false
  t43 : f 5242880 = false
  t44 : f 41943040 = false
  t45 : f 83886080 = false
  t46 : f 8388608 = false
  t47 : f 17825792 = false
  t48 : f 268443648 = false
  t49 : f 2147551232 = false
  t50 : f 10995116277760 = false
  t51 : f 2199023255552 = false
  t52 : f 1125899906842624 = false
  t53 : f 1073741888 = false
theorem bit0 {f : Mask → Bool} (t : Tests f) : f 1 = false := by
  have z := (t.t0)
  exact z
theorem bit1 {f : Mask → Bool} (t : Tests f) : f 2 = false := by
  have z := (t.t6)
  exact z
theorem bit2 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 4 = false := by
  have z := (combine add (t.t1) (t.t6))
  exact z
theorem bit3 {f : Mask → Bool} (t : Tests f) : f 8 = false := by
  have z := (t.t2)
  exact z
theorem bit4 {f : Mask → Bool} (t : Tests f) : f 16 = false := by
  have z := (t.t7)
  exact z
theorem bit5 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 32 = false := by
  have z := (combine add (t.t3) (t.t7))
  exact z
theorem bit7 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 128 = f 64 := by
  have z := (t.t4)
  exact together add (a := 128) (b := 64) z
theorem bit8 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 256 = f 64 := by
  have z := (t.t8)
  exact together add (a := 256) (b := 64) z
theorem bit9 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 512 = f 64 := by
  have z := (combine add (t.t5) (t.t8))
  exact together add (a := 512) (b := 64) z
theorem bit10 {f : Mask → Bool} (t : Tests f) : f 1024 = false := by
  have z := (t.t14)
  exact z
theorem bit11 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 2048 = false := by
  have z := (combine add (t.t9) (t.t14))
  exact z
theorem bit12 {f : Mask → Bool} (t : Tests f) : f 4096 = false := by
  have z := (t.t10)
  exact z
theorem bit13 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 8192 = f 64 := by
  have z := (combine add (combine add (combine add (t.t21) (t.t23)) (combine add (t.t42) (t.t46))) (combine add (t.t48) (t.t53)))
  exact together add (a := 8192) (b := 64) z
theorem bit14 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 16384 = f 64 := by
  have z := (combine add (combine add (combine add (t.t11) (t.t21)) (combine add (t.t23) (t.t42))) (combine add (combine add (t.t46) (t.t48)) (t.t53)))
  exact together add (a := 16384) (b := 64) z
theorem bit15 {f : Mask → Bool} (t : Tests f) : f 32768 = false := by
  have z := (t.t15)
  exact z
theorem bit16 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 65536 = false := by
  have z := (combine add (t.t12) (t.t15))
  exact z
theorem bit17 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 131072 = f 64 := by
  have z := (combine add (combine add (combine add (t.t16) (t.t21)) (combine add (t.t23) (t.t42))) (combine add (combine add (t.t46) (t.t48)) (t.t53)))
  exact together add (a := 131072) (b := 64) z
theorem bit18 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 262144 = f 64 := by
  have z := (combine add (combine add (combine add (t.t13) (t.t16)) (combine add (t.t21) (t.t23))) (combine add (combine add (t.t42) (t.t46)) (combine add (t.t48) (t.t53))))
  exact together add (a := 262144) (b := 64) z
theorem bit19 {f : Mask → Bool} (t : Tests f) : f 524288 = false := by
  have z := (t.t21)
  exact z
theorem bit20 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 1048576 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t46)) (combine add (t.t47) (t.t49)))) (t.t53))
  exact together add (a := 1048576) (b := 64) z
theorem bit21 {f : Mask → Bool} (t : Tests f) : f 2097152 = false := by
  have z := (t.t42)
  exact z
theorem bit22 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 4194304 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t43)) (combine add (t.t46) (t.t47)))) (combine add (t.t49) (t.t53)))
  exact together add (a := 4194304) (b := 64) z
theorem bit23 {f : Mask → Bool} (t : Tests f) : f 8388608 = false := by
  have z := (t.t46)
  exact z
theorem bit24 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 16777216 = f 64 := by
  have z := (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t46)) (combine add (t.t49) (t.t53))))
  exact together add (a := 16777216) (b := 64) z
theorem bit25 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 33554432 = false := by
  have z := (combine add (t.t44) (t.t46))
  exact z
theorem bit26 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 67108864 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t45)) (combine add (t.t46) (t.t49)))) (t.t53))
  exact together add (a := 67108864) (b := 64) z
theorem bit27 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 134217728 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t17) (t.t19)) (combine add (t.t46) (t.t47)))) (combine add (t.t49) (t.t53)))
  exact together add (a := 134217728) (b := 64) z
theorem bit28 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 268435456 = f 64 := by
  have z := (combine add (combine add (combine add (t.t21) (t.t23)) (combine add (t.t42) (t.t46))) (t.t53))
  exact together add (a := 268435456) (b := 64) z
theorem bit29 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 536870912 = false := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t18) (t.t19)) (combine add (t.t21) (t.t23)))) (combine add (combine add (t.t43) (t.t47)) (t.t49)))
  exact z
theorem bit30 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 1073741824 = f 64 := by
  have z := (t.t53)
  exact together add (a := 1073741824) (b := 64) z
theorem bit31 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 2147483648 = false := by
  have z := (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (t.t49))
  exact z
theorem bit32 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 4294967296 = false := by
  have z := (combine add (combine add (t.t21) (t.t22)) (combine add (t.t44) (t.t46)))
  exact z
theorem bit33 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 8589934592 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t20)) (combine add (t.t21) (t.t22)))) (combine add (combine add (t.t45) (t.t46)) (combine add (t.t49) (t.t53))))
  exact together add (a := 8589934592) (b := 64) z
theorem bit34 {f : Mask → Bool} (t : Tests f) : f 17179869184 = false := by
  have z := (t.t27)
  exact z
theorem bit35 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 34359738368 = false := by
  have z := (combine add (t.t24) (t.t27))
  exact z
theorem bit36 {f : Mask → Bool} (t : Tests f) : f 68719476736 = false := by
  have z := (t.t28)
  exact z
theorem bit37 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 137438953472 = false := by
  have z := (combine add (t.t25) (t.t28))
  exact z
theorem bit38 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 274877906944 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t29)) (combine add (t.t46) (t.t47)))) (combine add (t.t49) (t.t53)))
  exact together add (a := 274877906944) (b := 64) z
theorem bit39 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 549755813888 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t26)) (combine add (t.t29) (t.t46)))) (combine add (combine add (t.t47) (t.t49)) (t.t53)))
  exact together add (a := 549755813888) (b := 64) z
theorem bit40 {f : Mask → Bool} (t : Tests f) : f 1099511627776 = false := by
  have z := (t.t32)
  exact z
theorem bit41 {f : Mask → Bool} (t : Tests f) : f 2199023255552 = false := by
  have z := (t.t51)
  exact z
theorem bit42 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 4398046511104 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t37)) (combine add (t.t38) (t.t49)))) (combine add (t.t51) (t.t53)))
  exact together add (a := 4398046511104) (b := 64) z
theorem bit43 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 8796093022208 = false := by
  have z := (combine add (t.t50) (t.t51))
  exact z
theorem bit44 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 17592186044416 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t40)) (combine add (t.t41) (t.t44)))) (combine add (combine add (combine add (t.t45) (t.t49)) (combine add (t.t50) (t.t51))) (t.t53)))
  exact together add (a := 17592186044416) (b := 64) z
theorem bit45 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 35184372088832 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t32)) (combine add (t.t34) (t.t42)))) (combine add (combine add (combine add (t.t43) (t.t46)) (combine add (t.t47) (t.t49))) (combine add (t.t51) (t.t53))))
  exact together add (a := 35184372088832) (b := 64) z
theorem bit46 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 70368744177664 = false := by
  have z := (combine add (combine add (combine add (combine add (t.t30) (t.t32)) (combine add (t.t34) (t.t37))) (combine add (combine add (t.t38) (t.t42)) (combine add (t.t43) (t.t46)))) (combine add (t.t47) (t.t51)))
  exact z
theorem bit47 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 140737488355328 = false := by
  have z := (combine add (combine add (t.t32) (t.t33)) (combine add (t.t50) (t.t51)))
  exact z
theorem bit48 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 281474976710656 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t31)) (combine add (t.t32) (t.t33)))) (combine add (combine add (combine add (t.t40) (t.t41)) (combine add (t.t44) (t.t45))) (combine add (combine add (t.t49) (t.t50)) (combine add (t.t51) (t.t53)))))
  exact together add (a := 281474976710656) (b := 64) z
theorem bit49 {f : Mask → Bool} (t : Tests f) : f 562949953421312 = false := by
  have z := (t.t37)
  exact z
theorem bit50 {f : Mask → Bool} (t : Tests f) : f 1125899906842624 = false := by
  have z := (t.t52)
  exact z
theorem bit51 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 2251799813685248 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t39)) (combine add (t.t41) (t.t44)))) (combine add (combine add (t.t45) (t.t49)) (combine add (t.t52) (t.t53))))
  exact together add (a := 2251799813685248) (b := 64) z
theorem bit52 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 4503599627370496 = false := by
  have z := (combine add (combine add (t.t36) (t.t37)) (t.t52))
  exact z
theorem bit53 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 9007199254740992 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t35)) (combine add (t.t36) (t.t37)))) (combine add (combine add (combine add (t.t39) (t.t41)) (combine add (t.t44) (t.t45))) (combine add (combine add (t.t49) (t.t52)) (t.t53))))
  exact together add (a := 9007199254740992) (b := 64) z
theorem bit54 {f : Mask → Bool} (add : Linear f) (t : Tests f) : f 18014398509481984 = f 64 := by
  have z := (combine add (combine add (combine add (combine add (t.t9) (t.t12)) (combine add (t.t14) (t.t15))) (combine add (combine add (t.t19) (t.t41)) (combine add (t.t44) (t.t45)))) (combine add (t.t49) (t.t53)))
  exact together add (a := 18014398509481984) (b := 64) z
end Local
-- Audit
#print axioms WitnessLaw.binary
#print axioms WitnessLaw.col
#print axioms WitnessLaw.cancel
#print axioms WitnessLaw.inside
#print axioms WitnessLaw.cube
#print axioms WitnessLaw.reduceCube
#print axioms WitnessLaw.conservation
#print axioms WitnessLaw.neutral
#print axioms WitnessLaw.balance
#print axioms WitnessLaw.orbitBias
#print axioms WitnessLaw.unprivileged
#print axioms WitnessLaw.minimal
#print axioms Local.common
#print axioms Local.transfer
#print axioms Local.combine
#print axioms Local.together
#print axioms Local.bit0
#print axioms Local.bit1
#print axioms Local.bit2
#print axioms Local.bit3
#print axioms Local.bit4
#print axioms Local.bit5
#print axioms Local.bit7
#print axioms Local.bit8
#print axioms Local.bit9
#print axioms Local.bit10
#print axioms Local.bit11
#print axioms Local.bit12
#print axioms Local.bit13
#print axioms Local.bit14
#print axioms Local.bit15
#print axioms Local.bit16
#print axioms Local.bit17
#print axioms Local.bit18
#print axioms Local.bit19
#print axioms Local.bit20
#print axioms Local.bit21
#print axioms Local.bit22
#print axioms Local.bit23
#print axioms Local.bit24
#print axioms Local.bit25
#print axioms Local.bit26
#print axioms Local.bit27
#print axioms Local.bit28
#print axioms Local.bit29
#print axioms Local.bit30
#print axioms Local.bit31
#print axioms Local.bit32
#print axioms Local.bit33
#print axioms Local.bit34
#print axioms Local.bit35
#print axioms Local.bit36
#print axioms Local.bit37
#print axioms Local.bit38
#print axioms Local.bit39
#print axioms Local.bit40
#print axioms Local.bit41
#print axioms Local.bit42
#print axioms Local.bit43
#print axioms Local.bit44
#print axioms Local.bit45
#print axioms Local.bit46
#print axioms Local.bit47
#print axioms Local.bit48
#print axioms Local.bit49
#print axioms Local.bit50
#print axioms Local.bit51
#print axioms Local.bit52
#print axioms Local.bit53
#print axioms Local.bit54
