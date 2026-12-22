import Info
set_option autoImplicit false
noncomputable section
namespace Otherness.Canonical
open Otherness.Return Otherness.Info Module LinearMap
variable {W P T : Type} [AddCommGroup W] [Module F W]
    [AddCommGroup P] [Module F P] [AddCommGroup T] [Module F T]

theorem testCriterion (g : W →ₗ[F] P) (t : W →ₗ[F] T) :
    Rec (fun x => (g x, t x)) id ↔ Function.Injective (t.domRestrict g.ker) := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h a b e
    exact Subtype.ext (h a.val b.val (Prod.ext
      ((mem_ker.mp a.property).trans (mem_ker.mp b.property).symm) e))
  intro h x y e
  have a : x-y ∈ g.ker := by
    rw [mem_ker, map_sub, show g x = g y from congrArg Prod.fst e,sub_self]
  have b : t (x-y) = 0 := by
    rw [map_sub, show t x = t y from congrArg Prod.snd e,sub_self]
  have c : (⟨x-y,a⟩ : g.ker) = 0 := h (by
    change t (x-y) = t 0
    rw [b,map_zero])
  exact sub_eq_zero.mp (congrArg Subtype.val c)

theorem cost [FiniteDimensional F T] (g : W →ₗ[F] P) (t : W →ₗ[F] T)
    (d : Rec (fun x => (g x, t x)) id) : finrank F g.ker ≤ finrank F T := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres] at d
  apply LinearMap.finrank_le_finrank_of_injective (f := t.domRestrict g.ker)
  intro x y e
  exact Subtype.ext (d x.val y.val (Prod.ext
    ((mem_ker.mp x.property).trans (mem_ker.mp y.property).symm) e))

theorem blind {Y : Type} (g : W →ₗ[F] P) (t : P → Y) (z : W)
    (hz : g z = 0) (nz : z ≠ 0) : ¬ Rec (fun x => (g x,t (g x))) id := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact nz (h z 0 (by simp [hz]))

theorem quotientCost [FiniteDimensional F W] [FiniteDimensional F P]
    [FiniteDimensional F T] (i : W →ₗ[F] P) (inj : Function.Injective i)
    (p : P →ₗ[F] T) (onto : Function.Surjective p) (zero : ∀ w, p (i w) = 0) :
    finrank F W + finrank F T ≤ finrank F P ∧
    (finrank F W + finrank F T = finrank F P ↔ i.range = p.ker) := by
  have s : i.range ≤ p.ker := by
    rintro _ ⟨x,rfl⟩
    exact mem_ker.mpr (zero x)
  have r := p.finrank_range_add_finrank_ker
  rw [range_eq_top.mpr onto,finrank_top] at r
  have b := i.finrank_range_add_finrank_ker
  rw [ker_eq_bot.mpr inj,finrank_bot,add_zero] at b
  have le := Submodule.finrank_mono s
  refine ⟨by omega, ?_⟩
  constructor
  · intro e
    exact Submodule.eq_of_le_of_finrank_le s (by omega)
  intro e
  rw [e] at b
  omega

theorem noFixedProbe (z x : W) (nz : z ≠ 0) (pair : W → F)
    (seen : pair x = 1) : x + pair x • z ≠ x := by
  rw [seen,one_smul]
  exact fun e => nz (add_eq_left.mp e)

theorem noComplement (A : Submodule F W) (z x : W) (outside : z ∉ A)
    (inA : x ∈ A) (stable : x+z ∈ A) : False := by
  have e := A.sub_mem stable inA
  rw [add_sub_cancel_left] at e
  exact outside e

omit [Module F W] [Module F P] [Module F T] in
theorem splitPair (B : W → W → F) (D : P → T → F)
    (b0 : ∀ x, B x 0 = 0) (d0 : ∀ t, D 0 t = 0) (d1 : ∀ p, D p 0 = 0)
    (b : ∀ x, (∀ y, B x y = 0) → x = 0)
    (l : ∀ p, (∀ t, D p t = 0) → p = 0) (r : ∀ t, (∀ p, D p t = 0) → t = 0)
    (x : W) (p : P) (t : T)
    (h : ∀ y q u, B x y + D p u + D q t = 0) : x = 0 ∧ p = 0 ∧ t = 0 := by
  exact ⟨b x (fun y => by simpa [d0,d1] using h y 0 0),
    l p (fun u => by simpa [b0,d0] using h 0 0 u),
    r t (fun q => by simpa [b0,d1] using h 0 q 0)⟩

theorem invariantRefinementImpossible (c : F)
    (orthogonal : c = c+c+0) (positive : c = c+c+1) : False := by
  have e : (0 : F) = 1 := add_left_cancel (orthogonal.symm.trans positive)
  exact zero_ne_one e

omit [Module F W] in
theorem commuteImpossible (r s a b : W) (ne : r ≠ s)
    (eqn : a+b+r = b+a+s) : False := by
  rw [add_comm b a] at eqn
  exact ne (add_left_cancel eqn)

theorem shearPreserves (B : W →ₗ[F] W →ₗ[F] F)
    (sym : ∀ x y, B x y = B y x) (alt : ∀ x, B x x = 0) (z x y : W) :
    B (x + B x z • z) (y + B y z • z) = B x y := by
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, alt, mul_zero,
    add_zero, sym z y]
  have two : (2 : F) = 0 := by decide
  rw [add_assoc, mul_comm (B y z), ← two_mul,two,zero_mul,add_zero]

omit [Module F W] in
theorem noNaturalScalar (B : W → W → F) (q : W → F)
    (lift : ∀ u v, q (u+v) = q u + q v + B u v)
    (inv : ∀ x y : W, x ≠ 0 → y ≠ 0 → q x = q y)
    (a b c : W) (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (ab : a+b ≠ 0) (ac : a+c ≠ 0) (o : B a b = 0) (p : B a c = 1) : False := by
  apply invariantRefinementImpossible (q a)
  · simpa only [inv (a+b) a ab ha,inv b a hb ha,o] using lift a b
  · simpa only [inv (a+c) a ac ha,inv c a hc ha,p] using lift a c

omit [Module F W] in
theorem noCommutingLifts (f g : W →+ W) (x y a b r : W)
    (fx : f x = x+a) (gx : g x = x+y+b) (fy : f y = y+r)
    (fb : f b = b) (ga : g a = a) (nr : r ≠ 0)
    (comm : f (g x) = g (f x)) : False := by
  rw [gx,fx,map_add,map_add,map_add,fx,fy,fb,gx,ga] at comm
  apply nr
  exact add_left_cancel (a := x+y+b+a) (by
    rw [add_zero]
    exact Eq.trans (by ac_rfl) comm)
end Otherness.Canonical
