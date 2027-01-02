import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.LinearAlgebra.Prod
import Mathlib.LinearAlgebra.Finsupp.Defs

/-!
# A process whose second step loses a distinction

The final section starts with any plain self-map s and no additional structure.
It shows that order sensitivity of the two derived integer-linear actions is
equivalent to two histories agreeing after step two but differing after step one.

The one input in the language of modules is an endomorphism d with range d = ker d.
The associated graded object for 0 ≤ ker d ≤ V has two summands. The map from
the quotient to the kernel is an isomorphism, so its reverse needs no metric,
chosen basis, section of the quotient or splitting of V. All actions below are
on this associated graded object. The nonzero and torsion assumptions appear only
where we need to distinguish operators, since a sign vanishes in characteristic two.
-/

noncomputable section
namespace OneLaw.Graded

variable {R V : Type*} [Ring R] [AddCommGroup V] [Module R V]
variable (d : Module.End R V) (law : LinearMap.range d = LinearMap.ker d)

abbrev G := LinearMap.ker d × (V ⧸ LinearMap.ker d)

include law in
theorem square_zero : d ^ 2 = 0 := by
  apply LinearMap.ext
  intro v
  rw [pow_two, mul_apply_eq_comp, LinearMap.zero_apply, ← LinearMap.mem_ker, ← law]
  exact ⟨v, rfl⟩

include law in
theorem exists_nonzero [Nontrivial V] : ∃ x : LinearMap.ker d, x ≠ 0 := by
  obtain ⟨v, hv⟩ := exists_ne (0 : V)
  by_cases h : d v = 0
  · exact ⟨⟨v, LinearMap.mem_ker.mpr h⟩, fun e => hv (congrArg Subtype.val e)⟩
  · have hm : d v ∈ LinearMap.ker d := law ▸ (show d v ∈ LinearMap.range d from ⟨v, rfl⟩)
    exact ⟨⟨d v, hm⟩, fun e => h (congrArg Subtype.val e)⟩

/-- The actual map [v] ↦ d v between the two graded pieces. -/
def u (law : LinearMap.range d = LinearMap.ker d) :
    (V ⧸ LinearMap.ker d) ≃ₗ[R] LinearMap.ker d :=
  d.quotKerEquivRange.trans (LinearEquiv.ofEq _ _ law)

theorem u_mk (v : V) : (u d law (Submodule.Quotient.mk v) : V) = d v := rfl

/-- Exactness is precisely the condition that [v] ↦ d v identifies both layers. -/
theorem exact_iff :
    LinearMap.range d = LinearMap.ker d ↔
      ∃ e : (V ⧸ LinearMap.ker d) ≃ₗ[R] LinearMap.ker d,
        ∀ v : V, (e (Submodule.Quotient.mk v) : V) = d v := by
  constructor
  · intro h
    exact ⟨u d h, u_mk d h⟩
  · rintro ⟨e, he⟩
    apply le_antisymm
    · rintro _ ⟨v, rfl⟩
      rw [← he v]
      exact Subtype.property _
    · intro x hx
      obtain ⟨q, hq⟩ := e.surjective ⟨x, hx⟩
      obtain ⟨v, rfl⟩ := Submodule.Quotient.mk_surjective (LinearMap.ker d) q
      exact ⟨v, (he v).symm.trans (congrArg Subtype.val hq)⟩

/-- The induced forward process. -/
def a (law : LinearMap.range d = LinearMap.ker d) : Module.End R (G d) :=
  ((u d law).toLinearMap.comp (LinearMap.snd R _ _)).prod 0

/-- Reverse only the transition between graded pieces. -/
def b (law : LinearMap.range d = LinearMap.ker d) : Module.End R (G d) :=
  LinearMap.prod 0 ((u d law).symm.toLinearMap.comp (LinearMap.fst R _ _))

@[simp] theorem a_apply (p : G d) : a d law p = (u d law p.2, 0) := rfl
@[simp] theorem b_apply (p : G d) : b d law p = (0, (u d law).symm p.1) := rfl

theorem a_sq : a d law ^ 2 = 0 := by
  apply LinearMap.ext
  intro p
  simp [pow_two]

theorem b_sq : b d law ^ 2 = 0 := by
  apply LinearMap.ext
  intro p
  simp [pow_two]

theorem ab_apply (p : G d) : (a d law * b d law) p = (p.1, 0) := by
  simp

theorem ba_apply (p : G d) : (b d law * a d law) p = (0, p.2) := by
  simp

theorem normalize : a d law * b d law + b d law * a d law = 1 := by
  apply LinearMap.ext
  intro p
  simp [Prod.mk_add_mk]

