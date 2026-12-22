import GeneralLocal
import Once

/-! The one-label test compares the same class of real readings for every
equivariant candidate, including singular competitors, before selection. -/
namespace Forcing.Reconstruction.Copies.General
noncomputable section
variable {T : Bag → Bag} {w : Bag → ℝ} {z : Bag}

theorem polynomial (h : Equivariant T) :
    ∃ n m : ℤ, ∀ v, T (T v) = n • T v + m • v := by
  obtain ⟨p,q,e,f,a,b,c,d⟩ := columns h
  let F : Bag →+ Bag := AddMonoidHom.mk' T h.add
  have row (v : Bag) : F v =
      ![p*v 0+e*(v 2+v 3),p*v 1+e*(v 2-v 3),q*v 2+f*(v 0+v 1),q*v 3+f*(v 0-v 1)] := by
    have dec : v = v 0 • isMark + v 1 • isntMark + v 2 • bothMark + v 3 • neitherMark := by
      funext i; fin_cases i <;> simp [isMark,isntMark,bothMark,neitherMark]
    conv_lhs => rw [dec,map_add,map_add,map_add,map_zsmul,map_zsmul,map_zsmul,map_zsmul]
    change v 0 • T isMark + v 1 • T isntMark + v 2 • T bothMark + v 3 • T neitherMark = _
    rw [a,b,c,d]
    funext i; fin_cases i <;> simp <;> ring
  refine ⟨p+q,2*e*f-p*q,fun v => ?_⟩
  change F (F v) = (p+q) • F v + (2*e*f-p*q) • v
  rw [row (F v),row v]
  funext i; fin_cases i <;> simp <;> ring

theorem transfer (h : Equivariant T) : Once T z w ↔ Local.Fits T z w := by
  apply iff_given_even h.add
  intro g
  apply symmetry_image h.add g
  obtain ⟨n,m,sq⟩ := polynomial h
  let F : Bag →+ Bag := AddMonoidHom.mk' T h.add
  have zero : T 0 = 0 := map_zero F
  have neg (a : Bag) : T (-a) = -T a := map_neg F _
  have diff (a b : Bag) : T (a-b) = T a - T b := map_sub F _ _
  by_cases m0 : m = 0
  · left
    have even (a : Bag) : w (-(T a)) = w (T a) := by
      have u := g 0 a
      have v := g 0 (-a)
      rw [neg] at v
      simp only [zero_add,zero_sub,neg_neg] at u v
      linarith
    have twice (a : Bag) : w (T (T a)) = 2*w (T a) - w 0 := by
      have d := g 0 0
      have u := g 0 (T a)
      simp only [zero,zero_add,add_zero,zero_sub,neg_zero,even] at u d
      linarith
    have project : Local.Fits T 0 (w ∘ T) := by
      intro a b
      simp only [Function.comp_apply,zero_add,h.add,diff]
      have t := g (T a) 0
      rw [zero,add_zero,sub_zero] at t
      rw [g (T a) (T b),twice a]
      linarith only [t]
    intro v
    by_contra ne
    have live : (w ∘ T) (T v) ≠ (w ∘ T) 0 := by
      simp only [Function.comp_apply,zero,twice]
      intro r; apply ne; linarith
    exact diagonal h project live n (by rw [sq,m0,zero_smul,add_zero])
  · right
    refine ⟨m,m0,fun v => ⟨T v - n • v,?_⟩⟩
    rw [diff,sq,show T (n • v) = n • T v from map_zsmul F n v]
    exact add_sub_cancel_left _ _

def Witness (T : Bag → Bag) (z v : Bag) : Prop :=
  ∃ w, Once T z w ∧ w v ≠ w 0

theorem witness_iff (h : Equivariant T) (z v : Bag) :
    Witness T z v ↔ RealAt T z v := by
  simp only [Witness,RealAt,transfer h]

theorem minimal_all :
    (Equivariant T ∧ (∀ z, z ≠ 0 → Witness T z (flipPair z)) ∧
      ∀ U, Equivariant U → (∀ z, z ≠ 0 → Witness U z (flipPair z)) → SupportLE T U) ↔
      T = H ∨ T = -H := by
  rw [← least_all]
  constructor <;> rintro ⟨h,a,b⟩ <;> refine ⟨h,?_,?_⟩
  · exact fun z nz => (witness_iff h _ _).mp (a z nz)
  · exact fun U e g => b U e fun z nz => (witness_iff e _ _).mpr (g z nz)
  · exact fun z nz => (witness_iff h _ _).mpr (a z nz)
  · exact fun U e g => b U e fun z nz => (witness_iff e _ _).mp (g z nz)

end
end Forcing.Reconstruction.Copies.General
#print axioms Forcing.Reconstruction.Copies.General.polynomial
#print axioms Forcing.Reconstruction.Copies.General.transfer
#print axioms Forcing.Reconstruction.Copies.General.minimal_all
