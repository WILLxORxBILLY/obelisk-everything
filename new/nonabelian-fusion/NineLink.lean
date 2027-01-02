import Assembly
import Blocks

/- The bridge from the geometry of finite families to the row matrix.
   The geometric inputs concern individual chart origins, the row hypersurface,
   the cone law, and the interpretation of the coefficient at a column point. -/
set_option autoImplicit false
open Support Support.Atlas NineBlocks

namespace NineLink
variable {G D X E : Type} [Group G] [DecidableEq E] [Finite E]
    {c : Atlas G X E} (d : c.Geometry)
include d

theorem joint {s : Set G} (fin : s.Finite) (own : ∀ h ∈ s, ∃ x, c.fix x h)
    (comm : ∀ h ∈ s, ∀ k ∈ s, Commute h k) :
    ∃ x, ∀ h ∈ s, c.fix x h := by
  obtain ⟨x,hx⟩ := d.fixed ⟨_,d.finiteClosure fin own comm⟩
  exact ⟨x,fun h hh => hx h (Subgroup.subset_closure hh)⟩

theorem node {g : G} {x : X} {e : E} (start : c.fix x g)
    (char : c.χ x g e ≠ 0) (y : X) (fixed : c.fix y g) : c.node y e := by
  have short {z} (hz : c.fix z g) : c.Fixed (· ∈ Subgroup.closure ({g} : Set G)) z :=
    d.fixesClosure (by intro k hk; exact (show k = g from hk).symm ▸ hz)
  have eq := c.intrinsic (d.connected ⟨_,Laws.finiteAt (short start)⟩)
    (short fixed) (short start) (Subgroup.subset_closure (show g ∈ ({g} : Set G) from rfl))
  exact c.present y g e fixed (by rw [eq]; exact char)

-- One triple crossing the row split suffices. R and C are the full
-- families of four and six rotations respectively, including the upper tests.
variable [MetricSpace D] [ConnectedSpace D]

theorem last {R C : Set G} (fr : R.Finite) (fc : C.Finite)
    (own : ∀ h ∈ R ∪ C, ∃ x, c.fix x h)
    (cr : ∀ h ∈ R, ∀ k ∈ R, Commute h k)
    (cc : ∀ h ∈ C, ∀ k ∈ C, Commute h k)
    {r s : G} (hr : r ∈ R) (hs : s ∈ C)
    {x y : X} {e f : E} (rx : c.fix x r) (sy : c.fix y s)
    (re : c.χ x r e ≠ 0) (sf : c.χ y s f ≠ 0)
    (incompatible : ∀ z, c.node z e → c.node z f → False)
    (j : D → X) (inside : ∀ z, ((∀ h ∈ R, c.fix z h) ∨ (∀ h ∈ C, c.fix z h)) →
      ∃ u, j u = z)
    {K : Type} [Zero K] (coef : D → K)
    (vanish : ∀ z, (∀ h ∈ R, c.fix (j z) h) → coef z = 0)
    (closed : IsClosed {z | ∀ h ∈ R, c.fix (j z) h})
    (rel : IsOpen {z : {u // coef u = 0} | ∀ h ∈ R, c.fix (j z.val) h})
    (Z : Set D) [DiscreteTopology Z] (F : C(unitInterval × D,D))
    (rad : Transport.Radial (fun _ : Unit => id) Z F)
    (cone : ∀ t z, coef z = 0 → coef (F (t,z)) = 0) :
    ∃ z, (∀ h ∈ C, c.fix (j z) h) ∧ coef z ≠ 0 := by
  obtain ⟨a,ha⟩ := joint d fr (fun h w => own h (.inl w)) cr
  obtain ⟨b,hb⟩ := joint d fc (fun h w => own h (.inr w)) cc
  obtain ⟨u,rfl⟩ := inside a (.inl ha)
  obtain ⟨z,rfl⟩ := inside b (.inr hb)
  refine ⟨z,hb,Assembly.lastEdge _ Z F rad coef cone _ ⟨u,ha⟩ vanish closed rel z ?_⟩
  intro h
  exact incompatible _ (node d rx re _ (h r hr)) (node d sy sf _ (hb s hs))

omit d [MetricSpace D] [ConnectedSpace D]
-- A vanishing physical coefficient implies vanishing on each conjugate
-- column point. Positivity of the norm need not cross the embedding.
theorem pattern {K : Type} [Zero K] (coef : D → K) (column : D → Prop)
    (edge : ∃ z, column z ∧ coef z ≠ 0)
    (w : Mask → Col → ℂ)
    (transfer : w 7 0 = 0 → ∀ z, column z → coef z = 0)
    (residue : ∀ a q, (a,q) ≠ ((7 : Mask),(0 : Col)) → (w a q ≠ 0 ↔ live a q))
    (T : Mask → Mask → Col → ℂ) :
    Compatible (fun a q k => w a q * star (w a k)) T ↔ Pattern T := by
  have nz (a q) : w a q ≠ 0 ↔ live a q := by
    by_cases eq : (a,q) = ((7 : Mask),(0 : Col))
    · obtain ⟨rfl,rfl⟩ := Prod.mk.inj eq
      obtain ⟨z,hz,ne⟩ := edge
      exact iff_of_true (fun h => ne (transfer h z hz)) (by decide)
    · exact residue _ _ eq
  apply commutant
  intro a q k
  simp only [ne_eq, mul_eq_zero, star_eq_zero, not_or]
  exact and_congr (nz a q) (nz a k)

#print axioms joint
#print axioms node
#print axioms last
#print axioms pattern
end NineLink

namespace NineLink
-- Cost in Gram coordinates of the amplified positive blocks. We quantify
-- over every auxiliary real inner product space, including realifications.
def bounds (k : ℝ) : Prop :=
  ∀ (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℝ V]
      (x y z : V) (e p f o : ℝ), 0 ≤ e → 0 ≤ p → 0 ≤ f → 0 ≤ o →
    ‖x+y+z‖^2 + p + o ≤
      k * ((‖x‖^2 + ‖y‖^2 + ‖z‖^2 + e) / 2 + (p+f) / 2 + o)

theorem sharpCost : IsLeast {k : ℝ | bounds k} 6 := by
  refine ⟨fun _ _ _ x y z => IndexProof.complete_bound x y z,?_⟩
  intro k h
  apply IndexProof.sharp k
  intro x y z
  simpa using (show bounds k from h) ℝ x y z 0 0 0 0 le_rfl le_rfl le_rfl le_rfl

#print axioms sharpCost
end NineLink
