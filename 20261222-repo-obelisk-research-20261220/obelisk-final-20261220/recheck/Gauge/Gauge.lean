import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.Abel

/-!
# Simultaneous logical fixing for a binary CSS code

Write a CSS code as U ≤ N inside D. U is the X stabilizer, N the X
normalizer, Nᵒ the Z stabilizer and Uᵒ the Z normalizer. Z operators
are covectors. The physical X coordinates split into D (data) and E (edges).
A single linear map T handles every component at once and may sum
overlapping contributions to the same data site.
-/

noncomputable section
namespace B03a.Gauge
open Module
variable {F : Type} [Field F]

variable {D E W : Type} [AddCommGroup D] [Module F D] [AddCommGroup E] [Module F E]
  [AddCommGroup W] [Module F W]
variable (T : W →ₗ[F] D) (cut : W →ₗ[F] E) (U N : Submodule F D)

/-- Add all stars and retain old X rows. -/
def stars : Submodule F (D × E) :=
  U.map (LinearMap.inl F D E) ⊔ (T.prod cut).range

theorem mem_stars {x : D} {e : E} :
    (x,e) ∈ stars T cut U ↔ ∃ u ∈ U, ∃ a, u + T a = x ∧ cut a = e := by
  constructor
  · intro h
    obtain ⟨_, ⟨u, hu, rfl⟩, _, ⟨a, rfl⟩, ha⟩ := Submodule.mem_sup.mp h
    exact ⟨u, hu, a, congrArg Prod.fst ha, by simpa using congrArg Prod.snd ha⟩
  · rintro ⟨u, hu, a, rfl, rfl⟩
    exact Submodule.mem_sup.mpr
      ⟨_, ⟨u, hu, rfl⟩, _, ⟨a, rfl⟩, by simp⟩

theorem old_mem {x : D} (hx : x ∈ U) : (x,0) ∈ stars T cut U :=
  (mem_stars ..).mpr ⟨x, hx, 0, by simp⟩

theorem star_mem (a : W) : (T a,cut a) ∈ stars T cut U :=
  (mem_stars ..).mpr ⟨0, U.zero_mem, a, by simp⟩

theorem stars_mono (h : U ≤ N) : stars T cut U ≤ stars T cut N :=
  sup_le_sup (Submodule.map_mono h) le_rfl

/-- Only images of zero cuts can act on data alone. -/
theorem data_iff {x : D} :
    (x,0) ∈ stars T cut U ↔ x ∈ U ⊔ cut.ker.map T := by
  rw [mem_stars, Submodule.mem_sup]
  constructor
  · rintro ⟨u,hu,a,hx,ha⟩
    exact ⟨u, hu, _, ⟨a,ha,rfl⟩, hx⟩
  · rintro ⟨u,hu,_,⟨a,ha,rfl⟩,hx⟩
    exact ⟨u,hu,a,hx,ha⟩

def dataZ : Dual F (D × E) →ₗ[F] Dual F D := (LinearMap.inl F D E).dualMap
def edgeZ : Dual F E →ₗ[F] Dual F (D × E) := (LinearMap.snd F D E).dualMap

theorem z_iff {z : Dual F (D × E)} :
    z ∈ (stars T cut N).dualAnnihilator ↔
      dataZ z ∈ N.dualAnnihilator ∧ ∀ a, z (T a, cut a) = 0 := by
  rw [Submodule.mem_dualAnnihilator, Submodule.mem_dualAnnihilator]
  constructor
  · intro h
    exact ⟨fun x hx => h _ (old_mem T cut N hx), fun a => h _ (star_mem T cut N a)⟩
  · rintro ⟨hd,ha⟩ ⟨x,e⟩ hx
    obtain ⟨u,hu,a,rfl,rfl⟩ := (mem_stars ..).mp hx
    have h : z (u,0) = 0 := hd u hu
    simpa using (show z ((u, (0:E)) + (T a,cut a)) = 0 by rw [map_add, h, ha, zero_add])

/-- Each old row extends whenever every imposed data action normalizes old Z. -/
theorem extend_row [CharP F 2] (hfix : cut.ker.map T ≤ N)
    (z : Dual F D) (hz : z ∈ N.dualAnnihilator) :
    ∃ p : Dual F E, ∀ a, (z.coprod p) (T a, cut a) = 0 := by
  have h : T.dualMap z ∈ cut.dualMap.range := by
    apply (LinearMap.range_dualMap_eq_dualAnnihilator_ker cut).ge
    rw [Submodule.mem_dualAnnihilator]
    exact fun a ha => (Submodule.mem_dualAnnihilator _).mp hz _ (hfix ⟨a,ha,rfl⟩)
  obtain ⟨p,hp⟩ := h
  refine ⟨p, fun a => ?_⟩
  have ha : p (cut a) = z (T a) := DFunLike.congr_fun hp a
  rw [LinearMap.coprod_apply]
  exact (congrArg (z (T a) + ·) ha).trans (CharTwo.add_self_eq_zero _)

/-- A pure edge row commuting with all stars is exactly a cycle. -/
theorem pure_cycle {z : Dual F (D × E)} (hz : dataZ z = 0)
    (hstar : ∀ a, z (T a,cut a) = 0) :
    z ∈ cut.range.dualAnnihilator.map edgeZ := by
  let p := (LinearMap.inr F D E).dualMap z
  have split (x : D) (e : E) : z (x,e) = p e := by
    have h : z (x,0) = 0 := DFunLike.congr_fun hz x
    simpa [p] using (show z ((x,(0:E)) + (0,e)) = z (0,e) by rw [map_add, h, zero_add])
  refine ⟨p, (Submodule.mem_dualAnnihilator _).mpr ?_, ?_⟩
  · rintro _ ⟨a,rfl⟩
    exact (split _ _).symm.trans (hstar a)
  · apply LinearMap.ext
    rintro ⟨x,e⟩
    exact (split x e).symm

/-- Even for dependent old checks and nonlinear choices of their extensions,
the generated Z space is precisely the annihilator of the enlarged normalizer. -/
theorem z_span {ι κ : Type} (rows : ι → Dual F (D × E)) (cycles : κ → Dual F E)
    (hdata : Submodule.span F (Set.range (dataZ ∘ rows)) = N.dualAnnihilator)
    (hstar : ∀ i a, rows i (T a,cut a) = 0)
    (hcycles : Submodule.span F (Set.range cycles) = cut.range.dualAnnihilator) :
    Submodule.span F (Set.range rows) ⊔
      (Submodule.span F (Set.range cycles)).map edgeZ =
      (stars T cut N).dualAnnihilator := by
  have hd : (Submodule.span F (Set.range rows)).map dataZ = N.dualAnnihilator := by
    rw [Submodule.map_span, ← Set.range_comp, hdata]
  have hr : Submodule.span F (Set.range rows) ≤ (stars T cut N).dualAnnihilator := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i,rfl⟩
    apply (z_iff ..).mpr
    exact ⟨hdata ▸ Submodule.subset_span (Set.mem_range_self (f := dataZ ∘ rows) i), hstar i⟩
  rw [hcycles]
  apply le_antisymm
  · refine sup_le hr ?_
    rintro _ ⟨p,hp,rfl⟩
    apply (z_iff ..).mpr
    exact ⟨(Submodule.mem_dualAnnihilator _).mpr (fun _ _ => map_zero p),
      fun a => (Submodule.mem_dualAnnihilator _).mp hp _ ⟨a,rfl⟩⟩
  · intro z hz
    have hz' := (z_iff ..).mp hz
    obtain ⟨r,hr',he⟩ := Submodule.mem_map.mp (hd.symm ▸ hz'.1 :
      dataZ z ∈ (Submodule.span F (Set.range rows)).map dataZ)
    refine Submodule.mem_sup.mpr ⟨r,hr',z-r,?_,add_sub_cancel ..⟩
    exact pure_cycle T cut (by rw [map_sub,he,sub_self])
      (fun a => by rw [LinearMap.sub_apply,hz'.2,(z_iff ..).mp (hr hr') |>.2,sub_self])