def X (law : LinearMap.range d = LinearMap.ker d) : Module.End R (G d) :=
  a d law + b d law

def Z (law : LinearMap.range d = LinearMap.ker d) : Module.End R (G d) :=
  a d law * b d law - b d law * a d law

def J (law : LinearMap.range d = LinearMap.ker d) : Module.End R (G d) :=
  X d law * Z d law

@[simp] theorem X_apply (p : G d) : X d law p = (u d law p.2, (u d law).symm p.1) := by
  simp [X, Prod.mk_add_mk]

@[simp] theorem Z_apply (p : G d) : Z d law p = (p.1, -p.2) := by
  simp [Z, Prod.mk_sub_mk]

/-- Canonical normal form with multiplicity ker d. -/
def coordinates (law : LinearMap.range d = LinearMap.ker d) :
    G d ≃ₗ[R] LinearMap.ker d × LinearMap.ker d :=
  (LinearEquiv.refl R _).prodCongr (u d law)

theorem coordinates_X (p : G d) :
    coordinates d law (X d law p) = Prod.swap (coordinates d law p) := by
  simp [coordinates]

theorem coordinates_Z (p : G d) :
    coordinates d law (Z d law p) = ((coordinates d law p).1, -(coordinates d law p).2) := by
  simp [coordinates]

theorem X_sq : X d law ^ 2 = 1 := by
  apply LinearMap.ext
  intro p
  simp [pow_two]

theorem Z_sq : Z d law ^ 2 = 1 := by
  apply LinearMap.ext
  intro p
  simp [pow_two]

theorem anticommute : X d law * Z d law = -(Z d law * X d law) := by
  apply LinearMap.ext
  intro p
  simp [Prod.neg_mk]

theorem J_as_difference : J d law = b d law - a d law := by
  apply LinearMap.ext
  intro p
  simp [J, Prod.mk_sub_mk]

theorem J_sq : J d law ^ 2 = -1 := by
  apply LinearMap.ext
  intro p
  rcases p with ⟨x,y⟩
  simp [J, pow_two, Prod.neg_mk]

