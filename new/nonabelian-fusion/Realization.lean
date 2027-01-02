import Support
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Group.Conj

set_option autoImplicit false
namespace Support.Atlas
variable {G X E : Type} [Group G] [DecidableEq E] {c : Atlas G X E}

/-!
The algebraic step of Theorem P. A vector indexed by all splits encodes the
tree by its nonzero coordinates across the whole subspace. Geometric inputs
are explicit in Atlas and Geometry. No surjectivity on the space of rotations
is assumed. Finiteness of E is required for summation and finite subgroup bounds.
The identification of node sets with stable trees is a geometric input.
-/

abbrev Vector5 (E : Type) := E → ZMod 5
abbrev Space5 (E : Type) := Submodule (ZMod 5) (Vector5 E)
abbrev coord (c : Atlas G X E) (x : X) (h : G) : Vector5 E := c.χ x h
abbrev basis5 (e : E) : Vector5 E := unitVector e

/-- Algebra of stabilizers and their action on the named normals. -/
structure Laws (c : Atlas G X E) : Prop where
  one : ∀ x, c.fix x 1
  mul : ∀ x g h, c.fix x g → c.fix x h → c.fix x (g*h)
  inv : ∀ x h, c.fix x h → c.fix x h⁻¹
  add : ∀ x g h, c.fix x g → c.fix x h → c.coord x (g*h) = c.coord x g + c.coord x h
  conjugate : ∀ g h, c.conj g h = g*h*g⁻¹

namespace Laws

variable (d : c.Laws)
include d

theorem atOne (x : X) : c.coord x 1 = 0 := by
  have H := d.add x 1 1 (d.one x) (d.one x)
  rw [one_mul] at H
  exact (add_left_cancel ((add_zero _).trans H)).symm

theorem atInv (x : X) (h : G) (hf : c.fix x h) :
    c.coord x h⁻¹ = -c.coord x h := by
  have H := d.add x h⁻¹ h (d.inv _ _ hf) hf
  rw [inv_mul_cancel, d.atOne] at H
  exact eq_neg_of_add_eq_zero_left H.symm

theorem atPow (x : X) (h : G) (hf : c.fix x h) (n : ℕ) :
    c.fix x (h^n) ∧ c.coord x (h^n) = n • c.coord x h := by
  induction n with
  | zero => rw [pow_zero, zero_smul]; exact ⟨d.one x,d.atOne x⟩
  | succ n ih =>
    rw [pow_succ, d.add _ _ _ ih.1 hf, ih.2, succ_nsmul]
    exact ⟨d.mul _ _ _ ih.1 hf,rfl⟩

/-- The image of any subgroup fixing x is a vector subspace. Each scalar
in the prime field is a natural multiple of one. -/
def image (x : X) (H : Subgroup G) (hf : c.Fixed (· ∈ H) x) : Space5 E where
  carrier := {v | c.Code x (· ∈ H) v}
  zero_mem' := ⟨1,H.one_mem,d.atOne x⟩
  add_mem' := by
    rintro _ _ ⟨g,hg,rfl⟩ ⟨h,hh,rfl⟩
    exact ⟨_,H.mul_mem hg hh,d.add _ _ _ (hf g hg) (hf h hh)⟩
  smul_mem' := by
    rintro a _ ⟨h,hh,rfl⟩
    refine ⟨_,H.pow_mem hh a.val,?_⟩
    change c.coord x (h^a.val) = a • c.coord x h
    rw [(d.atPow _ _ (hf h hh) a.val).2, ← Nat.cast_smul_eq_nsmul (ZMod 5),
      ZMod.natCast_zmod_val]

/-- Pull back a subspace inside the point stabilizer. -/
def preimage (x : X) (V : Space5 E) : Subgroup G where
  carrier := {h | c.fix x h ∧ c.coord x h ∈ V}
  one_mem' := ⟨d.one _, by rw [d.atOne]; exact V.zero_mem⟩
  mul_mem' := by
    rintro g h ⟨fg,hg⟩ ⟨fh,hh⟩
    exact ⟨d.mul _ _ _ fg fh, by rw [d.add _ _ _ fg fh]; exact V.add_mem hg hh⟩
  inv_mem' := by
    rintro g ⟨fg,hg⟩
    exact ⟨d.inv _ _ fg, by rw [d.atInv _ _ fg]; exact V.neg_mem hg⟩

