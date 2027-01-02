import Threshold
import Obelisk.Recovery

/-! An arbitrary common Boolean decoder of the energy gap, with one active
comparison, must act as a signed threshold on every attainable input. -/
namespace GravityIdentity
noncomputable section
set_option maxHeartbeats 1000000

def decodes (F : ℝ → Prop) (p q a b : ℝ) :=
  ∀ x y : ℝ, x^2+y^2 = 1 → (F (p*x+q*y) ↔ 1 ≤ a*x+b*y)

def hits (a b : ℝ) := ∃ x y : ℝ, x^2+y^2 = 1 ∧ 1 ≤ a*x+b*y

theorem parallel {F : ℝ → Prop} {p q a b : ℝ} (h : decodes F p q a b)
    (hit : hits a b) : ∃ k : ℝ, k ≠ 0 ∧ a = k*p ∧ b = k*q := by
  obtain ⟨x,y,u,v⟩ := hit
  have n : 1 ≤ a^2+b^2 := by
    have w : a^2+b^2 = (a*x+b*y)^2 + (a*y-b*x)^2 := by
      linear_combination -(a^2+b^2)*u
    rw [w]
    nlinarith [sq_nonneg (a*y-b*x)]
  have ne : p^2+q^2 ≠ 0 := by
    intro z
    have hp : p = 0 := by nlinarith [sq_nonneg q]
    have hq : q = 0 := by nlinarith [sq_nonneg p]
    have t := (h x y u).mpr v
    have w := h (-x) (-y) (by rw [neg_sq,neg_sq,u])
    rw [hp,hq] at w t
    simp only [zero_mul] at w t
    linarith [w.mp t]
  let k := (a*p+b*q)/(p^2+q^2)
  have eq : sameBits a b (2*k*p-a) (2*k*q-b) := by
    intro i j r
    let t := (p*i+q*j)/(p^2+q^2)
    have st : t*(p^2+q^2) = p*i+q*j := div_mul_cancel₀ _ ne
    have rr : (2*t*p-i)^2 + (2*t*q-j)^2 = 1 := by linear_combination 4*t*st + r
    have ep : p*(2*t*p-i)+q*(2*t*q-j) = p*i+q*j := by linear_combination 2*st
    have el : a*(2*t*p-i)+b*(2*t*q-j) = (2*k*p-a)*i+(2*k*q-b)*j := by
      unfold k t
      ring
    have w := h _ _ rr
    rw [ep,el] at w
    exact (h i j r).symm.trans w
  obtain ⟨e,f⟩ := active eq n
  have g : a = k*p := by linarith
  have l : b = k*q := by linarith
  refine ⟨k,?_,g,l⟩
  intro z
  rw [g,l,z] at n
  norm_num at n

theorem segment {p q x y t : ℝ} (u : x^2+y^2 = 1) (v : |t| ≤ |p*x+q*y|)
    (nz : p*x+q*y ≠ 0) :
    ∃ i j : ℝ, i^2+j^2 = 1 ∧ p*i+q*j = t := by
  have w : p^2+q^2 = (p*x+q*y)^2+(p*y-q*x)^2 := by
    linear_combination -(p^2+q^2)*u
  have ne : p^2+q^2 ≠ 0 := by rw [w]; positivity
  have le : t^2 ≤ p^2+q^2 := by
    rw [w]
    exact le_add_of_le_of_nonneg (sq_le_sq.mpr v) (sq_nonneg _)
  let s := Real.sqrt (p^2+q^2-t^2)
  have hs : s^2 = p^2+q^2-t^2 := Real.sq_sqrt (by linarith)
  refine ⟨(t*p-s*q)/(p^2+q^2),(t*q+s*p)/(p^2+q^2),?_,?_⟩
  · rw [div_pow,div_pow,← add_div,div_eq_iff (pow_ne_zero _ ne)]
    linear_combination (p^2+q^2)*hs
  · rw [← mul_div_assoc,← mul_div_assoc,← add_div,div_eq_iff ne]
    ring

def calibrates (F : ℝ → Prop) (k : ℝ) :=
  k ≠ 0 ∧ ∀ t : ℝ, |k*t| ≤ 1 → (F t ↔ 1 ≤ k*t)

theorem cutoff {F : ℝ → Prop} {k : ℝ} (h : calibrates F k) : F k⁻¹ := by
  have ne := h.1
  apply (h.2 _ (by rw [mul_inv_cancel₀ ne,abs_one])).mpr
  rw [mul_inv_cancel₀ ne]