/-- Data classes surject onto all new logical classes. By data_iff the kernel
on the old normalizer is U plus the imposed support span. -/
theorem logical_image :
    (stars T cut N).map (stars T cut U).mkQ =
      N.map ((stars T cut U).mkQ.comp (LinearMap.inl F D E)) := by
  apply le_antisymm
  · rintro _ ⟨⟨x,e⟩,hx,rfl⟩
    obtain ⟨u,hu,a,rfl,rfl⟩ := (mem_stars ..).mp hx
    refine ⟨u,hu,?_⟩
    have h : (stars T cut U).mkQ (T a,cut a) = 0 :=
      (Submodule.Quotient.mk_eq_zero _).mpr (star_mem T cut U a)
    have he : (u + T a,cut a) = (u,(0:E)) + (T a,cut a) := by simp
    rw [he, map_add, h, add_zero]
    rfl
  · rintro _ ⟨x,hx,rfl⟩
    exact ⟨_, old_mem T cut N hx, rfl⟩

section Rank
variable [FiniteDimensional F D] [FiniteDimensional F E]

omit [FiniteDimensional F E] in
theorem rank_map (f : D →ₗ[F] E) :
    finrank F (U.map f) + finrank F (U ⊓ f.ker : Submodule F D) = finrank F U := by
  have h := (f.domRestrict U).finrank_range_add_finrank_ker
  rw [LinearMap.range_domRestrict, LinearMap.ker_domRestrict,
    ← Submodule.finrank_map_subtype_eq, Submodule.map_comap_eq, Submodule.range_subtype] at h
  exact h

theorem rank_mod (B : Submodule F D) :
    finrank F (U ⊔ B : Submodule F D) = finrank F U + finrank F (B.map U.mkQ) := by
  have h := rank_map B U.mkQ
  rw [Submodule.ker_mkQ, inf_comm] at h
  have g := Submodule.finrank_sup_add_finrank_inf_eq U B
  omega

theorem rank_stars :
    finrank F (stars T cut U) =
      finrank F cut.range + (finrank F U + finrank F ((cut.ker.map T).map U.mkQ)) := by
  have h := rank_map (stars T cut U) (LinearMap.snd F D E)
  have ran : (stars T cut U).map (LinearMap.snd F D E) = cut.range := by
    apply le_antisymm
    · rintro _ ⟨⟨x,e⟩,hx,rfl⟩
      obtain ⟨u,hu,a,rfl,rfl⟩ := (mem_stars ..).mp hx
      exact ⟨a,rfl⟩
    · rintro _ ⟨a,rfl⟩
      exact ⟨_,star_mem T cut U a,rfl⟩
  let B : Submodule F D := U ⊔ cut.ker.map T
  have ker : stars T cut U ⊓ (LinearMap.snd F D E).ker =
      ((LinearMap.inl F D E).domRestrict B).range := by
    ext ⟨x,e⟩
    constructor
    · rintro ⟨hx,he⟩
      change e = 0 at he
      subst e
      exact ⟨⟨x,(data_iff ..).mp hx⟩,rfl⟩
    · rintro ⟨⟨u,hu⟩,he⟩
      rw [← he]
      exact ⟨(data_iff ..).mpr hu,rfl⟩
  have hinj : Function.Injective ((LinearMap.inl F D E).domRestrict B) :=
    LinearMap.inl_injective.comp B.subtype_injective
  rw [ran,ker, LinearMap.finrank_range_of_inj hinj] at h
  rw [← h, ← rank_mod]

theorem rank_normalizer (hfix : cut.ker.map T ≤ N) :
    finrank F (stars T cut N) = finrank F cut.range + finrank F N := by
  rw [rank_stars, ← rank_mod, sup_eq_left.mpr hfix]

theorem rank_Z (hfix : cut.ker.map T ≤ N) :
    finrank F (stars T cut N).dualAnnihilator + finrank F cut.range =
      finrank F N.dualAnnihilator + finrank F E := by
  have h := Subspace.finrank_add_finrank_dualAnnihilator_eq (stars T cut N)
  rw [finrank_prod, rank_normalizer T cut N hfix] at h
  have g := Subspace.finrank_add_finrank_dualAnnihilator_eq N
  omega

/-- The logical loss counts the span modulo U, including repeated constraints. -/
theorem rank_logical (hcss : U ≤ N) (hfix : cut.ker.map T ≤ N) :
    finrank F ((stars T cut N).map (stars T cut U).mkQ) +
      finrank F ((cut.ker.map T).map U.mkQ) = finrank F (N.map U.mkQ) := by
  have h := rank_mod (stars T cut U) (stars T cut N)
  rw [sup_eq_right.mpr (stars_mono T cut U N hcss),
    rank_normalizer T cut N hfix, rank_stars] at h
  have g := rank_mod U N
  rw [sup_eq_right.mpr hcss] at g
  omega

/-- One encoded qubit remains after fixing K-1 independent classes. -/
theorem rank_one {ι : Type} [Fintype ι] (s : ι → D)
    (hcss : U ≤ N) (hs : ∀ i, s i ∈ N)
    (hcomponents : cut.ker.map T = Submodule.span F (Set.range s))
    (hind : LinearIndependent F (U.mkQ ∘ s))
    (hK : finrank F (N.map U.mkQ) = Fintype.card ι + 1) :
    finrank F ((stars T cut N).map (stars T cut U).mkQ) = 1 := by
  have hfix : cut.ker.map T ≤ N := by
    rw [hcomponents, Submodule.span_le]
    rintro _ ⟨i,rfl⟩
    exact hs i
  have h := rank_logical T cut U N hcss hfix
  rw [hcomponents, Submodule.map_span, ← Set.range_comp, finrank_span_eq_card hind, hK] at h
  omega

end Rank

/-- A lower bound on every nontrivial class representative. -/
def DistanceAtLeast {H : Type} [AddCommGroup H] [Module F H]
    (A B : Submodule F H) (wt : H → ℕ) (d : ℕ) : Prop :=
  ∀ x ∈ B, x ∉ A → d ≤ wt x

/-- The only metric hypothesis on the combined graph. For each cut choose a
preimage whose data weight is at most the weight of the cut. -/
def CheapCuts (w : D → ℕ) (v : E → ℕ) : Prop :=
  ∀ e ∈ cut.range, ∃ a, cut a = e ∧ w (T a) ≤ v e