theorem preimageFixed (x : X) (V : Space5 E) :
    c.Fixed (· ∈ d.preimage x V) x := fun _ h => h.1

variable [Finite E]

omit d in
theorem finiteAt {H : Subgroup G} {x : X} (hf : c.Fixed (· ∈ H) x) :
    Finite H := by
  apply Finite.of_injective (fun h : H => c.coord x h.val)
  exact fun h k he => Subtype.ext (c.detected _ _ _ (hf h h.property) (hf k k.property) he)

/-- Unit rotations suffice. The expansion has no contribution from a
missing node, without needing a rotation at such a node. -/
theorem realizeVector (x : X) (v : Vector5 E) (hs : ∀ e, v e ≠ 0 → c.node x e) :
    ∃ h, c.fix x h ∧ c.coord x h = v := by
  let := Fintype.ofFinite E
  let W := d.image x _ (d.preimageFixed x ⊤)
  have sum_eq : ∑ e : E, v e • basis5 e = v := by
    funext f
    rw [Finset.sum_apply, Finset.sum_eq_single f]
    · rw [Pi.smul_apply, smul_eq_mul]
      have he : basis5 f f = 1 := ite_eq_left rfl
      rw [he,mul_one]
    · intro e _ hne
      rw [Pi.smul_apply, smul_eq_mul]
      have he : basis5 e f = 0 := ite_eq_right (Ne.symm hne)
      rw [he,mul_zero]
    · exact fun h => (h (Finset.mem_univ f)).elim
  have hv : v ∈ W := by
    rw [← sum_eq]
    apply W.sum_mem
    intro e _
    by_cases h : v e = 0
    · rw [h,zero_smul]; exact W.zero_mem
    obtain ⟨g,fg,he⟩ := c.unitAt x e (hs e h)
    exact W.smul_mem _ ⟨g,⟨fg,Submodule.mem_top⟩,he⟩
  obtain ⟨h,hh,hhv⟩ := hv
  exact ⟨h,hh.1,hhv⟩

theorem realizeSpace (x : X) (V : Space5 E)
    (hs : ∀ v ∈ V, ∀ e, v e ≠ 0 → c.node x e) :
    d.image x _ (d.preimageFixed x V) = V := by
  apply Submodule.ext
  intro v
  constructor
  · rintro ⟨h,hh,rfl⟩
    exact hh.2
  intro hv
  obtain ⟨h,hf,hv'⟩ := d.realizeVector x v (hs v hv)
  exact ⟨h,⟨hf,hv'.symm ▸ hv⟩,hv'⟩

omit [Finite E]
theorem recover (x : X) (H : Subgroup G) (hf : c.Fixed (· ∈ H) x) :
    d.preimage x (d.image x H hf) = H := by
  apply Subgroup.ext
  intro h
  constructor
  · rintro ⟨fh,k,hk,he⟩
    exact (c.detected _ _ _ (hf k hk) fh he) ▸ hk
  exact fun hh => ⟨hf h hh, h,hh,rfl⟩

theorem commutes {x : X} {g h : G} (fg : c.fix x g) (fh : c.fix x h) :
    Commute g h := by
  apply c.detected _ _ _ (d.mul x g h fg fh) (d.mul x h g fh fg)
  change c.coord x (g*h) = c.coord x (h*g)
  rw [d.add _ _ _ fg fh, d.add _ _ _ fh fg, add_comm]

theorem fifthPower {x : X} {h : G} (fh : c.fix x h) : h^5 = 1 := by
  obtain ⟨fp,ap⟩ := d.atPow x h fh 5
  apply c.detected _ _ _ fp (d.one x)
  change c.coord x (h^5) = c.coord x 1
  have hz : ((5 : ℕ) : ZMod 5) = 0 := by decide
  rw [d.atOne, ap, ← Nat.cast_smul_eq_nsmul (ZMod 5), hz, zero_smul]