theorem dominates {F : ℝ → Prop} {k l : ℝ} (h : calibrates F k) (g : calibrates F l)
    (le : |l| ≤ |k|) : k = l := by
  have b : |l*k⁻¹| ≤ 1 := by
    rw [abs_mul,abs_inv,← div_eq_mul_inv,div_le_iff₀ (abs_pos.mpr h.1),one_mul]
    exact le
  have eq := le_antisymm (le_trans (le_abs_self _) b) ((g.2 _ b).mp (cutoff h))
  exact (mul_right_cancel₀ (inv_ne_zero h.1)) ((mul_inv_cancel₀ h.1).trans eq.symm)

theorem uniqueGain {F : ℝ → Prop} {k l : ℝ} (h : calibrates F k)
    (g : calibrates F l) : k = l := by
  rcases le_total |l| |k| with le|le
  · exact dominates h g le
  · exact (dominates g h le).symm

theorem findGain {F : ℝ → Prop} {p q a b : ℝ} (h : decodes F p q a b)
    (hit : hits a b) : ∃ k : ℝ, calibrates F k ∧ a = k*p ∧ b = k*q := by
  obtain ⟨k,ne,rfl,rfl⟩ := parallel h hit
  obtain ⟨x,y,u,v⟩ := hit
  rw [mul_assoc,mul_assoc,← mul_add] at v
  have nz : p*x+q*y ≠ 0 := by intro z; rw [z,mul_zero] at v; linarith
  refine ⟨k,⟨ne,?_⟩,rfl,rfl⟩
  intro t ht
  have cmp := ht.trans (v.trans (le_abs_self _))
  rw [abs_mul,abs_mul] at cmp
  obtain ⟨i,j,w,e⟩ := segment u ((mul_le_mul_iff_right₀ (abs_pos.mpr ne)).mp cmp) nz
  have hh := h i j w
  rw [mul_assoc,mul_assoc,← mul_add,e] at hh
  exact hh

theorem induced {F : ℝ → Prop} {p q a b k : ℝ} (c : calibrates F k)
    (h : decodes F p q a b) : sameBits a b (k*p) (k*q) := by
  by_cases hit : hits a b
  · obtain ⟨l,g,rfl,rfl⟩ := findGain h hit
    rw [uniqueGain c g]
    exact fun _ _ _ => Iff.rfl
  intro x y u
  constructor
  · intro w
    exact (hit ⟨x,y,u,w⟩).elim
  intro w
  rw [mul_assoc,mul_assoc,← mul_add] at w
  have nz : p*x+q*y ≠ 0 := by intro z; rw [z,mul_zero] at w; linarith
  have cmp : |k*k⁻¹| ≤ |k*(p*x+q*y)| := by
    rw [mul_inv_cancel₀ c.1,abs_one]
    exact w.trans (le_abs_self _)
  rw [abs_mul,abs_mul] at cmp
  obtain ⟨i,j,r,e⟩ := segment u ((mul_le_mul_iff_right₀ (abs_pos.mpr c.1)).mp cmp) nz
  exact (hit ⟨i,j,r,(h i j r).mp (by rw [e]; exact cutoff c)⟩).elim

#print axioms parallel
#print axioms findGain
#print axioms uniqueGain
#print axioms induced
end
end GravityIdentity

namespace GravityIdentity
noncomputable section
set_option maxHeartbeats 1200000

inductive Axis where
  | X | Y | Z

def pick (i : Axis) (neg : Bool) (h : Form) : Scan :=
  let a := match i with
    | .X => xy h
    | .Y => yz h
    | .Z => zx h
  if neg then reverse a else a

def scale (k : ℝ) (t : Form) : Form :=
  ⟨k*t.tt,k*t.tx,k*t.ty,k*t.tz,k*t.xx,k*t.yy,k*t.zz,k*t.xy,k*t.yz,k*t.zx⟩

structure Trial where
  i : Axis
  neg : Bool
  s : ℝ
  boost : 1 ≤ s
  x : ℝ
  y : ℝ
  circle : x^2+y^2 = 1

def gap (h : Form) (p : Trial) :=
  radial (pick p.i p.neg h) p.s * p.x + side (pick p.i p.neg h) p.s * p.y