theorem distance_X (hfix : cut.ker.map T ≤ N)
    (w : D → ℕ) (v : E → ℕ) (tri : ∀ x y, w (x-y) ≤ w x + w y)
    (cheap : CheapCuts T cut w v) {d : ℕ} (hd : DistanceAtLeast U N w d) :
    DistanceAtLeast (stars T cut U) (stars T cut N).dualAnnihilator.dualCoannihilator
      (fun q => w q.1 + v q.2) d := by
  rw [Subspace.dualAnnihilator_dualCoannihilator_eq]
  rintro ⟨x,e⟩ hx hlog
  have he : e ∈ cut.range := by
    obtain ⟨_,_,a,_,ha⟩ := (mem_stars ..).mp hx
    exact ⟨a,ha⟩
  obtain ⟨a,ha,hw⟩ := cheap e he
  have hx' : (x-T a,0) ∈ stars T cut N := by
    simpa [ha] using (stars T cut N).sub_mem hx (star_mem T cut N a)
  have hn : x-T a ∈ N := (sup_le le_rfl hfix) ((data_iff ..).mp hx')
  have hu : x-T a ∉ U := by
    intro h
    apply hlog
    simpa [ha] using (stars T cut U).add_mem (old_mem T cut U h) (star_mem T cut U a)
  exact (hd _ hn hu).trans ((tri x (T a)).trans (Nat.add_le_add_left hw _))

theorem distance_Z (w : Dual F D → ℕ) (v : Dual F (D × E) → ℕ)
    (proj : ∀ z, w (dataZ z) ≤ v z) {d : ℕ}
    (hd : DistanceAtLeast N.dualAnnihilator U.dualAnnihilator w d) :
    DistanceAtLeast (stars T cut N).dualAnnihilator
      (stars T cut U).dualAnnihilator v d := by
  intro z hz hlog
  obtain ⟨hu,hs⟩ := (z_iff ..).mp hz
  have hn : dataZ z ∉ N.dualAnnihilator :=
    fun h => hlog ((z_iff ..).mpr ⟨h,hs⟩)
  exact (hd _ hu hn).trans (proj z)

/-- Combine two vertex sets on disjoint edge sets. There is no disjointness
condition on T₁ and T₂. Iteration covers arbitrary finite collections. -/
theorem join_cuts {A B : Type} [AddCommGroup A] [Module F A]
    [AddCommGroup B] [Module F B] (T₂ : A →ₗ[F] D) (cut₂ : A →ₗ[F] B)
    (w : D → ℕ) (v : E → ℕ) (v₂ : B → ℕ) (tri : ∀ x y, w (x+y) ≤ w x + w y)
    (h : CheapCuts T cut w v) (h₂ : CheapCuts T₂ cut₂ w v₂) :
    CheapCuts (T.coprod T₂) (cut.prodMap cut₂) w (fun e => v e.1 + v₂ e.2) := by
  rintro _ ⟨⟨a,b⟩,rfl⟩
  obtain ⟨x,hx,hx'⟩ := h _ ⟨a,rfl⟩
  obtain ⟨y,hy,hy'⟩ := h₂ _ ⟨b,rfl⟩
  refine ⟨(x,y), Prod.ext hx hy, ?_⟩
  exact (tri (T x) (T₂ y)).trans (Nat.add_le_add hx' hy')

theorem join_fixed {A B : Type} [AddCommGroup A] [Module F A]
    [AddCommGroup B] [Module F B] (T₂ : A →ₗ[F] D) (cut₂ : A →ₗ[F] B) :
    (cut.prodMap cut₂).ker.map (T.coprod T₂) = cut.ker.map T ⊔ cut₂.ker.map T₂ := by
  apply le_antisymm
  · rintro _ ⟨⟨a,b⟩,hab,rfl⟩
    change (cut a,cut₂ b) = (0,0) at hab
    exact Submodule.mem_sup.mpr ⟨_,⟨a,congrArg Prod.fst hab,rfl⟩,
      _,⟨b,congrArg Prod.snd hab,rfl⟩,rfl⟩
  · intro x hx
    obtain ⟨_,⟨a,ha,rfl⟩,_,⟨b,hb,rfl⟩,rfl⟩ := Submodule.mem_sup.mp hx
    exact ⟨(a,b), Prod.ext ha hb, rfl⟩

end B03a.Gauge


/-! Recursive proof of cut expansion, connectedness and generation by squares.
A cube in dimension r+1 is two copies of the r-cube with one vertical edge
at every old vertex. Orient vertical edges from the first to the second copy.
-/

namespace B03a.Gauge
open Module

variable {F W E : Type} [Field F] [AddCommGroup W] [Module F W] [AddCommGroup E] [Module F E]

def doubleCut (c : W →ₗ[F] E) : (W × W) →ₗ[F] ((E × E) × W) :=
  (c.prodMap c).prod (LinearMap.fst F W W - LinearMap.snd F W W)

theorem doubleCut_apply (c : W →ₗ[F] E) (x y : W) :
    doubleCut c (x,y) = ((c x,c y),x-y) := rfl

theorem doubleKernel (c : W →ₗ[F] E) (one : W)
    (h : c.ker = Submodule.span F {one}) :
    (doubleCut c).ker = Submodule.span F {(one,one)} := by
  ext ⟨x,y⟩
  rw [LinearMap.mem_ker, doubleCut_apply, Submodule.mem_span_singleton]
  constructor
  · intro he
    have hx : c x = 0 := congrArg (fun q => q.1.1) he
    have hy : x = y := sub_eq_zero.mp (congrArg Prod.snd he)
    obtain ⟨a,ha⟩ := Submodule.mem_span_singleton.mp
      (show x ∈ Submodule.span F {one} from h ▸ (show x ∈ c.ker from hx))
    exact ⟨a,Prod.ext ha (ha.trans hy)⟩
  · rintro ⟨a,ha⟩
    have hx : a • one = x := congrArg Prod.fst ha
    have hy : a • one = y := congrArg Prod.snd ha
    have h1 : c one = 0 :=
      show one ∈ c.ker from h.symm ▸ Submodule.mem_span_singleton_self _
    simp [← hx, ← hy, h1]

/-- Weight identities needed by the cut induction. -/
structure Expands (c : W →ₗ[F] E) (one : W) (n : ℕ) (w : W → ℕ) (v : E → ℕ) : Prop where
  complement : ∀ a, w a + w (a-one) = n
  diff : ∀ a b, w a ≤ w b + w (a-b) ∧ w b ≤ w a + w (a-b)
  bound : ∀ a, w a ≤ v (c a) ∨ w (a-one) ≤ v (c a)

theorem Expands.double {c : W →ₗ[F] E} {one : W} {n : ℕ} {w : W → ℕ} {v : E → ℕ}
    (h : Expands c one n w v) :
    Expands (doubleCut c) (one,one) (n+n) (fun a => w a.1 + w a.2)
      (fun e => v e.1.1 + v e.1.2 + w e.2) where
  complement := by
    rintro ⟨x,y⟩
    have hx := h.complement x
    have hy := h.complement y
    change w x + w y + (w (x-one) + w (y-one)) = _
    omega
  diff := by
    rintro ⟨x,y⟩ ⟨a,b⟩
    have hx := h.diff x a
    have hy := h.diff y b
    simp only [Prod.fst_sub, Prod.snd_sub]
    omega
  bound := by
    rintro ⟨x,y⟩
    simp only [Prod.fst_sub, Prod.snd_sub, doubleCut_apply]
    have hx := h.complement x
    have hy := h.complement y
    have hd := h.diff x y
    have bx := h.bound x
    have by' := h.bound y
    omega

theorem Expands.cheap {D : Type} [AddCommGroup D] [Module F D]
    {c : W →ₗ[F] E} {one : W} {n : ℕ} {w : W → ℕ} {v : E → ℕ}
    (h : Expands c one n w v) (h1 : c one = 0)
    (T : W →ₗ[F] D) (wd : D → ℕ) (ht : ∀ x, wd (T x) ≤ w x) :
    CheapCuts T c wd v := by
  rintro _ ⟨a,rfl⟩
  rcases h.bound a with ha|ha
  · exact ⟨a,rfl,(ht a).trans ha⟩
  · exact ⟨a-one, by rw [map_sub,h1,sub_zero], (ht _).trans ha⟩

/-- Evaluate the circulation around the square indexed by a lower edge.
For a coordinate covector, this is one horizontal edge per copy and two
vertical edges. -/
def square (c : W →ₗ[F] E) : Dual F E →ₗ[F] Dual F ((E × E) × W) :=
  ((LinearMap.fst F E E - LinearMap.snd F E E).coprod (-c)).dualMap

def lower (F E W : Type) [Field F] [AddCommGroup E] [Module F E]
    [AddCommGroup W] [Module F W] : Dual F E →ₗ[F] Dual F ((E × E) × W) :=
  ((LinearMap.fst F E E).comp (LinearMap.fst F (E × E) W)).dualMap

theorem square_apply (c : W →ₗ[F] E) (p : Dual F E) (x y : E) (z : W) :
    square c p ((x,y),z) = p (x - y - c z) := by
  simp [square,sub_eq_add_neg]

theorem lower_apply (p : Dual F E) (x y : E) (z : W) :
    lower F E W p ((x,y),z) = p x := rfl

/-- It suffices to keep faces from the lower half and all vertical squares. -/
theorem doubleCycles (c : W →ₗ[F] E) :
    (doubleCut c).range.dualAnnihilator =
      c.range.dualAnnihilator.map (lower F E W) ⊔ (square c).range := by
  apply le_antisymm
  · intro z hz
    have h (a b : W) : z ((c a,c b),a-b) = 0 :=
      (Submodule.mem_dualAnnihilator _).mp hz _ ⟨(a,b),rfl⟩
    let diag : E →ₗ[F] ((E × E) × W) :=
      ((LinearMap.id : E →ₗ[F] E).prod LinearMap.id).prod 0
    let second : E →ₗ[F] ((E × E) × W) := (LinearMap.inr F E E).prod 0
    refine Submodule.mem_sup.mpr ⟨_, ⟨diag.dualMap z,?_,rfl⟩,
      _,⟨-second.dualMap z,rfl⟩,?_⟩
    · apply (Submodule.mem_dualAnnihilator _).mpr
      rintro _ ⟨a,rfl⟩
      change z ((c a,c a),0) = 0
      simpa using h a a
    · apply LinearMap.ext
      rintro ⟨⟨x,y⟩,a⟩
      rw [LinearMap.add_apply, lower_apply, square_apply]
      change z ((x,x),0) + -z ((0,x-y-c a),0) = _
      have hv : z ((0,c a),-a) = 0 := by simpa using h 0 a
      have he : ((x,x),(0:W)) - ((0,x-y-c a),0) - ((0,c a),-a) = ((x,y),a) := by
        ext <;> simp; abel
      have hh := congrArg z he
      rw [map_sub, map_sub, hv, sub_zero] at hh
      exact (sub_eq_add_neg ..).symm.trans hh
  · refine sup_le ?_ ?_
    · rintro _ ⟨p,hp,rfl⟩
      apply (Submodule.mem_dualAnnihilator _).mpr
      rintro _ ⟨⟨a,b⟩,rfl⟩
      exact (Submodule.mem_dualAnnihilator _).mp hp _ ⟨a,rfl⟩
    · rintro _ ⟨p,rfl⟩
      apply (Submodule.mem_dualAnnihilator _).mpr
      rintro _ ⟨⟨a,b⟩,rfl⟩
      rw [doubleCut_apply,square_apply,map_sub c,sub_self,map_zero]

def both (A : Set (Dual F E)) (B : Set (Dual F W)) : Set (Dual F (E × W)) :=
  (LinearMap.fst F E W).dualMap '' A ∪ (LinearMap.snd F E W).dualMap '' B

theorem span_both {A : Set (Dual F E)} {B : Set (Dual F W)}
    (hA : Submodule.span F A = ⊤) (hB : Submodule.span F B = ⊤) :
    Submodule.span F (both A B) = ⊤ := by
  rw [both,Submodule.span_union,← Submodule.map_span,← Submodule.map_span,hA,hB,
    Submodule.map_top,Submodule.map_top]
  apply top_unique
  intro p _
  refine Submodule.mem_sup.mpr ⟨_,⟨(LinearMap.inl F E W).dualMap p,rfl⟩,
    _,⟨(LinearMap.inr F E W).dualMap p,rfl⟩,?_⟩
  apply LinearMap.ext
  rintro ⟨x,y⟩
  change p (x,0) + p (0,y) = p (x,y)
  rw [← map_add]
  simp

/-- A recursive certificate. 'vertex' and 'edge' hold the coordinate covectors.
'faces' need only include a spanning subset of the squares. -/
structure Cube (F : Type) [Field F] where
  V : Type
  E : Type
  [vadd : AddCommGroup V]
  [vmod : Module F V]
  [eadd : AddCommGroup E]
  [emod : Module F E]
  [vfin : FiniteDimensional F V]
  [efin : FiniteDimensional F E]
  cut : V →ₗ[F] E
  one : V
  size : ℕ
  w : V → ℕ
  v : E → ℕ
  vertex : Set (Dual F V)
  edge : Set (Dual F E)
  faces : Set (Dual F E)
  spanV : Submodule.span F vertex = ⊤
  spanE : Submodule.span F edge = ⊤
  spanFaces : Submodule.span F faces = cut.range.dualAnnihilator
  connected : cut.ker = Submodule.span F {one}
  expansion : Expands cut one size w v

attribute [instance] Cube.vadd Cube.vmod Cube.eadd Cube.emod Cube.vfin Cube.efin

def Cube.double (C : Cube F) : Cube F where
  V := C.V × C.V
  E := (C.E × C.E) × C.V
  cut := doubleCut C.cut
  one := (C.one,C.one)
  size := C.size + C.size
  w := fun a => C.w a.1 + C.w a.2
  v := fun e => C.v e.1.1 + C.v e.1.2 + C.w e.2
  vertex := both C.vertex C.vertex
  edge := both (both C.edge C.edge) C.vertex
  faces := lower F C.E C.V '' C.faces ∪ square C.cut '' C.edge
  spanV := span_both C.spanV C.spanV
  spanE := span_both (span_both C.spanE C.spanE) C.spanV
  spanFaces := by
    rw [Submodule.span_union, ← Submodule.map_span, ← Submodule.map_span,
      C.spanFaces, C.spanE, Submodule.map_top, doubleCycles]
  connected := doubleKernel C.cut C.one C.connected
  expansion := C.expansion.double

abbrev Bit := ZMod 2

theorem bit_cases (x : Bit) : x = 0 ∨ x = 1 := by
  have h := ZMod.val_lt x
  have g : x.val = 0 ∨ x.val = 1 := by omega
  rcases g with g|g
  · exact Or.inl (ZMod.val_injective 2 g)
  · exact Or.inr (ZMod.val_injective 2 g)

theorem bit_expands : Expands (0 : Bit →ₗ[Bit] (Fin 0 → Bit)) 1 1 ZMod.val (fun _ => 0) where
  complement := by
    intro a
    rcases bit_cases a with rfl|rfl <;> simp [CharTwo.neg_eq,ZMod.val_one]
  diff := by
    intro a b
    rcases bit_cases a with rfl|rfl <;> rcases bit_cases b with rfl|rfl <;>
      simp [CharTwo.neg_eq,ZMod.val_one]
  bound := by
    intro a
    rcases bit_cases a with rfl|rfl <;> simp

def point : Cube Bit where
  V := Bit
  E := Fin 0 → Bit
  cut := 0
  one := 1
  size := 1
  w := ZMod.val
  v := fun _ => 0
  vertex := {LinearMap.id}
  edge := ∅
  faces := ∅
  spanV := by
    apply top_unique
    intro p _
    apply Submodule.mem_span_singleton.mpr
    refine ⟨p 1,?_⟩
    apply LinearMap.ext
    intro x
    change p 1 * x = p x
    rw [mul_comm, ← smul_eq_mul, ← map_smul, smul_eq_mul, mul_one]
  spanE := by
    apply top_unique
    intro p _
    have hp : p = 0 := by
      apply LinearMap.ext
      intro x
      rw [Subsingleton.elim x 0, map_zero, map_zero]
    rw [hp]
    exact Submodule.zero_mem _
  spanFaces := by
    apply le_antisymm
    · simp
    · intro p _
      have hp : p = 0 := by
        apply LinearMap.ext
        intro x
        rw [Subsingleton.elim x 0,map_zero,map_zero]
      rw [hp]
      exact Submodule.zero_mem _
  connected := by
    ext x
    exact ⟨fun _ => Submodule.mem_span_singleton.mpr ⟨x,by simp⟩, fun _ => rfl⟩
  expansion := bit_expands

def cube : ℕ → Cube Bit
  | 0 => point
  | r+1 => (cube r).double

theorem cube_size (r : ℕ) : (cube r).size = 2^r := by
  induction r with
  | zero => rfl
  | succ r ih =>
    change (cube r).size + (cube r).size = _
    rw [ih,pow_succ,mul_two]

theorem cube_vertices (r : ℕ) : finrank Bit (cube r).V = 2^r := by
  induction r with
  | zero =>
    change finrank Bit Bit = _
    simp
  | succ r ih =>
    change finrank Bit ((cube r).V × (cube r).V) = _
    rw [finrank_prod,ih,pow_succ,mul_two]

theorem cube_edges (r : ℕ) : 2 * finrank Bit (cube r).E = r * 2^r := by
  induction r with
  | zero =>
    change 2 * finrank Bit (Fin 0 → Bit) = _
    simp
  | succ r ih =>
    change 2 * finrank Bit (((cube r).E × (cube r).E) × (cube r).V) = _
    rw [finrank_prod,finrank_prod,cube_vertices,pow_succ,← mul_assoc, Nat.succ_mul r, ← ih]
    omega

theorem cube_one_ne (r : ℕ) : (cube r).one ≠ 0 := by
  induction r with
  | zero => exact one_ne_zero (α := Bit)
  | succ r ih =>
    intro h
    exact ih (congrArg (fun p : (cube r).V × (cube r).V => p.1) h)

theorem cube_rank (r : ℕ) : finrank Bit (cube r).cut.range + 1 = 2^r := by
  have h := (cube r).cut.finrank_range_add_finrank_ker
  rw [(cube r).connected, finrank_span_singleton (cube_one_ne r), cube_vertices] at h
  exact h

theorem Cube.fixed {D : Type} [AddCommGroup D] [Module F D]
    (C : Cube F) (T : C.V →ₗ[F] D) :
    C.cut.ker.map T = Submodule.span F {T C.one} := by
  rw [C.connected, Submodule.map_span, Set.image_singleton]

theorem Cube.cheap {D : Type} [AddCommGroup D] [Module F D]
    (C : Cube F) (T : C.V →ₗ[F] D) (wd : D → ℕ) (ht : ∀ x, wd (T x) ≤ C.w x) :
    CheapCuts T C.cut wd C.v := by
  exact C.expansion.cheap
    (show C.one ∈ C.cut.ker from C.connected.symm ▸ Submodule.mem_span_singleton_self _)
    T wd ht

theorem join_cycles {A B : Type} [AddCommGroup A] [Module F A]
    [AddCommGroup B] [Module F B] (c : W →ₗ[F] E) (d : A →ₗ[F] B)
    (S : Set (Dual F E)) (R : Set (Dual F B))
    (hs : Submodule.span F S = c.range.dualAnnihilator)
    (hr : Submodule.span F R = d.range.dualAnnihilator) :
    Submodule.span F (both S R) = (c.prodMap d).range.dualAnnihilator := by
  rw [both,Submodule.span_union,← Submodule.map_span,← Submodule.map_span,hs,hr]
  apply le_antisymm
  · refine sup_le ?_ ?_
    · rintro _ ⟨p,hp,rfl⟩
      apply (Submodule.mem_dualAnnihilator _).mpr
      rintro _ ⟨⟨a,b⟩,rfl⟩
      exact (Submodule.mem_dualAnnihilator _).mp hp _ ⟨a,rfl⟩
    · rintro _ ⟨p,hp,rfl⟩
      apply (Submodule.mem_dualAnnihilator _).mpr
      rintro _ ⟨⟨a,b⟩,rfl⟩
      exact (Submodule.mem_dualAnnihilator _).mp hp _ ⟨b,rfl⟩
  · intro p hp
    have h (a b) : p (c a, d b) = 0 :=
      (Submodule.mem_dualAnnihilator _).mp hp _ ⟨(a,b),rfl⟩
    refine Submodule.mem_sup.mpr ⟨_,⟨(LinearMap.inl F E B).dualMap p,?_,rfl⟩,
      _,⟨(LinearMap.inr F E B).dualMap p,?_,rfl⟩,?_⟩
    · apply (Submodule.mem_dualAnnihilator _).mpr
      rintro _ ⟨a,rfl⟩
      change p (c a,0) = 0
      simpa using h a 0
    · apply (Submodule.mem_dualAnnihilator _).mpr
      rintro _ ⟨b,rfl⟩
      change p (0,d b) = 0
      simpa using h 0 b
    · apply LinearMap.ext
      rintro ⟨x,y⟩
      change p (x,0) + p (0,y) = p (x,y)
      rw [← map_add]
      simp

/-- Individual vertex vectors. -/
def sites : (r : ℕ) → Set (cube r).V
  | 0 => {(1:Bit)}
  | r+1 =>
    (LinearMap.inl Bit (cube r).V (cube r).V) '' sites r ∪
    (LinearMap.inr Bit (cube r).V (cube r).V) '' sites r

/-- A vertex may be padded (zero) or carry one data site. The statement even
allows reuse within a component, although this might spoil sparsity. -/
theorem site_bound {D : Type} [AddCommGroup D] [Module Bit D]
    (wd : D → ℕ) (hz : wd 0 = 0) (tri : ∀ x y, wd (x+y) ≤ wd x + wd y)
    (r : ℕ) (T : (cube r).V →ₗ[Bit] D) (ht : ∀ x ∈ sites r, wd (T x) ≤ 1) :
    ∀ x, wd (T x) ≤ (cube r).w x := by
  induction r with
  | zero =>
    change (Bit →ₗ[Bit] D) at T
    change ∀ x : Bit, wd (T x) ≤ ZMod.val x
    intro x
    rcases bit_cases x with rfl|rfl
    · simp [hz]
    · rw [ZMod.val_one]
      exact ht (1:Bit) (Set.mem_singleton (1:Bit))
  | succ r ih =>
    change ((cube r).V × (cube r).V →ₗ[Bit] D) at T
    let i := LinearMap.inl Bit (cube r).V (cube r).V
    let j := LinearMap.inr Bit (cube r).V (cube r).V
    have hi := ih (T.comp i) (fun x hx => ht _ (Or.inl ⟨x,hx,rfl⟩))
    have hj := ih (T.comp j) (fun x hx => ht _ (Or.inr ⟨x,hx,rfl⟩))
    rintro ⟨x,y⟩
    have he : (x,y) = i x + j y := by simp [i,j]
    change wd (T (x,y)) ≤ (cube r).w x + (cube r).w y
    rw [he, map_add]
    exact (tri _ _).trans (Nat.add_le_add (hi x) (hj y))

theorem cube_cheap {D : Type} [AddCommGroup D] [Module Bit D]
    (wd : D → ℕ) (hz : wd 0 = 0) (tri : ∀ x y, wd (x+y) ≤ wd x + wd y)
    (r : ℕ) (T : (cube r).V →ₗ[Bit] D) (ht : ∀ x ∈ sites r, wd (T x) ≤ 1) :
    CheapCuts T (cube r).cut wd (cube r).v :=
  (cube r).cheap T wd (site_bound wd hz tri r T ht)

def join_sites (A : Set W) (B : Set E) (F : Type) [Field F] [Module F W] [Module F E] :
    Set (W × E) := (LinearMap.inl F W E) '' A ∪ (LinearMap.inr F W E) '' B

theorem span_join_sites {A : Set W} {B : Set E}
    (ha : Submodule.span F A = ⊤) (hb : Submodule.span F B = ⊤) :
    Submodule.span F (join_sites A B F) = ⊤ := by
  rw [join_sites,Submodule.span_union,← Submodule.map_span,← Submodule.map_span,ha,hb,
    Submodule.map_top,Submodule.map_top]
  apply top_unique
  rintro ⟨x,y⟩ _
  exact Submodule.mem_sup.mpr ⟨_,⟨x,rfl⟩,_,⟨y,rfl⟩,by simp⟩

theorem span_sites (r : ℕ) : Submodule.span Bit (sites r) = ⊤ := by
  induction r with
  | zero =>
    change Submodule.span Bit {(1:Bit)} = ⊤
    apply top_unique
    intro x _
    exact Submodule.mem_span_singleton.mpr ⟨x,by simp⟩
  | succ r ih => exact span_join_sites ih ih

section Certificate
variable {D : Type} [AddCommGroup D] [Module F D]

/-- A certificate for one component or a disjoint union of components.
The support vectors live in a shared data space. -/
structure Certificate (T : W →ₗ[F] D) (c : W →ₗ[F] E)
    (vertices : Set W) (faces : Set (Dual F E)) (supports : Set D)
    (w : D → ℕ) (v : E → ℕ) : Prop where
  spanning : Submodule.span F vertices = ⊤
  cycles : Submodule.span F faces = c.range.dualAnnihilator
  fixed : c.ker.map T = Submodule.span F supports
  cheap : CheapCuts T c w v

theorem Certificate.join {A B : Type} [AddCommGroup A] [Module F A]
    [AddCommGroup B] [Module F B]
    {T : W →ₗ[F] D} {c : W →ₗ[F] E} {T' : A →ₗ[F] D} {c' : A →ₗ[F] B}
    {X : Set W} {Y : Set A} {P : Set (Dual F E)} {Q : Set (Dual F B)}
    {S R : Set D} {w : D → ℕ} {v : E → ℕ} {v' : B → ℕ}
    (h : Certificate T c X P S w v) (h' : Certificate T' c' Y Q R w v')
    (tri : ∀ x y, w (x+y) ≤ w x + w y) :
    Certificate (T.coprod T') (c.prodMap c') (join_sites X Y F) (both P Q)
      (S ∪ R) w (fun e => v e.1 + v' e.2) where
  spanning := span_join_sites h.spanning h'.spanning
  cycles := join_cycles c c' P Q h.cycles h'.cycles
  fixed := by rw [join_fixed,h.fixed,h'.fixed,Submodule.span_union]
  cheap := join_cuts T c T' c' w v v' tri h.cheap h'.cheap

def generatedX (T : W →ₗ[F] D) (c : W →ₗ[F] E) (old : Set D) (X : Set W) :=
  Submodule.span F ((LinearMap.inl F D E) '' old ∪ (T.prod c) '' X)

def generatedZ {ι : Type} (rows : ι → Dual F (D × E)) (P : Set (Dual F E)) :=
  Submodule.span F (Set.range rows ∪ edgeZ '' P)

/-- Static CSS surgery from actual generating sets. No hypothesis of
independent generator rows or disjoint data supports is needed. -/
theorem Certificate.fix [FiniteDimensional F D] [FiniteDimensional F E]
    {T : W →ₗ[F] D} {c : W →ₗ[F] E} {X : Set W} {P : Set (Dual F E)}
    {S : Set D} {w : D → ℕ} {v : E → ℕ}
    (cert : Certificate T c X P S w v)
    (U N : Submodule F D) (hcss : U ≤ N) (old : Set D)
    (hX : Submodule.span F old = U)
    {ι : Type} (rows : ι → Dual F (D × E))
    (hZ : Submodule.span F (Set.range (dataZ ∘ rows)) = N.dualAnnihilator)
    (hstar : ∀ i a, rows i (T a,c a) = 0)
    {κ : Type} [Fintype κ] (s : κ → D) (hS : S = Set.range s) (hs : ∀ i, s i ∈ N)
    (hind : LinearIndependent F (U.mkQ ∘ s))
    (hK : finrank F (N.map U.mkQ) = Fintype.card κ + 1)
    (tri : ∀ x y, w (x-y) ≤ w x + w y) (wz : Dual F D → ℕ)
    (vz : Dual F (D × E) → ℕ) (proj : ∀ z, wz (dataZ z) ≤ vz z)
    {dx dz : ℕ} (hdx : DistanceAtLeast U N w dx)
    (hdz : DistanceAtLeast N.dualAnnihilator U.dualAnnihilator wz dz) :
    let A := generatedX T c old X
    let B := generatedZ rows P
    A ≤ B.dualCoannihilator ∧
    finrank F (B.dualCoannihilator.map A.mkQ) = 1 ∧
    DistanceAtLeast A B.dualCoannihilator (fun q => w q.1 + v q.2) dx ∧
    DistanceAtLeast B A.dualAnnihilator vz dz := by
  have ha : generatedX T c old X = stars T c U := by
    rw [generatedX,Submodule.span_union,← Submodule.map_span,← Submodule.map_span,
      hX,cert.spanning,Submodule.map_top,stars]
  have hb : generatedZ rows P = (stars T c N).dualAnnihilator := by
    have hp : Set.range (Subtype.val : P → Dual F E) = P := Subtype.range_coe
    have h := z_span T c N rows (Subtype.val : P → Dual F E) hZ hstar
      (by rw [hp,cert.cycles])
    rw [hp] at h
    rw [generatedZ,Submodule.span_union,← Submodule.map_span,h]
  have hc := cert.fixed
  rw [hS] at hc
  have hfix : c.ker.map T ≤ N := by
    rw [hc,Submodule.span_le]
    rintro _ ⟨i,rfl⟩
    exact hs i
  dsimp only
  rw [ha,hb]
  refine ⟨?_,?_,distance_X T c U N hfix w v tri cert.cheap hdx,
    distance_Z T c U N wz vz proj hdz⟩
  · rw [Subspace.dualAnnihilator_dualCoannihilator_eq]
    exact stars_mono T c U N hcss
  · rw [Subspace.dualAnnihilator_dualCoannihilator_eq]
    exact rank_one T c U N s hcss hs hc hind hK

end Certificate

theorem cube_certificate {D : Type} [AddCommGroup D] [Module Bit D]
    (wd : D → ℕ) (hz : wd 0 = 0) (tri : ∀ x y, wd (x+y) ≤ wd x + wd y)
    (r : ℕ) (T : (cube r).V →ₗ[Bit] D) (ht : ∀ x ∈ sites r, wd (T x) ≤ 1) :
    Certificate T (cube r).cut (sites r) (cube r).faces {T (cube r).one} wd (cube r).v :=
  ⟨span_sites r,(cube r).spanFaces,(cube r).fixed T,cube_cheap wd hz tri r T ht⟩

end B03a.Gauge

namespace B03a.Gauge
open Module

variable {F W E D : Type} [Field F] [AddCommGroup W] [Module F W]
    [AddCommGroup E] [Module F E] [AddCommGroup D] [Module F D]

/-- Selecting K-1 independent data classes uses no geometric hypothesis. -/
theorem choose_classes [FiniteDimensional F D] (U N : Submodule F D)
    {k : ℕ} (hk : finrank F (N.map U.mkQ) = k+1) :
    ∃ s : Fin k → D, (∀ i, s i ∈ N) ∧ LinearIndependent F (U.mkQ ∘ s) := by
  let Q := N.map U.mkQ
  let basis := finBasisOfFinrankEq F Q hk
  have h := ((basis.linearIndependent).map' Q.subtype Q.ker_subtype).comp _
    (Fin.castSucc_injective k)
  have he (i : Fin k) : ∃ x ∈ N, U.mkQ x = (basis i.castSucc : D ⧸ U) :=
    Submodule.mem_map.mp (basis i.castSucc).property
  choose s hs heq using he
  refine ⟨s,hs,?_⟩
  have heq' : U.mkQ ∘ s = (Q.subtype ∘ basis) ∘ Fin.castSucc (n := k) := funext heq
  rw [heq']
  exact h

/-- Arbitrary extension exists for an entire generating family. This gives
no congestion estimate on the paths. -/
theorem extend_rows [CharP F 2] (T : W →ₗ[F] D) (c : W →ₗ[F] E)
    (N : Submodule F D) (hfix : c.ker.map T ≤ N)
    {ι : Type} (z : ι → Dual F D) (hz : Submodule.span F (Set.range z) = N.dualAnnihilator) :
    ∃ rows : ι → Dual F (D × E), dataZ ∘ rows = z ∧ ∀ i a, rows i (T a,c a) = 0 := by
  have h (i : ι) := extend_row T c N hfix (z i)
    (hz ▸ Submodule.subset_span (Set.mem_range_self i))
  choose p hp using h
  refine ⟨fun i => (z i).coprod (p i),?_,hp⟩
  funext i
  exact LinearMap.coprod_inl _ _

/-- Put a supplied list of data-site vectors at distinct vertex positions,
padding unused positions with zero. -/
theorem place_sites {M : Type} [AddCommGroup M] [Module Bit M]
    (wd : M → ℕ) (hz : wd 0 = 0) (r : ℕ) (l : List M)
    (hl : l.length ≤ 2^r) (hw : ∀ x ∈ l, wd x ≤ 1) :
    ∃ T : (cube r).V →ₗ[Bit] M, T (cube r).one = l.sum ∧ ∀ x ∈ sites r, wd (T x) ≤ 1 := by
  induction r generalizing l with
  | zero =>
    have hb : wd l.sum ≤ 1 := by
      cases l with
      | nil => simp [hz]
      | cons x xs =>
        have h : xs = [] := by simpa using hl
        subst xs
        simpa using hw x (by simp)
    let T := (LinearMap.id : Bit →ₗ[Bit] Bit).smulRight l.sum
    refine ⟨T, ?_, ?_⟩
    · change T 1 = _
      simp [T]
    · intro x hx
      change x ∈ ({(1:Bit)} : Set Bit) at hx
      have he : x = (1:Bit) := Set.mem_singleton_iff.mp hx
      rw [he]
      change wd (T 1) ≤ 1
      simpa [T] using hb
  | succ r ih =>
    rw [pow_succ] at hl
    obtain ⟨A,ha,hwa⟩ := ih (l.take (2^r)) (by simp)
      (fun x hx => hw x (List.mem_of_mem_take hx))
    obtain ⟨B,hb,hwb⟩ := ih (l.drop (2^r)) (by rw [List.length_drop]; omega)
      (fun x hx => hw x (List.mem_of_mem_drop hx))
    refine ⟨A.coprod B,?_,?_⟩
    · change A (cube r).one + B (cube r).one = _
      rw [ha,hb,← List.sum_append,List.take_append_drop]
    · rintro _ (⟨x,hx,rfl⟩|⟨y,hy,rfl⟩)
      · change wd (A x + B 0) ≤ _
        simpa using hwa x hx
      · change wd (A 0 + B y) ≤ _
        simpa using hwb y hy

end B03a.Gauge

namespace B03a.Gauge
open Module

structure Gadget (M : Type) [AddCommGroup M] [Module Bit M] where
  W : Type
  E : Type
  [wa : AddCommGroup W]
  [wm : Module Bit W]
  [ea : AddCommGroup E]
  [em : Module Bit E]
  [ef : FiniteDimensional Bit E]
  T : W →ₗ[Bit] M
  c : W →ₗ[Bit] E
  X : Set W
  P : Set (Dual Bit E)
  v : E → ℕ

attribute [instance] Gadget.wa Gadget.wm Gadget.ea Gadget.em Gadget.ef

variable {M : Type} [AddCommGroup M] [Module Bit M]

abbrev EmptySpace := Fin 0 → Bit

inductive Hamming : {M : Type} → [AddCommGroup M] → [Module Bit M] → (M → ℕ) → Prop
  | empty : Hamming (fun _ : EmptySpace => 0)
  | bit : Hamming (fun x : Bit => ZMod.val x)
  | pair {M N : Type} [AddCommGroup M] [Module Bit M] [AddCommGroup N] [Module Bit N]
      {w : M → ℕ} {v : N → ℕ} (h : Hamming w) (g : Hamming v) :
      Hamming (fun x : M × N => w x.1 + v x.2)

theorem cube_weight (r : ℕ) : Hamming (cube r).w ∧ Hamming (cube r).v := by
  induction r with
  | zero => exact ⟨.bit,.empty⟩
  | succ r ih => exact ⟨ih.1.pair ih.1,(ih.2.pair ih.2).pair ih.1⟩

def emptyGadget (M : Type) [AddCommGroup M] [Module Bit M] : Gadget M where
  W := EmptySpace
  E := EmptySpace
  T := 0
  c := 0
  X := ∅
  P := ∅
  v := fun _ => 0

theorem empty_certificate (wd : M → ℕ) (hz : wd 0 = 0) :
    let G := emptyGadget M
    Certificate G.T G.c G.X G.P ∅ wd G.v := by
  change Certificate (0 : EmptySpace →ₗ[Bit] M) (0 : EmptySpace →ₗ[Bit] EmptySpace)
    ∅ ∅ ∅ wd (fun _ => 0)
  constructor
  · apply top_unique
    intro x _
    rw [Subsingleton.elim x 0]
    exact Submodule.zero_mem _
  · apply le_antisymm
    · simp
    · intro p _
      have hp : p = 0 := by
        apply LinearMap.ext
        intro x
        rw [Subsingleton.elim x 0,map_zero,map_zero]
      rw [hp]
      exact Submodule.zero_mem _
  · simp
  · rintro _ ⟨x,rfl⟩
    exact ⟨x,rfl,by simp [hz]⟩

/-- Simultaneous construction with one common padded cube dimension. -/
theorem simultaneous (wd : M → ℕ) (hz : wd 0 = 0)
    (tri : ∀ x y, wd (x+y) ≤ wd x + wd y) (r : ℕ)
    {k : ℕ} (s : Fin k → M)
    (reps : ∀ i, ∃ l : List M, l.sum = s i ∧ l.length ≤ 2^r ∧ ∀ x ∈ l, wd x ≤ 1) :
    ∃ G : Gadget M, Certificate G.T G.c G.X G.P (Set.range s) wd G.v ∧
      Hamming G.v ∧ 2 * finrank Bit G.E = k * (r * 2^r) := by
  induction k with
  | zero =>
    refine ⟨emptyGadget M,?_,Hamming.empty,?_⟩
    · rw [Set.range_eq_empty]
      exact empty_certificate wd hz
    · change 2 * finrank Bit (Fin 0 → Bit) = _
      simp
  | succ k ih =>
    obtain ⟨G,hG,hv,hsize⟩ := ih (s ∘ Fin.succ) (fun i => reps i.succ)
    obtain ⟨l,hl,hsize',hw⟩ := reps 0
    obtain ⟨T,hT,ht⟩ := place_sites wd hz r l hsize' hw
    have h := (cube_certificate wd hz tri r T ht).join hG tri
    have heq : {s 0} ∪ Set.range (s ∘ Fin.succ) = Set.range s := by
      apply Set.Subset.antisymm
      · rintro _ (rfl|⟨i,rfl⟩)
        · exact Set.mem_range_self 0
        · exact Set.mem_range_self i.succ
      · rintro _ ⟨i,rfl⟩
        refine Fin.cases ?_ (fun j => ?_) i
        · exact Or.inl rfl
        · exact Or.inr ⟨j,rfl⟩
    rw [hT,hl,heq] at h
    let H : Gadget M := {
      W := (cube r).V × G.W
      E := (cube r).E × G.E
      T := T.coprod G.T
      c := (cube r).cut.prodMap G.c
      X := join_sites (sites r) G.X Bit
      P := both (cube r).faces G.P
      v := fun e => (cube r).v e.1 + G.v e.2 }
    refine ⟨H,h,(cube_weight r).2.pair hv,?_⟩
    change 2 * finrank Bit ((cube r).E × G.E) = _
    rw [finrank_prod,mul_add,cube_edges,hsize,Nat.succ_mul k,add_comm]

end B03a.Gauge

namespace B03a.Gauge
open Module

variable {I : Type} [Fintype I]

def wt (x : I → Bit) : ℕ := ∑ i, if x i = 0 then 0 else 1

theorem wt_zero : wt (0 : I → Bit) = 0 := by simp [wt]

theorem wt_add (x y : I → Bit) : wt (x+y) ≤ wt x + wt y := by
  rw [wt,wt,wt,← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i _
  simp only [Pi.add_apply]
  by_cases hx : x i = 0
  · simp [hx]
  by_cases hy : y i = 0
  · simp [hy]
  simp only [ite_eq_right hx,ite_eq_right hy]
  split <;> omega

theorem wt_sub (x y : I → Bit) : wt (x-y) ≤ wt x + wt y := by
  have he : x-y = x+y := funext fun i => CharTwo.sub_eq_add (x i) (y i)
  rw [he]
  exact wt_add x y

theorem decompose (x : I → Bit) :
    ∃ l : List (I → Bit), l.sum = x ∧ l.length = Fintype.card I ∧
      ∀ y ∈ l, wt y ≤ 1 := by
  classical
  refine ⟨Finset.univ.toList.map (fun i => Pi.single i (x i)), ?_, by simp, ?_⟩
  · rw [Finset.sum_map_toList]
    funext i
    rw [Finset.sum_apply, Finset.sum_pi_single]
    simp
  · intro y hy
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hy
    rw [wt,Finset.sum_eq_single i]
    · split <;> omega
    · intro j _ hj
      simp [Pi.single_eq_of_ne hj]
    · simp

/-- Binary data with m ≤ 2^r. Output rows project to the old Z rows.
Any Z metric dominating the data projection works, including total Hamming
weight. The lifting argument makes no assertion about path congestion. -/
theorem binary_fix (U N : Submodule Bit (I → Bit)) (hcss : U ≤ N)
    {k r : ℕ} (hK : finrank Bit (N.map U.mkQ) = k + 1) (hm : Fintype.card I ≤ 2^r)
    (old : Set (I → Bit)) (hX : Submodule.span Bit old = U)
    {ι : Type} (z : ι → Dual Bit (I → Bit)) (hZ : Submodule.span Bit (Set.range z) = N.dualAnnihilator)
    (wz : Dual Bit (I → Bit) → ℕ) {dx dz : ℕ} (hdx : DistanceAtLeast U N wt dx)
    (hdz : DistanceAtLeast N.dualAnnihilator U.dualAnnihilator wz dz) :
    ∃ (G : Gadget (I → Bit)) (rows : ι → Dual Bit ((I → Bit) × G.E)),
      let A := generatedX G.T G.c old G.X
      let B := generatedZ rows G.P
      Hamming G.v ∧ 2 * finrank Bit G.E = k * (r * 2^r) ∧ dataZ ∘ rows = z ∧
      A ≤ B.dualCoannihilator ∧ finrank Bit (B.dualCoannihilator.map A.mkQ) = 1 ∧
      DistanceAtLeast A B.dualCoannihilator (fun q => wt q.1 + G.v q.2) dx ∧
      ∀ vz : Dual Bit ((I → Bit) × G.E) → ℕ,
        (∀ p, wz (dataZ p) ≤ vz p) → DistanceAtLeast B A.dualAnnihilator vz dz := by
  obtain ⟨s,hs,hi⟩ := choose_classes U N hK
  have reps (i : Fin k) : ∃ l : List (I → Bit), l.sum = s i ∧
      l.length ≤ 2^r ∧ ∀ x ∈ l, wt x ≤ 1 := by
    obtain ⟨l,h1,h2,h3⟩ := decompose (s i)
    exact ⟨l,h1,h2.le.trans hm,h3⟩
  obtain ⟨G,cert,hv,hsize⟩ := simultaneous wt wt_zero wt_add r s reps
  have hf : G.c.ker.map G.T ≤ N := by
    rw [cert.fixed,Submodule.span_le]
    rintro _ ⟨i,rfl⟩
    exact hs i
  obtain ⟨rows,he,ha⟩ := extend_rows G.T G.c N hf z hZ
  have h := cert.fix U N hcss old hX rows (by rw [he,hZ]) ha s rfl hs hi
    (by rw [Fintype.card_fin,hK]) wt_sub wz
  have h' := h (wz ∘ dataZ) (fun _ => le_rfl) hdx hdz
  exact ⟨G,rows,hv,hsize,he,h'.1,h'.2.1,h'.2.2.1,
    fun vz hp => (h vz hp hdx hdz).2.2.2⟩

end B03a.Gauge

#print axioms B03a.Gauge.binary_fix
#print axioms B03a.Gauge.simultaneous
#print axioms B03a.Gauge.Certificate.fix
#print axioms B03a.Gauge.rank_Z
#print axioms B03a.Gauge.rank_logical
#print axioms B03a.Gauge.cube_rank
#print axioms B03a.Gauge.extend_rows
#print axioms B03a.Gauge.doubleCycles