/-- Genuine order sensitivity whenever the underlying additive group is torsion free. -/
theorem order_matters [Nontrivial V] [IsAddTorsionFree V] :
    X d law * Z d law ≠ Z d law * X d law := by
  obtain ⟨x, hx⟩ := exists_nonzero d law
  intro eq
  have h := congrArg (fun f : Module.End R (G d) =>
    (f (0, (u d law).symm x)).1) eq
  simp only [mul_apply_eq_comp, X_apply, Z_apply, map_neg,
    LinearEquiv.apply_symm_apply] at h
  have h' : -(x : V) = (x : V) := congrArg Subtype.val h
  exact hx (Subtype.ext (neg_eq_self.mp h'))

/-! ## A weaker input

For any f retain its action on S = ker f². The range of that action is exactly
the part of ker f hit by f. The quotient S / ker(f restricted to S) and this
range form a canonical exact process. Other parts of V are discarded.
-/
namespace Layer

variable (f : Module.End R V)

abbrev S := LinearMap.ker (f ^ 2)
abbrev L := LinearMap.range f ⊓ LinearMap.ker f
def r : S f →ₗ[R] V := f.comp (S f).subtype
abbrev U := (S f) ⧸ LinearMap.ker (r f)

theorem ker_restricted (x : S f) :
    x ∈ LinearMap.ker (r f) ↔ (x : V) ∈ LinearMap.ker f := Iff.rfl

theorem range_restricted : LinearMap.range (r f) = L f := by
  apply le_antisymm
  · rintro _ ⟨x, rfl⟩
    refine ⟨⟨x.val, rfl⟩, ?_⟩
    change f (f x.val) = 0
    have hx : (f ^ 2) x.val = 0 := x.property
    simpa [pow_two] using hx
  · rintro _ ⟨⟨x, rfl⟩, hx⟩
    have hx' : f (f x) = 0 := hx
    have hs : x ∈ S f := by simpa [S, pow_two] using hx'
    exact ⟨⟨x, hs⟩, rfl⟩

/-- The induced bijection [x] ↦ f x from ker f² / ker f onto im f ∩ ker f. -/
def bridge : U f ≃ₗ[R] L f :=
  (r f).quotKerEquivRange.trans (LinearEquiv.ofEq _ _ (range_restricted f))

theorem bridge_mk (x : S f) :
    (bridge f (Submodule.Quotient.mk x) : V) = f x := rfl

theorem growth_iff :
    S f ≠ LinearMap.ker f ↔ ∃ x : V, f (f x) = 0 ∧ f x ≠ 0 := by
  constructor
  · intro h
    by_contra hn
    apply h
    apply le_antisymm
    · intro x hx
      by_contra hne
      exact hn ⟨x, by simpa [S, pow_two] using hx, hne⟩
    · intro x hx
      have hx' : f x = 0 := hx
      simp [S, pow_two, hx']
  · rintro ⟨x, hx, hn⟩ he
    apply hn
    change x ∈ LinearMap.ker f
    rw [← he]
    simpa [S, pow_two] using hx

theorem nonzero_iff : (∃ l : L f, l ≠ 0) ↔ S f ≠ LinearMap.ker f := by
  rw [growth_iff]
  constructor
  · rintro ⟨⟨y, ⟨⟨v, rfl⟩, hy⟩⟩, hn⟩
    exact ⟨v, hy, fun he => hn (Subtype.ext he)⟩
  · rintro ⟨v, hv, hn⟩
    exact ⟨⟨f v, ⟨⟨v, rfl⟩, hv⟩⟩, fun h => hn (congrArg Subtype.val h)⟩

/-- Extract a new exact process without choosing complements. -/
def process : Module.End R (L f × U f) :=
  ((bridge f).toLinearMap.comp (LinearMap.snd R _ _)).prod 0

@[simp] theorem process_apply (p : L f × U f) :
    process f p = (bridge f p.2, 0) := rfl

theorem exact_process : LinearMap.range (process f) = LinearMap.ker (process f) := by
  apply le_antisymm
  · rintro _ ⟨p, rfl⟩
    simp
  · rintro ⟨x, y⟩ h
    have hy : y = 0 := by simpa using h
    exact ⟨(0, (bridge f).symm x), by simp [hy]⟩

theorem nontrivial_iff : Nontrivial (L f × U f) ↔ S f ≠ LinearMap.ker f := by
  rw [← nonzero_iff]
  constructor
  · intro h
    obtain ⟨⟨x,y⟩, hn⟩ := exists_ne (0 : L f × U f)
    by_cases hx : x = 0
    · exact ⟨bridge f y, fun e => hn (by simp [hx, (map_eq_zero_iff _ (bridge f).injective).mp e])⟩
    · exact ⟨x, hx⟩
  · rintro ⟨l, hl⟩
    exact ⟨⟨(l,0), 0, fun h => hl (congrArg Prod.fst h)⟩⟩

/-- Reverse the induced transition by its inverse between layers. -/
def back : Module.End R (L f × U f) :=
  LinearMap.prod 0 ((bridge f).symm.toLinearMap.comp (LinearMap.fst R _ _))

def swap : Module.End R (L f × U f) := process f + back f
def contrast : Module.End R (L f × U f) := process f * back f - back f * process f

@[simp] theorem back_apply (p : L f × U f) :
    back f p = (0, (bridge f).symm p.1) := rfl

@[simp] theorem swap_apply (p : L f × U f) :
    swap f p = (bridge f p.2, (bridge f).symm p.1) := by
  simp [swap, Prod.mk_add_mk]

@[simp] theorem contrast_apply (p : L f × U f) : contrast f p = (p.1, -p.2) := by
  simp [contrast, Prod.mk_sub_mk]

theorem pair_laws :
    swap f ^ 2 = 1 ∧ contrast f ^ 2 = 1 ∧
    swap f * contrast f = -(contrast f * swap f) ∧ (swap f * contrast f) ^ 2 = -1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> apply LinearMap.ext <;> rintro ⟨x,y⟩ <;>
    simp [pow_two, Prod.neg_mk]

/-- Exactly when the two induced actions can detect the order of application. -/
theorem order_iff [IsAddTorsionFree V] :
    swap f * contrast f ≠ contrast f * swap f ↔ S f ≠ LinearMap.ker f := by
  constructor
  · intro h
    rw [← nontrivial_iff]
    by_contra hn
    have _ : Subsingleton (L f × U f) := not_nontrivial_iff_subsingleton.mp hn
    exact h (LinearMap.ext fun _ => Subsingleton.elim _ _)
  · intro h eq
    obtain ⟨x, hx⟩ := (nonzero_iff f).mpr h
    have he := congrArg (fun g : Module.End R (L f × U f) =>
      (g (0, (bridge f).symm x)).1) eq
    simp only [mul_apply_eq_comp, swap_apply, contrast_apply, map_neg,
      LinearEquiv.apply_symm_apply] at he
    have hv : -(x : V) = (x : V) := congrArg Subtype.val he
    exact hx (Subtype.ext (neg_eq_self.mp hv))

end Layer

namespace Process

variable {A : Type*} (s : A → A)

/-- Two histories differ after one step and agree after two. -/
def collision : Prop := ∃ x y, s x ≠ s y ∧ s (s x) = s (s y)

/-- Extend a self-map to the free module over its underlying set. -/
def extend (K : Type*) [Ring K] : Module.End K (A →₀ K) := Finsupp.lmapDomain K K s

theorem collision_iff (K : Type*) [Ring K] [Nontrivial K] :
    collision s ↔ Layer.S (extend s K) ≠ LinearMap.ker (extend s K) := by
  rw [Layer.growth_iff]
  constructor
  · rintro ⟨x,y,hxy,h⟩
    refine ⟨Finsupp.single x 1 - Finsupp.single y 1, ?_, ?_⟩
    · simp only [map_sub, extend, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, h, sub_self]
    · simpa only [map_sub, extend, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
        Ne, sub_eq_zero, Finsupp.single_left_inj (one_ne_zero : (1 : K) ≠ 0)] using hxy
  · rintro ⟨v,hv,hne⟩
    by_contra no
    let g : Set.range s → A := fun x => s x.val
    have inj : Function.Injective g := by
      rintro ⟨_,⟨x,rfl⟩⟩ ⟨_,⟨y,rfl⟩⟩ e
      exact Subtype.ext (by_contra fun hn => no ⟨x, y, hn, e⟩)
    let w := Finsupp.mapDomain (Set.rangeFactorization s) v
    have e : Finsupp.mapDomain g w = 0 := by
      unfold w
      rw [← Finsupp.mapDomain_comp]
      change Finsupp.mapDomain (s ∘ s) v = 0
      rw [Finsupp.mapDomain_comp]
      exact hv
    have hw : w = 0 := Finsupp.mapDomain_injective inj (e.trans Finsupp.mapDomain_zero.symm)
    apply hne
    change Finsupp.mapDomain ((Subtype.val : Set.range s → A) ∘ Set.rangeFactorization s) v = 0
    unfold w at hw
    rw [Finsupp.mapDomain_comp, hw, Finsupp.mapDomain_zero]

theorem order_iff (K : Type*) [Ring K] [Nontrivial K] [IsAddTorsionFree K] :
    Layer.swap (extend s K) * Layer.contrast (extend s K) ≠
      Layer.contrast (extend s K) * Layer.swap (extend s K) ↔ collision s := by
  rw [Layer.order_iff, collision_iff s K]

/-- The full criterion with only A and s as inputs. The integers enter through
the free abelian group construction. -/
theorem one_law :
    let X := Layer.swap (extend s ℤ)
    let Z := Layer.contrast (extend s ℤ)
    (∃ x y, s x ≠ s y ∧ s (s x) = s (s y)) ↔
      X ^ 2 = 1 ∧ Z ^ 2 = 1 ∧ X * Z = -(Z * X) ∧ (X * Z) ^ 2 = -1 ∧ X * Z ≠ Z * X := by
  obtain ⟨hx, hz, hsign, hj⟩ := Layer.pair_laws (extend s ℤ)
  exact ⟨fun h => ⟨hx, hz, hsign, hj, (order_iff s ℤ).2 h⟩,
    fun h => (order_iff s ℤ).1 h.2.2.2.2⟩

end Process

end OneLaw.Graded

#print axioms OneLaw.Graded.square_zero
#print axioms OneLaw.Graded.exists_nonzero
#print axioms OneLaw.Graded.u_mk
#print axioms OneLaw.Graded.exact_iff
#print axioms OneLaw.Graded.a_sq
#print axioms OneLaw.Graded.b_sq
#print axioms OneLaw.Graded.normalize
#print axioms OneLaw.Graded.coordinates_X
#print axioms OneLaw.Graded.coordinates_Z
#print axioms OneLaw.Graded.X_sq
#print axioms OneLaw.Graded.Z_sq
#print axioms OneLaw.Graded.anticommute
#print axioms OneLaw.Graded.J_as_difference
#print axioms OneLaw.Graded.J_sq
#print axioms OneLaw.Graded.order_matters
#print axioms OneLaw.Graded.Layer.ker_restricted
#print axioms OneLaw.Graded.Layer.range_restricted
#print axioms OneLaw.Graded.Layer.bridge_mk
#print axioms OneLaw.Graded.Layer.growth_iff
#print axioms OneLaw.Graded.Layer.nonzero_iff
#print axioms OneLaw.Graded.Layer.exact_process
#print axioms OneLaw.Graded.Layer.nontrivial_iff
#print axioms OneLaw.Graded.Layer.pair_laws
#print axioms OneLaw.Graded.Layer.order_iff
#print axioms OneLaw.Graded.Process.collision_iff
#print axioms OneLaw.Graded.Process.order_iff
#print axioms OneLaw.Graded.Process.one_law
