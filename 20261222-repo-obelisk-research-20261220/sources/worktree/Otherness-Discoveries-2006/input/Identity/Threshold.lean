import Mathlib

/-!
One threshold on opposite boosts. Scalar normalizations (units of the
two thresholds) are absorbed into the forms. Signature (-,+,+,+).
-/
namespace GravityIdentity
noncomputable section

def sameBits (a b c d : ℝ) : Prop :=
  ∀ x y : ℝ, x^2 + y^2 = 1 → (1 ≤ a*x+b*y ↔ 1 ≤ c*x+d*y)

theorem symmBits {a b c d : ℝ} (h : sameBits a b c d) : sameBits c d a b :=
  fun x y hxy => (h x y hxy).symm

/-- Average the two points of the threshold chord. -/
theorem chord {a b c d : ℝ} (h : sameBits a b c d) (ha : 1 ≤ a^2+b^2) :
    a^2+b^2 ≤ a*c+b*d := by
  let r := a^2+b^2
  let s := Real.sqrt (r-1)
  have hr : 0 < r := by unfold r; linarith
  have hs : s^2 = a^2+b^2-1 := Real.sq_sqrt (by unfold r; linarith)
  have point (t : ℝ) (ht : t^2 = a^2+b^2-1) :
      r ≤ c*(a-t*b)+d*(b+t*a) := by
    have un : ((a-t*b)/r)^2 + ((b+t*a)/r)^2 = 1 := by
      rw [div_pow,div_pow,← add_div,div_eq_iff (pow_ne_zero _ hr.ne')]
      unfold r
      linear_combination (a^2+b^2)*ht
    have eq : 1 ≤ a*((a-t*b)/r)+b*((b+t*a)/r) := by
      rw [← mul_div_assoc,← mul_div_assoc,← add_div,le_div_iff₀ hr]
      unfold r
      linarith
    have hh := (h _ _ un).mp eq
    rw [← mul_div_assoc,← mul_div_assoc,← add_div,le_div_iff₀ hr,one_mul] at hh
    exact hh
  have p := point s hs
  have n := point (-s) (by rw [neg_sq,hs])
  unfold r at p n
  linarith

theorem active {a b c d : ℝ} (h : sameBits a b c d) (ha : 1 ≤ a^2+b^2) :
    a = c ∧ b = d := by
  have p := chord h ha
  have hc : 1 ≤ c^2+d^2 := by nlinarith [sq_nonneg (a-c),sq_nonneg (b-d)]
  have q := chord (symmBits h) hc
  have z : (a-c)^2 + (b-d)^2 ≤ 0 := by linarith
  constructor <;> nlinarith [sq_nonneg (a-c),sq_nonneg (b-d)]

theorem bounded {a b c d : ℝ} (h : sameBits a b c d) :
    |a-c| ≤ 2 ∧ |b-d| ≤ 2 := by
  by_cases ha : 1 ≤ a^2+b^2
  · obtain ⟨rfl,rfl⟩ := active h ha
    norm_num
  by_cases hc : 1 ≤ c^2+d^2
  · obtain ⟨rfl,rfl⟩ := active (symmBits h) hc
    norm_num
  push Not at ha hc
  have f (x y : ℝ) (p : x^2+y^2 < 1) : -1 < x ∧ x < 1 := by
    constructor <;> nlinarith [sq_nonneg y]
  have h1 := f _ _ ha
  have h2 := f b a (by linarith)
  have h3 := f _ _ hc
  have h4 := f d c (by linarith)
  rw [abs_le,abs_le]
  constructor <;> constructor <;> linarith

#print axioms active
#print axioms bounded
end
end GravityIdentity

namespace GravityIdentity
noncomputable section

/-- A discrepancy cannot stay bounded when the common boost increases. -/
theorem escape {a b : ℝ} {f : ℝ → ℝ}
    (growth : ∀ s : ℝ, 1 ≤ s → s ≤ f s)
    (bound : ∀ s : ℝ, 1 ≤ s → |f s * a - b / f s| ≤ 2) : a = 0 := by
  by_contra ne
  have pos := abs_pos.mpr ne
  let s := 1 + (2+|b|)/|a|
  have hs : 1 ≤ s := by unfold s; exact le_add_of_nonneg_right (by positivity)
  have hf := growth s hs
  have hp : 0 < f s := by linarith
  have h := bound s hs
  have h1 := abs_add_le (f s*a-b/f s) (b/f s)
  rw [sub_add_cancel,abs_mul,abs_of_pos hp,abs_div,abs_of_pos hp] at h1
  have h2 : |b| / f s ≤ |b| := div_le_self (abs_nonneg b) (by linarith)
  have h3 : s*|a| = |a|+ (2+|b|) := by
    unfold s
    rw [add_mul,one_mul,div_mul_cancel₀ _ pos.ne']
  linarith [mul_le_mul_of_nonneg_right hf pos.le]

/-- P,M are the two null diagonals. L,R are twice the two mixed terms. -/
structure Scan where
  p : ℝ
  m : ℝ
  l : ℝ
  r : ℝ

def radial (u : Scan) (s : ℝ) := s^2*u.p - u.m/s^2
def side (u : Scan) (s : ℝ) := s*u.l + u.r/s
def reverse (u : Scan) : Scan := ⟨u.m,u.p,u.r,u.l⟩
def forward (u v : Scan) : Prop :=
  ∀ s : ℝ, 1 ≤ s → sameBits (radial u s) (side u s) (radial v s) (side v s)
def agrees (u v : Scan) : Prop := forward u v ∧ forward (reverse u) (reverse v)

theorem recoverForward {u v : Scan} (h : forward u v) :
    u.p = v.p ∧ u.l = v.l := by
  constructor
  · apply sub_eq_zero.mp
    refine escape (b := u.m-v.m) (f := fun s => s^2) (fun s hs => by nlinarith) ?_
    intro s hs
    have z := (bounded (h s hs)).1
    unfold radial at z
    convert z using 2
    ring
  · apply sub_eq_zero.mp
    refine escape (b := v.r-u.r) (f := fun s => s) (fun _ _ => le_rfl) ?_
    intro s hs
    have z := (bounded (h s hs)).2
    unfold side at z
    convert z using 2
    ring

theorem recoverScan {u v : Scan} : agrees u v ↔ u = v := by
  constructor
  · rintro ⟨f,g⟩
    obtain ⟨p,l⟩ := recoverForward f
    obtain ⟨m,r⟩ := recoverForward g
    cases u
    cases v
    simp only [reverse] at p l m r
    exact Scan.mk.injEq .. |>.mpr ⟨p,m,l,r⟩
  · rintro rfl
    exact ⟨fun _ _ _ _ _ => Iff.rfl,fun _ _ _ _ _ => Iff.rfl⟩

structure Form where
  tt : ℝ
  tx : ℝ
  ty : ℝ
  tz : ℝ
  xx : ℝ
  yy : ℝ
  zz : ℝ
  xy : ℝ
  yz : ℝ
  zx : ℝ

def plane (t i ti tj ij : ℝ) : Scan :=
  ⟨t+i+2*ti,t+i-2*ti,2*(tj+ij),2*(tj-ij)⟩
def xy (h : Form) := plane h.tt h.xx h.tx h.ty h.xy
def yz (h : Form) := plane h.tt h.yy h.ty h.tz h.yz
def zx (h : Form) := plane h.tt h.zz h.tz h.tx h.zx

def comparisons (h k : Form) : Prop :=
  agrees (xy h) (xy k) ∧ agrees (yz h) (yz k) ∧ agrees (zx h) (zx k)

def shift (h : Form) (c : ℝ) : Form :=
  ⟨h.tt-c,h.tx,h.ty,h.tz,h.xx+c,h.yy+c,h.zz+c,h.xy,h.yz,h.zx⟩

set_option maxHeartbeats 1500000 in
theorem identity (h k : Form) :
    comparisons h k ↔ ∃ c : ℝ, h = shift k c := by
  simp only [comparisons,recoverScan,xy,yz,zx,plane,Scan.mk.injEq]
  constructor
  · rintro ⟨⟨a,b,d,e⟩,⟨f,g,i,j⟩,⟨l,m,n,o⟩⟩
    refine ⟨k.tt-h.tt,?_⟩
    cases h
    simp only [shift,Form.mk.injEq] at *
    repeat' first | constructor | linarith
  · rintro ⟨c,rfl⟩
    simp only [shift]
    repeat' first | constructor | ring1

/-- Evaluate the form on t e0 + i ea + j eb using the packed coefficients. -/
def value (t a b aa ab bb u v w : ℝ) :=
  t*u^2 + aa*v^2 + bb*w^2 + 2*(a*u*v+b*u*w+ab*v*w)

def pair (t a b aa ab bb c d s x y : ℝ) :=
  value t a b aa ab bb (c*((s+s⁻¹)/2)+d*x*((s-s⁻¹)/2))
    (c*((s-s⁻¹)/2)+d*x*((s+s⁻¹)/2)) (d*y)

theorem physical (t a b aa ab bb c d s x y : ℝ) :
    pair t a b aa ab bb c d s x y - pair t a b aa ab bb c (-d) s x y =
    c*d * (radial (plane t aa a b ab) s*x + side (plane t aa a b ab) s*y) := by
  unfold pair value radial side plane
  ring

theorem unit (c d s x y : ℝ) (boost : c^2-d^2 = 1) (circle : x^2+y^2 = 1)
    (nz : s ≠ 0) :
    -(c*((s+s⁻¹)/2)+d*x*((s-s⁻¹)/2))^2 +
    (c*((s-s⁻¹)/2)+d*x*((s+s⁻¹)/2))^2 + (d*y)^2 = -1 := by
  field_simp
  linear_combination -4*s^2*boost + 4*s^2*d^2*circle

#print axioms escape
#print axioms recoverScan
#print axioms identity
#print axioms physical
#print axioms unit
end
end GravityIdentity

namespace GravityIdentity
noncomputable section

/-- Only compare each binary reading to the one at (1,0).
No matching of bit names between instruments or circles. -/
def sameProfile (a b c d : ℝ) : Prop :=
  ∀ x y : ℝ, x^2+y^2 = 1 →
    ((1 ≤ a*x+b*y ↔ 1 ≤ a) ↔ (1 ≤ c*x+d*y ↔ 1 ≤ c))

theorem blankPair (a b : ℝ) :
    ∃ x y : ℝ, x^2 + y^2 = 1 ∧ a*x + b*y = 0 := by
  by_cases h : a^2+b^2 = 0
  · have z : a = 0 := by nlinarith [sq_nonneg b]
    exact ⟨1,0,by norm_num,by simp [z]⟩
  let r := Real.sqrt (a^2+b^2)
  have rr : r^2 = a^2+b^2 := Real.sq_sqrt (by positivity)
  refine ⟨b/r,-a/r,?_,by ring⟩
  rw [div_pow,div_pow,neg_sq,← add_div,rr,add_comm (b^2),div_self h]

theorem names (a b c d : ℝ) :
    sameProfile a b c d ↔ sameBits a b c d := by
  constructor
  · intro h
    obtain ⟨x,y,u,z⟩ := blankPair a b
    have e := h x y u
    have f := h (-x) (-y) (by rw [neg_sq,neg_sq,u])
    have n : ¬(1 ≤ a*x+b*y) := by linarith
    have m : ¬(1 ≤ a*(-x)+b*(-y)) := by linarith
    have k : ¬(1 ≤ c*x+d*y ∧ 1 ≤ c*(-x)+d*(-y)) := by
      rintro ⟨p,q⟩
      linarith
    have base : 1 ≤ a ↔ 1 ≤ c := by
      constructor
      · intro u1
        by_contra u2
        apply k
        constructor
        · by_contra np
          exact n ((e.mpr (iff_of_false np u2)).mpr u1)
        · by_contra nq
          exact m ((f.mpr (iff_of_false nq u2)).mpr u1)
      · intro u2
        by_contra u1
        exact k ⟨(e.mp (iff_of_false n u1)).mpr u2, (f.mp (iff_of_false m u1)).mpr u2⟩
    intro p q v
    have t := h p q v
    rw [base] at t
    by_cases hh : 1 ≤ c <;> simp only [hh,iff_true,iff_false,not_iff_not] at t <;> exact t
  · intro h x y u
    have eq := h 1 0 (by norm_num)
    simp only [mul_one,mul_zero,add_zero] at eq
    exact iff_congr (h x y u) eq

def profileForward (u v : Scan) : Prop :=
  ∀ s : ℝ, 1 ≤ s → sameProfile (radial u s) (side u s) (radial v s) (side v s)
def matched (u v : Scan) : Prop :=
  profileForward u v ∧ profileForward (reverse u) (reverse v)
def otherness (h k : Form) : Prop :=
  matched (xy h) (xy k) ∧ matched (yz h) (yz k) ∧ matched (zx h) (zx k)

theorem compact (h k : Form) :
    otherness h k ↔ ∃ c : ℝ, h = shift k c := by
  rw [← identity]
  simp only [otherness,matched,profileForward,names,comparisons,agrees,forward]

/-- Two endpoint boosts alone give a sharp bound for either coefficient
of a reciprocal pair, with a possible sign change in the second term. -/
theorem finiteRange (s p m : ℝ) (hs : 1 < s)
    (a : |s*p-m/s| ≤ 2) (b : |s*m-p/s| ≤ 2) :
    |p| ≤ 2/(s-1/s) := by
  have hp : 0 < s := by linarith
  have lt : 1/s < 1 := (div_lt_iff₀ hp).mpr (by linarith)
  have pos : 0 < s-1/s := by linarith
  have k : 0 < s+1/s := by positivity
  have key : (s-1/s)*(s+1/s)*p = s*(s*p-m/s)+(s*m-p/s)/s := by
    field_simp
    ring
  have t := abs_add_le (s*(s*p-m/s)) ((s*m-p/s)/s)
  rw [← key,abs_mul,abs_mul,abs_of_pos pos,abs_of_pos k,abs_mul,abs_of_pos hp,
    abs_div,abs_of_pos hp] at t
  apply (le_div_iff₀ pos).mpr
  apply (mul_le_mul_iff_left₀ k).mp
  calc
    _ = (s-1/s)*(s+1/s)*|p| := by ring
    _ ≤ _ := t
    _ ≤ s*2 + 2/s := add_le_add (mul_le_mul_of_nonneg_left a hp.le)
      (div_le_div_of_nonneg_right b hp.le)
    _ = _ := by ring

#print axioms names
#print axioms compact
#print axioms finiteRange
end
end GravityIdentity