theorem coeffScale (i : Axis) (n : Bool) (t : Form) (s k : ℝ) :
    radial (pick i n (scale k t)) s = k*radial (pick i n t) s ∧
    side (pick i n (scale k t)) s = k*side (pick i n t) s := by
  cases i <;> cases n <;>
    simp [pick,xy,yz,zx,plane,scale,radial,side,reverse] <;> constructor <;> ring

theorem gapScale (t : Form) (p : Trial) (k : ℝ) : gap (scale k t) p = k*gap t p := by
  obtain ⟨r,s⟩ := coeffScale p.i p.neg t p.s k
  unfold gap
  rw [r,s]
  ring

theorem gapShift (t : Form) (p : Trial) (c : ℝ) : gap (shift t c) p = gap t p := by
  have eq (i : Axis) (n : Bool) : pick i n (shift t c) = pick i n t := by
    cases i <;> cases n <;> simp [pick,xy,yz,zx,plane,shift,reverse]
  unfold gap
  rw [eq]

theorem allBits (h k : Form) (same : ∀ p : Trial, 1 ≤ gap h p ↔ 1 ≤ gap k p) :
    ∃ c : ℝ, h = shift k c := by
  apply (identity h k).mp
  have z (i : Axis) (n : Bool) : forward (pick i n h) (pick i n k) :=
    fun s hs x y u => same ⟨i,n,s,hs,x,y,u⟩
  exact ⟨⟨z .X false,z .X true⟩,⟨z .Y false,z .Y true⟩,⟨z .Z false,z .Z true⟩⟩

variable {E : Type}
def energy (T : E → Form) (p : E × Trial) := gap (T p.1) p.2
def bit (H : E → Form) (p : E × Trial) : Prop := 1 ≤ gap (H p.1) p.2

/-- Equal energy differences always give the same geometric bit.
One decoder across all events and all settings. -/
def sufficient (T H : E → Form) :=
  ∀ p q : E × Trial, energy T p = energy T q → bit H p = bit H q

theorem totalDecoder {T H : E → Form} (h : sufficient T H) :
    ∃ F : ℝ → Prop, ∀ p : E × Trial, F (energy T p) ↔ bit H p := by
  classical
  obtain ⟨f,hf⟩ := (Obelisk.recovery_iff_constant_on_fibres (energy T) (bit H)).mpr h
  refine ⟨fun r => if hr : ∃ p, energy T p = r then f ⟨r,hr⟩ else False,?_⟩
  intro p
  have he : ∃ q, energy T q = energy T p := ⟨p,rfl⟩
  simp only [dite_eq_left he,hf]

theorem field (T H : E → Form) :
    sufficient T H ↔ ∃ k : ℝ, ∀ e : E, ∃ c : ℝ, H e = shift (scale k (T e)) c := by
  constructor
  · intro h
    by_cases hit : ∃ p : E × Trial, bit H p
    · obtain ⟨F,good⟩ := totalDecoder h
      have circles (e : E) (i : Axis) (n : Bool) (s : ℝ) (hs : 1 ≤ s) :
          decodes F (radial (pick i n (T e)) s) (side (pick i n (T e)) s)
            (radial (pick i n (H e)) s) (side (pick i n (H e)) s) :=
        fun x y u => good (e,⟨i,n,s,hs,x,y,u⟩)
      obtain ⟨⟨e,p⟩,v⟩ := hit
      obtain ⟨k,g,_⟩ := findGain (circles e p.i p.neg p.s p.boost) ⟨p.x,p.y,p.circle,v⟩
      refine ⟨k,fun j => allBits _ _ ?_⟩
      intro t
      obtain ⟨a,b⟩ := coeffScale t.i t.neg (T j) t.s k
      unfold gap
      rw [a,b]
      exact induced g (circles j t.i t.neg t.s t.boost) _ _ t.circle
    · refine ⟨0,fun j => allBits _ _ ?_⟩
      intro t
      rw [gapScale,zero_mul]
      exact iff_of_false (fun v => hit ⟨(j,t),v⟩) (by norm_num)
  · rintro ⟨k,u⟩ p q eq
    have w (t : E × Trial) : bit H t = (1 ≤ k*energy T t) := by
      obtain ⟨c,hc⟩ := u t.1
      unfold bit energy
      rw [hc,gapShift,gapScale]
    rw [w,w,eq]

#print axioms totalDecoder
#print axioms field
end
end GravityIdentity
