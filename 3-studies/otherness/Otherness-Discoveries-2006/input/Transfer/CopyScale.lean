import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Group.Commute.Basic
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Ring.Int.Defs

/-!
Once signed integer copy scaling has been fixed, mere preservation
of equal answers under a common continuation forces answer addition.
The input group can be noncommutative. Its operation is written +.
-/
namespace Obelisk.Grouping.CopyScale

variable {G : Type*} [AddGroup G] {F : G → ℤ}

def Calibrated (F : G → ℤ) : Prop := ∀ (n : ℤ) x, F (n • x) = n * F x

def Stable (F : G → ℤ) : Prop := ∀ x y z, F x = F y → F (x + z) = F (y + z)

def Sums (F : G → ℤ) : Prop := ∀ x y, F (x + y) = F x + F y

section Derive
variable (copy : Calibrated F) (stable : Stable F)
include copy

theorem at_zero : F 0 = 0 := by
  simpa using copy 0 0

theorem reversed (x : G) : F (-x) = -F x := by
  simpa using copy (-1) x

include stable

theorem prepend (x y z : G) (xy : F x = F y) : F (z + x) = F (z + y) := by
  have neg : F (-x) = F (-y) := by rw [reversed copy,reversed copy,xy]
  have t := stable _ _ (-z) neg
  rw [← neg_add_rev,← neg_add_rev,reversed copy,reversed copy] at t
  exact neg_injective t

/-- Equality of responses does not require commutation of the input group. -/
theorem commute (x y : G) : F (x + y) = F (y + x) := by
  by_cases hx : F x = 0
  · have x0 := hx.trans (at_zero copy).symm
    simpa using (stable _ _ y x0).trans (by simpa using (prepend copy stable _ _ y x0).symm :
      F (0 + y) = F (y + x))
  have eq : F ((F x) • y) = F ((F y) • x) := by rw [copy,copy,Int.mul_comm]
  let conjugate : G →+ G := AddMonoidHom.mk' (fun z => x + z + -x)
    (fun a b => by simp only [add_assoc,neg_add_cancel_left])
  have fixed : conjugate ((F y) • x) = (F y) • x := by
    change x + (F y) • x + -x = _
    rw [((AddCommute.refl x).zsmul_right (F y)).eq,add_neg_cancel_right]
  have keep : F (conjugate y) = F y := by
    apply Int.eq_of_mul_eq_mul_left hx
    rw [← copy,← copy,← map_zsmul]
    calc
      F (conjugate ((F x) • y)) = F (conjugate ((F y) • x)) :=
        stable _ _ (-x) (prepend copy stable _ _ x eq)
      _ = F ((F x) • y) := by rw [fixed,eq]
  have t := stable _ _ x keep
  change F (x + y + -x + x) = _ at t
  rwa [neg_add_cancel_right] at t

