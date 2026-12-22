import SparseFix
import Numeric

/-! Explicit interfaces to published mathematics. Neither is postulated as an axiom.
PK is parameterized at binary length scales. HLL is used only in the weaker
cubic-overhead form, with no distance amplification, on one logical qubit. -/
noncomputable section
namespace B03a.Gauge
open Module Filter Phantom.Product
open scoped Classical

def PK : Prop :=
  ∃ c : ℕ, ∀ᶠ r : ℕ in atTop, ∃ (I : Type) (_ : Fintype I) (_ : DecidableEq I)
      (k d : ℕ) (U N : Submodule Bit (I → Bit)) (X : Set (I → Bit))
      (Z : Set (Dual Bit (I → Bit))),
    Fintype.card I ≤ 2^r ∧ k ≤ c*r ∧ 2^r ≤ c*r*d ∧
    U ≤ N ∧ finrank Bit (N.map U.mkQ) = k+1 ∧
    Submodule.span Bit X = U ∧
    Submodule.span Bit Z = N.dualAnnihilator ∧
    Rect X Set.univ (fun x i => x i ≠ 0) c c ∧
    Rect Z Set.univ (fun p i => p (unitVec i) ≠ 0) c c ∧
    DistanceAtLeast U N B03a.Gauge.wt d ∧
    DistanceAtLeast N.dualAnnihilator U.dualAnnihilator
      (dualWt (dataUnits I)) d

def SparseOne (n w d : ℕ) : Prop :=
  ∃ (D : Type) (_ : AddCommGroup D) (_ : Module Bit D) (_ : FiniteDimensional Bit D)
    (vec : Set D) (cov : Set (Dual Bit D)) (weight : D → ℕ)
    (X : Set D) (Z : Set (Dual Bit D)) (A N : Submodule Bit D),
    Submodule.span Bit X = A ∧ Submodule.span Bit Z = N.dualAnnihilator ∧
    finrank Bit D ≤ n ∧ Based vec cov weight ∧
    A ≤ N ∧ finrank Bit (N.map A.mkQ) = 1 ∧
    Rect X cov (fun x p => p x ≠ 0) w w ∧
    Rect Z vec (fun p x => p x ≠ 0) w w ∧
    DistanceAtLeast A N weight d ∧
    DistanceAtLeast N.dualAnnihilator A.dualAnnihilator (dualWt vec) d

def HLL : Prop :=
  ∃ H : ℕ, ∀ n w d : ℕ, 2 ≤ w → SparseOne n w d →
    ∃ d' : ℕ, d ≤ H*d' ∧ Standard (H*(n+1)*w^3) d'

theorem standard_monotone {n m d : ℕ} (h : Standard n d) (hm : n ≤ m) : Standard m d := by
  obtain ⟨S,R,T,fS,fR,fT,C,hs,hg⟩ := h
  exact ⟨_,_,_,_,_,_,C,hs.trans hm,hg⟩


def FixedSupply : Prop :=
  ∃ c : ℕ, ∀ᶠ r : ℕ in atTop, ∃ k m d : ℕ,
    k ≤ c*r ∧ m ≤ 2^r ∧ 2^r ≤ c*r*d ∧ SparseOne (m+k*(r*2^r)) (gaugeBudget c k r) d

theorem poly_from_fixed (h : FixedSupply) (hll : HLL) : PolySupply := by
  obtain ⟨c,hc⟩ := h
  obtain ⟨H,hh⟩ := hll
  refine ⟨20*(c+H+1),12,?_⟩
  filter_upwards [hc,eventually_ge_atTop 1] with r hr h1
  obtain ⟨k,m,d,hk,hm,hd,hs⟩ := hr
  obtain ⟨hb,hn,hz⟩ := scale_bounds (H:=H) h1 le_rfl hk hm (n:=m+k*(r*2^r)) le_rfl
  obtain ⟨d',he,ho⟩ := hh _ _ _ hb hs
  refine ⟨d',?_,standard_monotone ho hn⟩
  apply hd.trans
  apply le_trans (Nat.mul_le_mul_left (c*r) he)
  rw [← mul_assoc]
  exact Nat.mul_le_mul_right _ hz

theorem fixed_from_pk (pk : PK) : FixedSupply := by
  obtain ⟨c,hc⟩ := pk
  refine ⟨c,?_⟩
  filter_upwards [hc] with r hr
  obtain ⟨I,fI,iI,k,d,U,N,X,Z,hm,hk,hd,hu,hk',hX,hZ,hx,hz,hdx,hdz⟩ := hr
  obtain ⟨D,ad,md,fd,⟨o⟩⟩ := sparse_fix U N hu hk' hm X Z hX hZ hx hz hdx hdz
  refine ⟨k,_,d,hk,hm,hd,D,ad,md,fd,o.vec,o.cov,o.wtX,o.X,o.Z,o.U,o.N,o.xSpan,o.zSpan,?_⟩
  have hs : budget k r c ≤ gaugeBudget c k r := by
    unfold budget gaugeBudget
    rw [← mul_assoc 4 c c]
    omega
  have ht := o.total.trans hs
  exact ⟨by have := o.length; omega,o.coord,o.commute,o.dimension,
    o.xSparse.weaken hs (by omega),o.zSparse.weaken hs (by omega),o.xDistance,o.zDistance⟩

theorem transfer (pk : PK) (hll : HLL) : PolySupply :=
  poly_from_fixed (fixed_from_pk pk) hll

end B03a.Gauge
