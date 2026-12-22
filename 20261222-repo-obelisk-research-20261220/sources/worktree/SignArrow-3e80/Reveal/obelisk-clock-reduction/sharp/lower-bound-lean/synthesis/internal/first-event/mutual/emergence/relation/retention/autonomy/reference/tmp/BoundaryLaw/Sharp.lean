namespace FourPorts
open RationalPorts Obelisk.One Coordinates TripleLoss OrbitLoss Correlation
noncomputable section

def ratio (a b c d : Pt) (k : ℚ) :=
  det a c * det b d = k * (det a d * det b c)
theorem shift (t : ℚ) (a b c d : Pt) (k : ℚ) :
    ratio (tr t a) (tr t b) (tr t c) (tr t d) k ↔ ratio a b c d k := by
  have eq (x y : Pt) : det (tr t x) (tr t y) = det x y := by
    cases x <;> cases y <;> simp [tr,det]
  simp only [ratio,eq]
theorem invert (a b c d : Pt) (k : ℚ) :
    ratio (inversion a) (inversion b) (inversion c) (inversion d) k ↔ ratio a b c d k := by
  have E (x y z w : Pt) :
      det (inversion x) (inversion z) * det (inversion y) (inversion w) *
      (scale x * scale y * scale z * scale w) = det x z * det y w := by
    calc
      _ = (det (inversion x) (inversion z) * (scale x * scale z)) *
          (det (inversion y) (inversion w) * (scale y * scale w)) := by ring
      _ = _ := by rw [flipDet,flipDet,neg_mul_neg]
  have e := E a b d c
  rw [show scale a * scale b * scale d * scale c =
      scale a * scale b * scale c * scale d by ring] at e
  have h : scale a * scale b * scale c * scale d ≠ 0 := by simp [nz]
  unfold ratio
  rw [← mul_left_inj' h,E,mul_assoc k,e]

theorem fromPole {b c d : Pt} (u : (none : Pt) ≠ b) (v : none ≠ c) (w : b ≠ c)
    (n : ℕ) (l : comparison op none b c d n) : ratio none b c d (n+2 : ℚ) := by
  obtain _|b := b
  · exact (u rfl).elim
  obtain _|c := c
  · exact (v rfl).elim
  have g : c-b ≠ 0 := sub_ne_zero.mpr (fun e => w (congrArg some e.symm))
  rw [← relational (natural (translated b))] at l
  apply (shift b _ _ _ _ _).mp
  simp only [tr,Equiv.coe_fn_mk,Option.map_none,Option.map_some,sub_self] at l ⊢
  unfold comparison far at l
  rw [Concrete.digits _ g] at l
  rw [← l]
  simp [ratio,det];ring
theorem fromTest {a b c d : Pt} (u : a ≠ b) (v : a ≠ c) (w : b ≠ c)
    (n : ℕ) (l : comparison op a b c d n) : ratio a b c d (n+2 : ℚ) := by
  cases a with
  | none => exact fromPole u v w n l
  | some a =>
    let f := (tr a).trans inversion
    have i : f (some a) = none := by simp [f,tr,inversion,RationalPorts.flip]
    have x := f.injective.ne u
    have y := f.injective.ne v
    rw [i] at x y
    rw [← relational (natural (compose (translated a) inverted))] at l
    change comparison op (f (some a)) (f b) (f c) (f d) n at l
    rw [i] at l
    have t := fromPole x y (f.injective.ne w) n l
    rw [← i] at t
    exact (shift a _ _ _ _ _).mp ((invert _ _ _ _ _).mp t)

def sample4 (q : ℚ) : Pairing Pt := ((none,some 0),(some 1,some q))
theorem options (q k : ℚ) (t : ReadOrder) (l :
    ratio (order (sample4 q) t).1.1 (order (sample4 q) t).1.2
    (order (sample4 q) t).2.1 (order (sample4 q) t).2.2 k) :
    q=k ∨ k*q=1 := by
  rcases t with ⟨a,b,c⟩
  cases a <;> cases b <;> cases c <;>
    simp [sample4,order,rev,ratio,det] at l <;> first | left;linarith | right;linarith
def response (n : ℕ) := spectrum op (fam op none (some 0) (some 1) n)
theorem spike8 (n k : ℕ) : response n k ↔ k = n := by
  constructor
  · rintro ⟨t,j⟩
    have hv : valid (fam op none (some 0) (some 1) n) :=
      Coordinates.disjoint sentence pre.1 pre.2.1 pre.2.2 n
    have v := permute hv t
    have u := fromTest v.1 v.2.1 v.2.2.1 k j
    have e : fam op none (some 0) (some 1) n = sample4 (n+2 : ℚ) := by
      simp [fam,sample4,far,Concrete.digits _ one_ne_zero]
    rw [e] at u
    rcases options _ _ _ u with eq|eq
    · exact_mod_cast (add_right_cancel eq).symm
    · have a : (0:ℚ) ≤ n := by exact_mod_cast Nat.zero_le n
      have b : (0:ℚ) ≤ k := by exact_mod_cast Nat.zero_le k
      nlinarith [mul_nonneg b a]
  · rintro rfl;exact contains _ _ _ _ _
theorem separates : Function.Injective response := by
  intro n m e
  have u := (spike8 n n).mpr rfl
  rw [e] at u
  exact (spike8 m n).mp u
theorem exactCost {I Y : Type} (f : I → ℕ) (j : Function.Injective f) (tag : I → Y) :
    Return.solve (fun i => (hand (f i),tag i)) (response ∘ f) ↔ Function.Injective tag := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun g i k e => j (separates (g i k (Prod.ext (flat _ _) e))),
    fun g _ _ e => congrArg _ (g (Prod.mk.inj e).2)⟩
end
end FourPorts