theorem distribute_nat (x y : G) (k : ℕ) :
    F (k • (x + y)) = F (k • x + k • y) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [succ_nsmul,succ_nsmul' x,succ_nsmul y]
    calc
      F (k • (x + y) + (x + y)) = F (k • x + k • y + (x + y)) :=
        stable _ _ _ ih
      _ = F (x + (k • x + k • y) + y) := by
        rw [← add_assoc]
        exact stable _ _ _ (commute copy stable _ _)
      _ = F (x + k • x + (k • y + y)) := by simp only [add_assoc]

theorem distribute (x y : G) (k : ℤ) :
    F (k • (x + y)) = F (k • x + k • y) := by
  cases k with
  | ofNat k => simpa using distribute_nat copy stable x y k
  | negSucc k =>
    simp only [negSucc_zsmul]
    rw [reversed copy,distribute_nat copy stable,commute copy stable,
      ← reversed copy,neg_add_rev]

theorem additive : Sums F := by
  intro x y
  by_cases hx : F x = 0
  · have x0 := hx.trans (at_zero copy).symm
    rw [hx,zero_add,stable _ _ y x0,zero_add]
  have eq : F ((F x) • y) = F ((F y) • x) := by rw [copy,copy,Int.mul_comm]
  apply Int.eq_of_mul_eq_mul_left hx
  calc
    F x * F (x + y) = F ((F x) • x + (F x) • y) := by rw [← distribute copy stable,copy]
    _ = F ((F x) • x + (F y) • x) := prepend copy stable _ _ _ eq
    _ = F x * (F x + F y) := by rw [← add_zsmul,copy,Int.mul_comm]

end Derive

theorem iff_additive : Calibrated F ∧ Stable F ↔ Sums F := by
  constructor
  · exact fun ⟨scale,ok⟩ => additive scale ok
  intro h
  constructor
  · intro n x
    exact map_zsmul (AddMonoidHom.mk' F h) n x
  · intro x y z eq
    rw [h,h,eq]

/-- The two tests are independent for the two input positions.
Self-nullity can then be imposed separately. -/
theorem alternating (K : G → G → ℤ)
    (left : ∀ y, Calibrated (fun x => K x y) ∧ Stable (fun x => K x y))
    (right : ∀ x, Calibrated (K x) ∧ Stable (K x))
    (diag : ∀ x, K x x = 0) :
    (∀ y, Sums (fun x => K x y)) ∧ (∀ x, Sums (K x)) ∧
    ∀ x y, K x y = -K y x := by
  have L (a b c : G) : K (a + b) c = K a c + K b c := iff_additive.mp (left c) a b
  have R (a b c : G) : K a (b + c) = K a b + K a c := iff_additive.mp (right a) b c
  refine ⟨fun y a b => L a b y,R,fun x y => ?_⟩
  have zero := diag (x+y)
  rw [L,R,R,diag,diag,zero_add,add_zero] at zero
  exact eq_neg_of_add_eq_zero_left zero

/-- Nonnegative copies only. -/
def Copies (F : G → ℤ) : Prop := ∀ (n : ℕ) x, F ((n : ℤ) • x) = n * F x

/-- If there is any distinction, at least one nonzero contrast has
the calibrated opposite value on reversal. -/
def OneOpposite (F : G → ℤ) : Prop :=
  (∃ x, F x ≠ 0) → ∃ t, F t ≠ 0 ∧ F (-t) = -F t

section
variable (copies : Copies F) (stable : Stable F)
include copies stable

/-- A zero class disappears also as a suffix. Double the prefix identity
then remove the common last term. -/
theorem zero_suffix {h : G} (null : F h = F 0) (x : G) : F (x+h) = F x := by
  have erase (v : G) : F (h+v) = F v := by simpa using stable _ _ v null
  have double (v : G) : F (v+v) = 2 * F v := by simpa [two_zsmul] using copies 2 v
  have eq : F (h+x+(h+x)) = F (x+x) := by rw [double,double,erase]
  have short := stable _ _ (-x) eq
  simpa only [add_assoc,add_neg_cancel,add_zero,erase] using short

theorem reverse_stable {x y : G} (eq : F x = F y) : F (-x) = F (-y) := by
  have null : F (x + -y) = F 0 := by simpa using stable _ _ (-y) eq
  simpa using (zero_suffix copies stable null (-x)).symm

theorem orient (opp : OneOpposite F) : Calibrated F := by
  by_cases some : ∃ x, F x ≠ 0
  · obtain ⟨u,nu,ou⟩ := opp some
    obtain ⟨t,r,nr,rt,ot⟩ :
        ∃ t : G, ∃ r : ℕ, (r : ℤ) ≠ 0 ∧ F t = r ∧ F (-t) = -F t := by
      have pos := mt Int.natCast_eq_zero.mp (Int.natAbs_ne_zero.mpr nu)
      rcases Int.natAbs_eq (F u) with eq|eq
      · exact ⟨u,_,pos,eq,ou⟩
      · exact ⟨-u,_,pos,by rw [ou]; exact (congrArg Neg.neg eq).trans (neg_neg _),by rw [neg_neg,ou,neg_neg]⟩
    have ray (n : ℤ) : F (n • t) = n * F t := by
      rcases Int.natAbs_eq n with eq|eq
      · rw [eq,copies]
      · rw [eq,neg_zsmul,← zsmul_neg,copies,ot,Int.mul_neg,Int.neg_mul]
    have reversal (x : G) : F (-x) = -F x := by
      have aligned : F ((r : ℤ) • x) = F (F x • t) := by rw [copies,ray,rt,Int.mul_comm]
      have back := reverse_stable copies stable aligned
      rw [← zsmul_neg,← neg_zsmul,copies,ray,rt,Int.mul_comm (-F x)] at back
      exact Int.eq_of_mul_eq_mul_left nr back
    intro n x
    rcases Int.natAbs_eq n with eq|eq
    · rw [eq,copies]
    · rw [eq,neg_zsmul,reversal,copies,Int.neg_mul]
  · have trivialF (x : G) : F x = 0 := by_contra fun ne => some ⟨x,ne⟩
    intro n x
    simp [trivialF]

end

theorem sharper : Copies F ∧ Stable F ∧ OneOpposite F ↔ Sums F := by
  constructor
  · rintro ⟨cp,st,opp⟩
    exact additive (orient cp st opp) st
  · intro sum
    obtain ⟨cp,st⟩ := iff_additive.mpr sum
    refine ⟨fun n x => cp n x,st,?_⟩
    rintro ⟨x,nz⟩
    exact ⟨x,nz,reversed cp x⟩

end Obelisk.Grouping.CopyScale
#print axioms Obelisk.Grouping.CopyScale.prepend
#print axioms Obelisk.Grouping.CopyScale.commute
#print axioms Obelisk.Grouping.CopyScale.additive
#print axioms Obelisk.Grouping.CopyScale.iff_additive
#print axioms Obelisk.Grouping.CopyScale.alternating
#print axioms Obelisk.Grouping.CopyScale.zero_suffix
#print axioms Obelisk.Grouping.CopyScale.reverse_stable
#print axioms Obelisk.Grouping.CopyScale.orient
#print axioms Obelisk.Grouping.CopyScale.sharper