end Laws

/-- A tree is recorded by its named splits. The subspace is extended by
zero, so the split set can be recovered without a choice of edge ordering. -/
def Admissible (c : Atlas G X E) (V : Space5 E) :=
  ∃ x, ∀ e, c.node x e ↔ ∃ v ∈ V, v e ≠ 0

abbrev Data5 (c : Atlas G X E) := {V : Space5 E // c.Admissible V}
abbrev FinSub (G : Type) [Group G] := {H : Subgroup G // Finite H}

structure Geometry (c : Atlas G X E) : Prop extends c.Laws where
  smooth : c.Smoothing
  link : c.Strata
  fixed : ∀ H : FinSub G, ∃ x, c.Fixed (· ∈ H.val) x
  connected : ∀ H : FinSub G, c.Connected (· ∈ H.val)

namespace Geometry
variable (d : c.Geometry)

noncomputable def point (H : FinSub G) : X := (d.fixed H).choose

theorem fixes (H : FinSub G) : c.Fixed (· ∈ H.val) (d.point H) :=
  (d.fixed H).choose_spec

theorem admissibleAt (H : Subgroup G) (x : X) (hx : c.Fixed (· ∈ H) x) :
    c.Admissible (d.image x H hx) := by
  obtain ⟨y,_,hy⟩ := d.smooth x (c.Active x (· ∈ H)) (by
    rintro e ⟨h,hh,ne⟩
    exact c.present x h e (hx h hh) ne)
  refine ⟨y,fun e => (hy e).trans ?_⟩
  constructor
  · rintro ⟨h,hh,ne⟩
    exact ⟨c.coord x h,⟨h,hh,rfl⟩,ne⟩
  · rintro ⟨_,⟨h,hh,rfl⟩,ne⟩
    exact ⟨h,hh,ne⟩

noncomputable def invariant (H : FinSub G) : c.Data5 :=
  ⟨d.image (d.point H) _ (d.fixes H), d.admissibleAt _ _ (d.fixes H)⟩

theorem independent (H : FinSub G) (x : X) (hx : c.Fixed (· ∈ H.val) x) :
    (d.invariant H).val = d.image x H.val hx := by
  apply Submodule.ext
  intro v
  constructor
  · rintro ⟨h,hh,he⟩
    exact ⟨h,hh,(c.intrinsic (d.connected H) hx (d.fixes H) hh).trans he⟩
  · rintro ⟨h,hh,he⟩
    exact ⟨h,hh,(c.intrinsic (d.connected H) (d.fixes H) hx hh).trans he⟩

/-- The fibers of the invariant are exactly orbits under genuine group conjugation. -/
theorem fibers (H K : FinSub G) :
    d.invariant H = d.invariant K ↔
    ∃ g : G, H.val.map (MulAut.conj g).toMonoidHom = K.val := by
  have cmp := c.classification d.smooth d.link (d.fixes H) (d.fixes K) (d.connected K)
  have eqCode : d.invariant H = d.invariant K ↔
      ∀ v, c.Code (d.point H) (· ∈ H.val) v ↔ c.Code (d.point K) (· ∈ K.val) v := by
    constructor
    · intro he v
      change v ∈ (d.invariant H).val ↔ v ∈ (d.invariant K).val
      rw [he]
    · exact fun h => Subtype.ext (Submodule.ext h)
  rw [eqCode, ← cmp]
  apply exists_congr
  intro g
  have hc : ∀ h, c.conj g h = (MulAut.conj g).toMonoidHom h := d.conjugate g
  constructor
  · intro hg
    apply Subgroup.ext
    intro k
    simpa only [hc, Subgroup.mem_map] using (hg k).symm
  · intro hg k
    simp only [← hg, Subgroup.mem_map, hc]

variable [Finite E]

theorem onto : Function.Surjective d.invariant := by
  rintro ⟨V,x,hx⟩
  have hf := d.preimageFixed x V
  let H : FinSub G := ⟨d.preimage x V,Laws.finiteAt hf⟩
  refine ⟨H,Subtype.ext ?_⟩
  rw [d.independent H x hf]
  exact d.realizeSpace x V (fun v hv e he => (hx e).mpr ⟨v,hv,he⟩)

/-- Combined with fibers, this equivalence classifies the finite subgroups.
The kernel relation is proved equal to conjugacy above. -/
noncomputable def classes : Quotient (Setoid.ker d.invariant) ≃ c.Data5 :=
  Setoid.quotientKerEquivOfSurjective d.invariant d.onto

end Geometry

namespace Laws
variable (d : c.Laws)
include d

/-- Fixed points of generators extend to the subgroup they generate. -/
theorem fixesClosure {s : Set G} {x : X} (hf : ∀ h ∈ s, c.fix x h) :
    c.Fixed (· ∈ Subgroup.closure s) x := by
  have le : Subgroup.closure s ≤ d.preimage x ⊤ :=
    (Subgroup.closure_le _).mpr fun h hh => ⟨hf h hh,Submodule.mem_top⟩
  exact fun _ hh => (le hh).1

variable [Finite E]

/-- Build the finite subgroup before invoking the simultaneous fixed point
theorem. Only the individual fixed points and commutation are required. -/
theorem finiteClosure {s : Set G} (hs : s.Finite) (own : ∀ h ∈ s, ∃ x, c.fix x h)
    (comm : ∀ g ∈ s, ∀ h ∈ s, Commute g h) : Finite (Subgroup.closure s) := by
  induction s, hs using Set.Finite.induction_on with
  | empty => rw [Subgroup.closure_empty]; infer_instance
  | @insert a t _ _ ih =>
    let K := Subgroup.closure t
    let L := Subgroup.closure ({a} : Set G)
    have sub := Set.subset_insert a t
    have kt : Finite K := ih (fun h hh => own _ (sub hh))
      (fun g hg h hh => comm g (sub hg) h (sub hh))
    obtain ⟨x,fx⟩ := own a (Set.mem_insert a t)
    have lt : Finite L := Laws.finiteAt (d.fixesClosure (s := {a}) (x := x) (by
      intro h hh
      have : h = a := hh
      exact this.symm ▸ fx))
    have le : K ≤ Subgroup.centralizer L := by
      unfold K L
      rw [Subgroup.centralizer_closure, Subgroup.closure_le]
      intro g hg
      apply Subgroup.mem_centralizer_iff.mpr
      intro h hh
      have : h = a := hh
      exact comm h (this.symm ▸ Set.mem_insert a t) g (sub hg)
    have commute {g h : G} (hg : g ∈ K) (hh : h ∈ L) : Commute h g :=
      Subgroup.mem_centralizer_iff.mp (le hg) h hh
    have fk : (K : Set G).Finite := Set.finite_coe_iff.mp kt
    have fl : (L : Set G).Finite := Set.finite_coe_iff.mp lt
    apply Set.finite_coe_iff.mpr
    apply (Set.Finite.image2 (· * ·) fk fl).subset
    intro g hg
    change g ∈ Subgroup.closure (insert a t) at hg
    induction hg using Subgroup.closure_induction with
    | mem g h =>
      rcases Set.mem_insert_iff.mp h with rfl | h
      · exact ⟨1,K.one_mem,g,Subgroup.subset_closure rfl,one_mul _⟩
      · exact ⟨g,Subgroup.subset_closure h,1,L.one_mem,mul_one _⟩
    | one => exact ⟨1,K.one_mem,1,L.one_mem,mul_one _⟩
    | mul _ _ _ _ ih₁ ih₂ =>
      obtain ⟨g,hg,h,hh,rfl⟩ := ih₁
      obtain ⟨i,hi,j,hj,rfl⟩ := ih₂
      exact ⟨_,K.mul_mem hg hi,_,L.mul_mem hh hj,(commute hi hh).mul_mul_mul_comm _ _ |>.symm⟩
    | inv _ _ ih₁ =>
      obtain ⟨g,hg,h,hh,rfl⟩ := ih₁
      exact ⟨_,K.inv_mem hg,_,L.inv_mem hh,(commute hg hh).symm.mul_inv.symm⟩

end Laws

namespace Geometry
variable (d : c.Geometry) [Finite E]
include d

/-- A finite family generates a finite subgroup exactly when each pair
generates a finite subgroup. The diagonal pairs are included. -/
theorem pairCriterion {s : Set G} (hs : s.Finite) :
    Finite (Subgroup.closure s) ↔
      ∀ g ∈ s, ∀ h ∈ s, Finite (Subgroup.closure ({g,h} : Set G)) := by
  constructor
  · intro fin g hg h hh
    obtain ⟨x,hx⟩ := d.fixed ⟨_,fin⟩
    apply Laws.finiteAt (d.fixesClosure (x := x) ?_)
    intro k hk
    apply hx k
    apply Subgroup.subset_closure
    rcases Set.mem_insert_iff.mp hk with rfl | hk
    · exact hg
    · exact (show k = h from hk).symm ▸ hh
  intro pairs
  have both (g : G) (hg : g ∈ s) (h : G) (hh : h ∈ s) :
      ∃ x, c.fix x g ∧ c.fix x h := by
    obtain ⟨x,hx⟩ := d.fixed ⟨_,pairs g hg h hh⟩
    exact ⟨x,hx _ (Subgroup.subset_closure (Set.mem_insert _ _)),
      hx _ (Subgroup.subset_closure (Set.mem_insert_of_mem _ rfl))⟩
  apply d.finiteClosure hs
  · intro g hg
    obtain ⟨x,hx,_⟩ := both g hg g hg
    exact ⟨x,hx⟩
  · intro g hg h hh
    obtain ⟨_,fx,fy⟩ := both g hg h hh
    exact d.commutes fx fy

/-- Transport a commuting family to a standard chart. The source rotations
can start in *different* charts. A single conjugation works for all indices. -/
theorem transport {I : Type} [Finite I] (a b : I → G) (p : I → X) (y : X)
    (ha : ∀ i, c.fix (p i) (a i)) (hb : ∀ i, c.fix y (b i))
    (same : ∀ i, c.χ (p i) (a i) = c.χ y (b i))
    (comm : ∀ i j, Commute (a i) (a j)) :
    ∃ g : G, ∀ i, g * a i * g⁻¹ = b i := by
  have fin := d.finiteClosure (Set.finite_range a) (by
    rintro _ ⟨i,rfl⟩
    exact ⟨p i,ha i⟩) (by
    rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩
    exact comm i j)
  obtain ⟨x,hx⟩ := d.fixed ⟨_,fin⟩
  have fx (i : I) : c.fix x (a i) := hx _ (Subgroup.subset_closure ⟨i,rfl⟩)
  have agree (i : I) : c.χ x (a i) = c.χ y (b i) := by
    have fp := d.fixesClosure (s := {a i}) (x := p i) (by
      intro h hh
      exact (show h = a i from hh).symm ▸ ha i)
    have fp' := d.fixesClosure (s := {a i}) (x := x) (by
      intro h hh
      exact (show h = a i from hh).symm ▸ fx i)
    exact (c.intrinsic (d.connected ⟨_,Laws.finiteAt fp⟩) fp' fp
      (Subgroup.subset_closure rfl)).trans (same i)
  obtain ⟨g,hg⟩ := c.simultaneous d.smooth d.link a b x y fx hb agree
  exact ⟨g,fun i => (d.conjugate g (a i)).symm.trans (hg i)⟩

end Geometry

#print axioms Laws.atOne
#print axioms Laws.atInv
#print axioms Laws.atPow
#print axioms Laws.image
#print axioms Laws.preimage
#print axioms Laws.preimageFixed
#print axioms Laws.finiteAt
#print axioms Laws.realizeVector
#print axioms Laws.realizeSpace
#print axioms Laws.recover
#print axioms Laws.commutes
#print axioms Laws.fifthPower
#print axioms Geometry.fixes
#print axioms Geometry.admissibleAt
#print axioms Geometry.independent
#print axioms Geometry.fibers
#print axioms Geometry.onto
#print axioms Geometry.classes
#print axioms Laws.fixesClosure
#print axioms Laws.finiteClosure
#print axioms Geometry.pairCriterion
#print axioms Geometry.transport

end Support.Atlas
