import Coordinates

/-! The finite, sparse CSS surgery theorem with actual Hamming coordinates. -/
noncomputable section
namespace B03a.Gauge
open Module Finset
open scoped Classical

variable {I J : Type} [Fintype I] [DecidableEq I]
    {G : Gadget (I → Bit)} {k r w d : ℕ} {S : Set (I → Bit)}
    {z : J → Dual Bit (I → Bit)}

def dataUnits (I : Type) [DecidableEq I] : Set (I → Bit) := Set.range unitVec
def dataCov (I : Type) : Set (Dual Bit (I → Bit)) := Set.range (fun i => LinearMap.proj i)

def SparseGauge.extZ (h : SparseGauge G S z k r w d) (j : J) :=
  (z j).coprod (h.path j)

def SparseGauge.xChecks (G : Gadget (I → Bit)) (old : Set (I → Bit)) :=
  (LinearMap.inl Bit (I → Bit) G.E) '' old ∪ (G.T.prod G.c) '' G.X

def SparseGauge.zChecks (h : SparseGauge G S z k r w d) :=
  Set.range h.extZ ∪ edgeZ '' G.P

omit [DecidableEq I] in
theorem SparseGauge.xBounds (h : SparseGauge G S z k r w d) (old : Set (I → Bit))
    (hx : Rect old Set.univ (fun x i => x i ≠ 0) w d) :
    Rect (xChecks G old) (both (dataCov I) h.cov) (fun x p => p x ≠ 0)
      (w+1+r) (d+k+2) := by
  have hd := hx.shared h.data (LinearMap.inl Bit (I → Bit) G.E) (G.T.prod G.c)
    (fun q i => q.1 i ≠ 0) (fun _ _ => id) (fun _ _ => id)
  have he : Rect old h.cov (fun _ _ => False) 0 0 :=
    ⟨fun _ _ => Few.none (fun _ hh => hh.2),fun _ _ => Few.none (fun _ hh => hh.2)⟩
  have hh := he.shared h.star (LinearMap.inl Bit (I → Bit) G.E) (G.T.prod G.c)
    (fun q p => p q.2 ≠ 0) (fun x p hn => hn (map_zero p)) (fun _ _ => id)
  let l := (LinearMap.fst Bit (I → Bit) G.E).dualMap
  let t := (LinearMap.snd Bit (I → Bit) G.E).dualMap
  let f (i : I) : Dual Bit (I → Bit) := LinearMap.proj i
  have hc := hd.flip.shared hh.flip (l ∘ f) t
    (fun p q => p q ≠ 0) (fun _ _ => id) (fun _ _ => id)
  have eq : (l ∘ f) '' Set.univ = l '' dataCov I := by rw [Set.image_univ,Set.range_comp];rfl
  rw [eq] at hc
  exact hc.flip.weaken (by omega) (by omega)

theorem SparseGauge.zBounds (h : SparseGauge G S z k r w d) (hz : ZLight z w d) :
    Rect h.zChecks (join_sites (dataUnits I) h.vec Bit) (fun p e => p e ≠ 0)
      (w+k*((w/2)*(2*r))+4) (d+d*d*4+r) := by
  have he : Rect G.P (Set.univ : Set I) (fun _ _ => False) 0 0 :=
    ⟨fun _ _ => Few.none (fun _ hh => hh.2),fun _ _ => Few.none (fun _ hh => hh.2)⟩
  unfold ZLight at hz
  have hd := hz.shared he h.extZ edgeZ (fun q i => q (unitVec i,0) ≠ 0)
    (by intro j i; simp [extZ,LinearMap.coprod_apply])
    (fun p _ hn => hn (map_zero p))
  have hh := h.lanes.flip.shared h.face h.extZ edgeZ (fun q e => q (0,e) ≠ 0)
    (by intro j e; simp [extZ,LinearMap.coprod_apply])
    (fun _ _ => id)
  let l := LinearMap.inl Bit (I → Bit) G.E
  let t := LinearMap.inr Bit (I → Bit) G.E
  have hc := hd.flip.shared hh.flip (l ∘ unitVec) t
    (fun e p => p e ≠ 0) (fun _ _ => id) (fun _ _ => id)
  have eq : (l ∘ unitVec) '' Set.univ = l '' dataUnits I := by rw [Set.image_univ,Set.range_comp];rfl
  rw [eq, Set.image_univ] at hc
  exact hc.flip.weaken (by omega) (by omega)

/-- Every check weight and the sum of the X and Z incidence bounds at each
qubit are at most this common upper bound. -/
def budget (k r w : ℕ) := w + k*((w/2)*(2*r)) + (r+1) + 4 + (2*w + k + 2 + r + 4*(w*w))

/-- Hamming bases, row generators, rank, length, and both distances for one
output qubit. The two incidence bounds combine to a total degree bound. -/
structure OneCSS (D : Type) [AddCommGroup D] [Module Bit D] [FiniteDimensional Bit D]
    (m k r w dx dz : ℕ) where
  vec : Set D
  cov : Set (Dual Bit D)
  wtX : D → ℕ
  coord : Based vec cov wtX
  X : Set D
  Z : Set (Dual Bit D)
  U : Submodule Bit D
  N : Submodule Bit D
  xSpan : Submodule.span Bit X = U
  zSpan : Submodule.span Bit Z = N.dualAnnihilator
  commute : U ≤ N
  dimension : finrank Bit (N.map U.mkQ) = 1
  length : 2 * finrank Bit D = 2*m + k*(r*2^r)
  xDistance : DistanceAtLeast U N wtX dx
  zDistance : DistanceAtLeast N.dualAnnihilator U.dualAnnihilator (dualWt vec) dz
  xDegree : ℕ
  zDegree : ℕ
  total : xDegree + zDegree ≤ budget k r w
  xSparse : Rect X cov (fun x p => p x ≠ 0) (budget k r w) xDegree
  zSparse : Rect Z vec (fun p e => p e ≠ 0) (budget k r w) zDegree

