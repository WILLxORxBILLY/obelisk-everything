import Decoder

/-! The Five-Circle Theorem. The count is available to the decoder.
It is the means that are summed, before the threshold is applied. -/
namespace GravityIdentity.Five
noncomputable section
set_option maxHeartbeats 1300000

variable {J : Type}

def batches (p q a b : J → ℝ) : Prop :=
  ∀ n : ℕ, ∃ F : ℝ → Prop, ∀ j, decodes F (n*p j) (n*q j) (n*a j) (n*b j)

theorem vanishes (x : ℝ) (m : ℕ) (h : ∀ n : ℕ, m ≤ n → |(n : ℝ)*x| ≤ 2) : x = 0 := by
  by_contra ne
  obtain ⟨n,hn⟩ := exists_nat_gt (2 / |x|)
  have w := h (m+n) (by omega)
  rw [abs_mul,abs_of_nonneg (by positivity : (0:ℝ) ≤ ↑(m+n : ℕ))] at w
  push_cast at w
  have e := (div_lt_iff₀ (abs_pos.mpr ne)).mp hn
  linarith [mul_nonneg (by positivity : (0:ℝ) ≤ m) (abs_nonneg x)]

theorem louder {a b : ℝ} {n m : ℕ} (le : n ≤ m)
    (h : hits (n*a) (n*b)) : hits (m*a) (m*b) := by
  obtain ⟨x,y,u,v⟩ := h
  refine ⟨x,y,u,?_⟩
  rw [mul_assoc,mul_assoc,← mul_add] at v ⊢
  have w : 0 ≤ a*x+b*y := by
    by_contra! z
    linarith [mul_nonpos_of_nonneg_of_nonpos (by positivity : (0:ℝ) ≤ n) z.le]
  exact v.trans (mul_le_mul_of_nonneg_right (by exact_mod_cast le) w)