/-- Assembly from an explicit sparse gauge datum. -/
theorem SparseGauge.assemble {dx dz : ℕ}
    (U N : Submodule Bit (I → Bit)) (hcss : U ≤ N)
    (hK : finrank Bit (N.map U.mkQ) = k+1)
    (old : Set (I → Bit)) (hX : Submodule.span Bit old = U)
    (hZ : Submodule.span Bit (Set.range z) = N.dualAnnihilator)
    (hx : Rect old Set.univ (fun x i => x i ≠ 0) w w)
    (hz : ZLight z w w) (hdx : DistanceAtLeast U N wt dx)
    (hdz : DistanceAtLeast N.dualAnnihilator U.dualAnnihilator (dualWt (dataUnits I)) dz)
    (s : Fin k → I → Bit) (hs : ∀ i, s i ∈ N) (hi : LinearIndependent Bit (U.mkQ ∘ s))
    (h : SparseGauge G (Set.range s) z k r w w) :
    Nonempty (OneCSS ((I → Bit) × G.E) (Fintype.card I) k r w dx dz) := by
  have hrow : dataZ ∘ h.extZ = z := by
    funext j
    exact LinearMap.coprod_inl _ _
  have hstar (j : J) (a : G.W) : h.extZ j (G.T a,G.c a) = 0 := by
    rw [extZ,LinearMap.coprod_apply,h.boundary]
    exact CharTwo.add_self_eq_zero _
  have hc := h.cert.fix U N hcss old hX h.extZ (by rw [hrow,hZ]) hstar s rfl hs hi
    (by rw [Fintype.card_fin,hK]) wt_sub (dualWt (dataUnits I))
    (dualWt (join_sites (dataUnits I) h.vec Bit)) (dualWt_proj _ _) hdx hdz
  obtain ⟨h1,h2,h3,h4⟩ := hc
  let A := generatedX G.T G.c old G.X
  let B := generatedZ h.extZ G.P
  have eq : B.dualCoannihilator.dualAnnihilator = B :=
    Subspace.dualCoannihilator_dualAnnihilator_eq
  refine ⟨{
    vec := join_sites (dataUnits I) h.vec Bit
    cov := both (dataCov I) h.cov
    wtX := fun q => wt q.1 + G.v q.2
    coord := (based_data (I:=I)).join h.physical.based
    X := xChecks G old
    Z := h.zChecks
    U := A
    N := B.dualCoannihilator
    xSpan := rfl
    zSpan := eq.symm
    commute := h1
    dimension := h2
    length := by rw [finrank_prod, mul_add,h.size,Module.finrank_pi]
    xDistance := h3
    zDistance := by rw [eq];exact h4
    xDegree := w+k+2
    zDegree := w+w*w*4+r
    total := by unfold budget;rw [mul_comm (w*w)];omega
    xSparse := (h.xBounds old hx).weaken (by unfold budget;omega) le_rfl
    zSparse := (h.zBounds hz).weaken (by unfold budget;omega) le_rfl }⟩

/-- Finite sparse logical fixing. The old checks are arbitrary sets of
generators for the binary CSS stabilizers, with row and column bounds w. -/
theorem sparse_fix {dx dz : ℕ}
    (U N : Submodule Bit (I → Bit)) (hcss : U ≤ N)
    (hK : finrank Bit (N.map U.mkQ) = k+1) (hm : Fintype.card I ≤ 2^r)
    (X : Set (I → Bit)) (Z : Set (Dual Bit (I → Bit)))
    (hX : Submodule.span Bit X = U)
    (hZ : Submodule.span Bit Z = N.dualAnnihilator)
    (hx : Rect X Set.univ (fun x i => x i ≠ 0) w w)
    (hz : Rect Z Set.univ (fun p i => p (unitVec i) ≠ 0) w w)
    (hdx : DistanceAtLeast U N wt dx)
    (hdz : DistanceAtLeast N.dualAnnihilator U.dualAnnihilator (dualWt (dataUnits I)) dz) :
    ∃ (D : Type) (_ : AddCommGroup D) (_ : Module Bit D) (_ : FiniteDimensional Bit D),
      Nonempty (OneCSS D (Fintype.card I) k r w dx dz) := by
  let _ : Finite (Dual Bit (I → Bit)) := Module.finite_of_finite Bit
  let _ : Fintype Z := Fintype.ofFinite Z
  let z := (Subtype.val : Z → Dual Bit (I → Bit))
  have hl : ZLight z w w := by
    constructor
    · intro j _
      exact hz.row _ j.property
    · intro i _
      apply ((hz.col i trivial).preimage z Subtype.val_injective).mono
      exact fun j hj => ⟨j.property,hj.2⟩
  obtain ⟨s,hs,hi⟩ := choose_classes U N hK
  have hs' (i : Fin k) (j : Z) : z j (s i) = 0 := by
    have hj : z j ∈ N.dualAnnihilator := hZ ▸ Submodule.subset_span j.property
    exact (Submodule.mem_dualAnnihilator _).mp hj _ (hs i)
  obtain ⟨G,⟨g⟩⟩ := sparse_family hm hl s hs'
  have hZ' : Submodule.span Bit (Set.range z) = N.dualAnnihilator := by
    rw [show Set.range z = Z from Subtype.range_coe,hZ]
  exact ⟨(I → Bit) × G.E,inferInstance,inferInstance,inferInstance,
    g.assemble U N hcss hK X hX hZ' hx hl hdx hdz s hs hi⟩

#print axioms B03a.Gauge.sparse_fix
end B03a.Gauge