theorem batchLaw (p q a b : J → ℝ) :
    batches p q a b ↔ ∃ k : ℝ, ∀ j, a j = k*p j ∧ b j = k*q j := by
  constructor
  · intro hyp
    have unify (k : ℝ) (m : ℕ)
        (h : ∀ n : ℕ, m ≤ n → ∀ j, sameBits (n*a j) (n*b j) (k*(n*p j)) (k*(n*q j))) :
        ∀ j, a j = k*p j ∧ b j = k*q j := by
      intro j
      constructor
      · apply sub_eq_zero.mp
        apply vanishes _ m
        intro n le
        rw [mul_sub,mul_left_comm _ k]
        exact (bounded (h n le j)).1
      · apply sub_eq_zero.mp
        apply vanishes _ m
        intro n le
        rw [mul_sub,mul_left_comm _ k]
        exact (bounded (h n le j)).2
    by_cases anyHit : ∃ (m : ℕ) (i : J), hits (m*a i) (m*b i)
    · obtain ⟨m,i,hit⟩ := anyHit
      obtain ⟨F,hf⟩ := hyp m
      obtain ⟨k,_,e,f⟩ := findGain (hf i) hit
      refine ⟨k,unify k m ?_⟩
      intro n le j
      obtain ⟨G,hg⟩ := hyp n
      obtain ⟨l,cal,r,s⟩ := findGain (hg i) (louder le hit)
      have mn : m ≠ 0 := by
        rintro rfl
        obtain ⟨x,y,_,v⟩ := hit
        norm_num at v
      have nz : (n : ℝ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
      have r1 : a i = l*p i := mul_left_cancel₀ nz (by rw [r]; ring)
      have r2 : b i = l*q i := mul_left_cancel₀ nz (by rw [s]; ring)
      have eq : l = k := by
        by_contra w
        rw [r1] at e
        rw [r2] at f
        have pz : (m : ℝ)*p i = 0 :=
          (mul_eq_zero.mp (show (l-k)*(m*p i) = 0 by linarith)).resolve_left (sub_ne_zero.mpr w)
        have qz : (m : ℝ)*q i = 0 :=
          (mul_eq_zero.mp (show (l-k)*(m*q i) = 0 by linarith)).resolve_left (sub_ne_zero.mpr w)
        obtain ⟨x,y,_,v⟩ := hit
        rw [r1,r2,e,f,pz,qz] at v
        norm_num at v
      rw [← eq]
      exact induced cal (hg j)
    · refine ⟨0,unify 0 0 ?_⟩
      intro n _ j x y u
      rw [zero_mul,zero_mul,zero_mul,zero_mul,add_zero]
      exact iff_of_false (fun v => anyHit ⟨n,j,x,y,u,v⟩) (by norm_num)
  · rintro ⟨k,hk⟩ n
    refine ⟨fun t => 1 ≤ k*t,?_⟩
    intro j x y _
    rw [(hk j).1,(hk j).2]
    ring_nf

#print axioms batchLaw
end
end GravityIdentity.Five

namespace GravityIdentity.Five
noncomputable section
set_option maxHeartbeats 1300000

/-- The entries of each Form now use the four timelike observers as basis.
Their Minkowski Gram matrix has diagonal -1, off diagonal -5. -/
inductive Circle where
  | ABC | ABD | BAC | CAD | DAB

def pair (h : Form) : Circle → ℝ × ℝ
  | .ABC => (h.tx - 5*h.tt, h.ty - 5*h.tt)
  | .ABD => (h.tx - 5*h.tt, h.tz - 5*h.tt)
  | .BAC => (h.tx - 5*h.xx, h.xy - 5*h.xx)
  | .CAD => (h.ty - 5*h.yy, h.yz - 5*h.yy)
  | .DAB => (h.tz - 5*h.zz, h.zx - 5*h.zz)

def fstGap (h : Form) (i : Circle) := (pair h i).1
def sndGap (h : Form) (i : Circle) :=
  (6*(pair h i).2 - 5*(pair h i).1) / Real.sqrt 11

/-- Add c times the negative of the metric in this basis. -/
def drift (h : Form) (c : ℝ) : Form :=
  ⟨h.tt+c,h.tx+5*c,h.ty+5*c,h.tz+5*c,h.xx+c,h.yy+c,h.zz+c,h.xy+5*c,h.yz+5*c,h.zx+5*c⟩

theorem unpack (u v : Form) (i : Circle) (k : ℝ) :
    fstGap u i = k*fstGap v i ∧ sndGap u i = k*sndGap v i ↔
    (pair u i).1 = k*(pair v i).1 ∧ (pair u i).2 = k*(pair v i).2 := by
  unfold fstGap sndGap
  rw [← mul_div_assoc, div_left_inj₀ (by positivity : Real.sqrt 11 ≠ 0)]
  constructor <;> rintro ⟨a,b⟩ <;> exact ⟨a,by linarith⟩

theorem tetrahedron (u v : Form) (k : ℝ) :
    (∀ i, fstGap u i = k*fstGap v i ∧ sndGap u i = k*sndGap v i) ↔
    ∃ c, u = drift (scale k v) c := by
  simp only [unpack]
  constructor
  · intro h
    obtain ⟨a,b⟩ := h .ABC
    obtain ⟨_,d⟩ := h .ABD
    obtain ⟨e,f⟩ := h .BAC
    obtain ⟨g,j⟩ := h .CAD
    obtain ⟨l,m⟩ := h .DAB
    refine ⟨u.tt - k*v.tt,?_⟩
    cases u
    simp only [pair,drift,scale,Form.mk.injEq] at *
    repeat' first | constructor | linarith
  · rintro ⟨c,rfl⟩ i
    cases i <;> simp only [pair,drift,scale] <;> constructor <;> ring

theorem fiveCircles {E : Type} (T H : E → Form) :
    batches (fun j : E × Circle => fstGap (T j.1) j.2)
      (fun j => sndGap (T j.1) j.2) (fun j => fstGap (H j.1) j.2)
      (fun j => sndGap (H j.1) j.2) ↔
    ∃ k : ℝ, ∀ e : E, ∃ c, H e = drift (scale k (T e)) c := by
  rw [batchLaw]
  constructor
  · rintro ⟨k,h⟩
    exact ⟨k,fun e => (tetrahedron _ _ _).mp (fun i => h (e,i))⟩
  · rintro ⟨k,h⟩
    exact ⟨k, fun j => (tetrahedron _ _ _).mpr (h j.1) j.2⟩

#print axioms tetrahedron
#print axioms fiveCircles
end
end GravityIdentity.Five
