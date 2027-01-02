import Blowup
import PairChart

/- Iterated closest-pair deletion for the compact anchored ratio closure. -/
set_option autoImplicit false
noncomputable section
open Filter Topology Set
namespace Stable.Cover

variable {I J X : Type}

def restrict (f : J → I) (x : Ambient I) : Ambient J :=
  fun a i k => x (f a) (f i) (f k)

theorem cont (f : J → I) : Continuous (restrict f) := by
  unfold restrict
  fun_prop

def cut (f : J → I) (hf : Function.Injective f) (z : Conf I) : Conf J :=
  ⟨z.val ∘ f,z.property.comp hf⟩

theorem missed (f : J → I) (hf : Function.Injective f) :
    MapsTo (restrict f) (base I) (base J) := by
  apply MapsTo.closure _ (cont f)
  rintro _ ⟨z,rfl⟩
  exact ⟨cut f hf z,rfl⟩

theorem restrictPlot [NormedAddCommGroup X] [NormedSpace ℂ X]
    (f : J → I) (hf : Function.Injective f) {t : X → Ambient I} {x : X}
    (p : Plot t x) : Plot (restrict f ∘ t) x :=
  ⟨p.nearby.mono fun _ h => missed f hf h, (cont f).continuousAt.comp p.cont,
    fun a i k h => p.ana (f a) (f i) (f k) h⟩

theorem cancel (e : J ≃ I) (x : Ambient I) : restrict e.symm (restrict e x) = x := by
  ext a i k <;> simp [restrict]

/-- These three named labels are chosen before passing to the limit.
The closest pair is a and s. Among all other labels b is closest to a. -/
structure Near (z : Conf I) (a s b : I) : Prop where
  sa : s ≠ a
  ba : b ≠ a
  bs : b ≠ s
  closest : ∀ i j, j ≠ i → ‖delta z a s‖ ≤ ‖delta z i j‖
  next : ∀ k, k ≠ a → k ≠ s → ‖delta z a b‖ ≤ ‖delta z a k‖

theorem choose [Fintype I] (h : 2 < Fintype.card I) (z : Conf I) :
    ∃ a s b, Near z a s b := by
  classical
  obtain ⟨u,v,ne⟩ := Fintype.one_lt_card_iff.mp (show 1 < Fintype.card I by omega)
  let P := {p : I × I // p.2 ≠ p.1}
  have : Nonempty P := ⟨⟨(v,u),ne⟩⟩
  obtain ⟨⟨⟨a,s⟩,ha⟩,m⟩ := Finite.exists_min (fun p : P => ‖delta z p.val.1 p.val.2‖)
  have sm : ({a,s} : Finset I).card < (Finset.univ : Finset I).card :=
    lt_of_le_of_lt Finset.card_le_two (by simpa using h)
  obtain ⟨c,_,hc⟩ := Finset.exists_mem_notMem_of_card_lt_card sm
  simp at hc
  let Q := {k : I // k ≠ a ∧ k ≠ s}
  have : Nonempty Q := ⟨⟨c,hc⟩⟩
  obtain ⟨⟨b,hb⟩,n⟩ := Finite.exists_min (fun q : Q => ‖delta z a q.val‖)
  exact ⟨a,s,b,ha,hb.1,hb.2,fun i j hij => m ⟨(i,j),hij⟩,
    fun k p q => n ⟨k,p,q⟩⟩

variable {a s b k : I} {z : Conf I}

/-- Sharp separation. Even at a tie one has distance at least half. -/
theorem half (c : Near z a s b) (ha : k ≠ a) (hs : k ≠ s) :
    1/2 ≤ ‖1 - r a s b (embed z) * r a b k (embed z)‖ := by
  have n := nz z ha
  have e : 1 - r a s b (embed z) * r a b k (embed z) =
      delta z s k / delta z a k := by
    rw [re,re,← mul_div_assoc,div_mul_cancel₀ _ (nz z c.ba),eq_div_iff n,sub_mul,
      div_mul_cancel₀ _ n,one_mul]
    simp [delta]
  rw [e,norm_div,le_div_iff₀ (norm_pos_iff.mpr n)]
  have d : ‖delta z a k‖ ≤ ‖delta z s k‖ + ‖delta z a s‖ := by
    simpa [delta] using norm_add_le (z.val k - z.val s) (z.val s - z.val a)
  linarith [c.closest s k hs]

structure Safe (x : Ambient I) (a s b : I) : Prop where
  sa : s ≠ a
  ba : b ≠ a
  bs : b ≠ s
  t : ok a s b x
  old : ∀ k, k ≠ a → k ≠ s → ok a b k x
  gap : ∀ k, k ≠ a → k ≠ s → 1/2 ≤ ‖1 - r a s b x * r a b k x‖

theorem safe [Fintype I] (h : 2 < Fintype.card I) {x : Ambient I} (hx : x ∈ base I) :
    ∃ a s b, Safe x a s b := by
  have f : ∃ᶠ y in 𝓝 x, ∃ a s b : I, ∃ z : Conf I, y = embed z ∧ Near z a s b := by
    apply (mem_closure_iff_frequently.mp hx).mono
    rintro _ ⟨z,rfl⟩
    obtain ⟨u,v,w,p⟩ := choose h z
    exact ⟨u,v,w,z,rfl,p⟩
  obtain ⟨a,fa⟩ := frequently_exists.mp f
  obtain ⟨s,fs⟩ := frequently_exists.mp fa
  obtain ⟨b,fb⟩ := frequently_exists.mp fs
  obtain ⟨_,_,_,c⟩ := fb.exists
  have ot : ok a s b x := by
    apply lt_of_lt_of_le (by norm_num : (0:ℝ) < 1/2)
    apply le_of_tendsto_of_tendsto_of_frequently tendsto_const_nhds (cv a s b).continuousAt
    apply fb.mono
    rintro _ ⟨z,rfl,g⟩
    exact small g.ba (g.closest _ _ g.ba)
  have okk (k : I) (ha : k ≠ a) (hs : k ≠ s) : ok a b k x := by
    apply lt_of_lt_of_le (by norm_num : (0:ℝ) < 1/2)
    apply le_of_tendsto_of_tendsto_of_frequently tendsto_const_nhds (cv a b k).continuousAt
    apply fb.mono
    rintro _ ⟨z,rfl,g⟩
    exact small ha (g.next _ ha hs)
  refine ⟨a,s,b,c.sa,c.ba,c.bs,ot,okk,?_⟩
  intro k ha hs
  apply le_of_tendsto_of_tendsto_of_frequently tendsto_const_nhds
    ((continuousAt_const.sub ((cr ot).mul (cr (okk k ha hs)))).norm)
  apply fb.mono
  rintro _ ⟨z,rfl,g⟩
  exact half g ha hs

section Charts
variable [NormedAddCommGroup X] [NormedSpace ℂ X]

def relabel (f : J → I) (A : Data I X) : Data J X := fun a i k => A (f a) (f i) (f k)

structure Coordinates (A B : Data I X) (U : Set X) (q : Ambient I → X) (W : Set (Ambient I)) :
    Prop extends Recipe.Readout A B U q W where
  hol : ∀ {Y : Type} [NormedAddCommGroup Y] [NormedSpace ℂ Y]
    {f : Y → Ambient I} {y : Y}, Plot f y → f y ∈ W → AnalyticAt ℂ (q ∘ f) y

variable {A B : Data I X} {U : Set X} {q : Ambient I → X} {W : Set (Ambient I)}

theorem change (p : Coordinates A B U q W) (e : J ≃ I) :
    Coordinates (relabel e A) (relabel e B) U (q ∘ restrict e.symm)
      (restrict e.symm ⁻¹' W) := by
  refine {
    op := p.op
    regular := fun y h a i k => p.regular y h (e a) (e i) (e k)
    smooth := ?_
    openW := p.openW.preimage (cont e.symm)
    cq := fun w h => (p.cq _ h).comp (f := restrict e.symm) (cont e.symm).continuousAt
    left := ?_
    right := ?_
    hol := ?_ }
  · intro y hy
    apply (p.smooth _ hy).mono
    rintro x ⟨z,hz⟩
    exact ⟨cut e e.injective z,fun a i k => hz _ _ _⟩
  · intro y hy z hz
    apply p.left y hy (cut e.symm e.symm.injective z)
    change restrict e.symm (embed z) = family A B y
    rw [hz]
    exact cancel e (family A B y)
  · intro z hw hu
    have h := p.right (cut e.symm e.symm.injective z) hw hu
    exact (congrArg (restrict e) h).trans (cancel e.symm (embed z))
  · intro Y _ _ f y hf hw
    exact p.hol (restrictPlot e.symm e.symm.injective hf) hw

theorem overlap {Y : Type} [NormedAddCommGroup Y] [NormedSpace ℂ Y]
    {C D : Data I Y} {V : Set Y} {y : Y} (p : Coordinates A B U q W)
    (t : Recipe C D V) (hy : y ∈ V) (m : family C D y ∈ W) :
    AnalyticAt ℂ (q ∘ family C D) y := p.hol (t.plot hy) m

theorem domain (p : Coordinates A B U q W) : IsOpen (U ∩ family A B ⁻¹' W) := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  exact inter_mem (p.op.mem_nhds hx.1) ((p.cont hx.1).preimage_mem_nhds (p.openW.mem_nhds hx.2))

theorem target (p : Coordinates A B U q W) : IsOpen (W ∩ q ⁻¹' U) := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  exact inter_mem (p.openW.mem_nhds hx.1) ((p.cq _ hx.1).preimage_mem_nhds (p.op.mem_nhds hx.2))
end Charts

open Blowup (old readout)

section Nodes
variable {x : Ambient I} {i h : I}

/-- Continuous formula near x can certify vanishing even without
assuming a priori that the desired ratio is finite. -/
theorem cert (hx : x ∈ base I) {G : Ambient I → ℂ} (hc : ContinuousAt G x)
    (zero : G x = 0) (id : ∀ z : Conf I, G (embed z) = r a i k (embed z)) :
    (x a i k).2 = 1 := by
  have w : (x a i k).2 * (1 + ‖G x‖) = 1 := by
    apply tendsto_nhds_unique_of_frequently_eq
      ((cv a i k).continuousAt.mul (continuousAt_const.add hc.norm))
      (continuousAt_const (y := (1:ℝ)))
    apply (mem_closure_iff_frequently.mp hx).mono
    rintro _ ⟨z,rfl⟩
    change (embed z a i k).2 * (1 + ‖G (embed z)‖) = 1
    rw [id,re]
    exact inv_mul_cancel₀ (by positivity : 1 + ‖delta z a i / delta z a k‖ ≠ 0)
  simpa [zero] using w

theorem fromOne (hx : x ∈ base I) (p : (x a i k).2 = 1) :
    ContinuousAt (r a i k) x ∧ r a i k x = 0 := by
  have h : ok a i k x := by unfold ok; rw [p]; norm_num
  exact ⟨cr h,by simpa [p] using weight hx h⟩

theorem move (hx : x ∈ base I) (ka : k ≠ a)
    (p : (x a i k).2 = 1) (q : (x a h k).2 = 1) : (x h i k).2 = 1 := by
  obtain ⟨ci,zi⟩ := fromOne hx p
  obtain ⟨ch,zh⟩ := fromOne hx q
  apply cert hx (G := fun y => (r a i k y - r a h k y) / (1 - r a h k y))
    ((ci.sub ch).div (continuousAt_const.sub ch) (by simp [zh])) (by simp [zi,zh])
  intro z
  rw [re,re,re,← sub_div,one_sub_div (nz z ka),div_div_div_cancel_right₀ (nz z ka)]
  simp [delta]

def Cluster (x : Ambient I) (P : I → Prop) :=
  ∀ a i k, P a → P i → ¬P k → i ≠ a → (x a i k).2 = 1

theorem atAnchor (hx : x ∈ base I) {P : I → Prop} (ha : P a)
    (p : ∀ i k, P i → ¬P k → i ≠ a → (x a i k).2 = 1) : Cluster x P := by
  have all (i k : I) (hi : P i) (hk : ¬P k) : (x a i k).2 = 1 := by
    by_cases e : i = a
    · subst i
      apply cert hx (continuousAt_const (y := (0:ℂ))) rfl
      intro z
      simp [delta]
    exact p _ _ hi hk e
  intro u v w hu hv hw _
  exact move hx (fun e => hw (e.symm ▸ ha))
    (all _ _ hv hw) (all _ _ hu hw)

theorem node (hx : x ∈ base I) (e : Edge I) :
    e.node x ↔ Cluster x (fun i => i ∈ e.S) :=
  ⟨fun p => atAnchor hx e.inside fun i k hi hk ne => p ⟨i,hi,ne⟩ ⟨k,hk⟩,
   fun p i k => p _ _ _ e.inside i.property.1 k.property i.property.2⟩

variable {w : Ambient (Option I)}

def fact (a b h : I) (y : Ambient (Option I)) :=
  1 - r (some a) none (some b) y * r (some a) (some b) (some h) y

theorem evalFact (ba : b ≠ a) (ha : h ≠ a) (z : Conf (Option I)) :
    fact a b h (embed z) = delta z (some h) none / delta z (some h) (some a) := by
  have n1 := nz z (mt Option.some.inj ba)
  have n2 := nz z (mt Option.some.inj ha)
  have n3 := nz z (mt Option.some.inj ha.symm)
  unfold fact
  rw [re,re]
  field_simp
  unfold delta
  ring

theorem substitute (hw : w ∈ base (Option I)) (ba : b ≠ a)
    (ht : ok (some a) none (some b) w)
    (g : Blowup.guard a b (old w) (r (some a) none (some b) w))
    (ha : h ≠ a) (ih : i ≠ h) :
    ((old w h a i).2 = 1 → (w (some h) none (some i)).2 = 1) ∧
    ((old w h i a).2 = 1 → (w (some h) (some i) none).2 = 1) := by
  have c : ContinuousAt (fact a b h) w :=
    continuousAt_const.sub ((cr ht).mul (cr (a := some a) (i := some b) (k := some h)
      (g h ha).1))
  constructor
  · intro p
    obtain ⟨ci,zi⟩ := fromOne (Blowup.restrictBase hw) p
    apply cert hw ((ci.comp (f := old) Blowup.co.continuousAt).mul c) (by simp [zi])
    intro z
    simp only [Pi.mul_apply,Function.comp_apply]
    rw [evalFact ba ha,show r h a i (old (embed z)) =
      r (some h) (some a) (some i) (embed z) from rfl,re,re]
    have n := nz z (mt Option.some.inj ha.symm)
    have m := nz z (mt Option.some.inj ih)
    field_simp
  · intro p
    obtain ⟨ci,zi⟩ := fromOne (Blowup.restrictBase hw) p
    apply cert hw ((ci.comp (f := old) Blowup.co.continuousAt).div c (g h ha).2) (by simp [zi])
    intro z
    simp only [Pi.div_apply,Function.comp_apply]
    rw [evalFact ba ha,show r h i a (old (embed z)) =
      r (some h) (some i) (some a) (embed z) from rfl,re,re]
    exact div_div_div_cancel_right₀ (nz z (mt Option.some.inj ha.symm)) _ _

variable {P : Option I → Prop}

theorem together (hw : w ∈ base (Option I)) (ba : b ≠ a)
    (ht : ok (some a) none (some b) w)
    (g : Blowup.guard a b (old w) (r (some a) none (some b) w))
    (ha : h ≠ a) (m : P (some h)) (c : Cluster w P) : P none ↔ P (some a) := by
  have cf := (cr ht).mul (cr (x := w) (a := some a) (i := some b) (k := some h)
    (g h ha).1)
  constructor
  · intro hn
    by_contra ne
    obtain ⟨cn,zn⟩ := fromOne hw (c _ _ _ m hn ne (by simp))
    have eq : fact a b h w = r (some h) none (some a) w := by
      apply extend hw (continuousAt_const.sub cf) cn
      intro z
      rw [re]
      exact evalFact ba ha z
    exact (g h ha).2 (eq.trans zn)
  · intro hm
    by_contra hn
    obtain ⟨cn,zn⟩ := fromOne hw (c _ _ _ hm m hn (mt Option.some.inj ha))
    have eq := extend hw (cf.mul cn) (continuousAt_const (y := (1:ℂ))) (by
      intro z
      simp only [Pi.mul_apply,re]
      have n := nz z (mt Option.some.inj ba)
      have n' := nz z (mt Option.some.inj ha)
      have n'' := nz z (show (none : Option I) ≠ some a by simp)
      field_simp)
    simp [zn] at eq

theorem pullback (hw : w ∈ base (Option I)) (ba : b ≠ a)
    (ht : ok (some a) none (some b) w)
    (g : Blowup.guard a b (old w) (r (some a) none (some b) w))
    (ha : h ≠ a) (m : P (some h)) :
    Cluster w P ↔ (P none ↔ P (some a)) ∧ Cluster (old w) (P ∘ some) := by
  refine ⟨fun c => ⟨together hw ba ht g ha m c,fun i j k hi hj hk ne =>
    c _ _ _ hi hj hk (mt Option.some.inj ne)⟩,?_⟩
  rintro ⟨u,c⟩
  apply atAnchor hw m
  rintro (_|i) (_|k) hi hk ne
  · exact False.elim (hk hi)
  · have kh : k ≠ h := fun e => hk (e.symm ▸ m)
    exact (substitute hw ba ht g ha kh).1 (c _ _ _ m (u.mp hi) hk ha.symm)
  · have ih : i ≠ h := fun e => ne (congrArg some e)
    exact (substitute hw ba ht g ha ih).2 (c _ _ _ m hi (mt u.mpr hk) ih)
  · exact c _ _ _ m hi hk (fun e => ne (congrArg some e))

def pair (a : I) (j : Option I) := j = some a ∨ j = none

theorem eitherPair (e : Edge (Option I)) (a : I) :
    (∀ j, j ∈ e.S ↔ pair a j) ∨ ∃ h, h ≠ a ∧ some h ∈ e.S := by
  classical
  by_cases s : ∃ h, h ≠ a ∧ some h ∈ e.S
  · exact Or.inr s
  left
  have sub (j : Option I) (hj : j ∈ e.S) : pair a j := by
    cases j with
    | none => exact Or.inr rfl
    | some h =>
      left
      by_contra hn
      exact s ⟨h,fun he => hn (congrArg some he),hj⟩
  obtain ⟨u,hu,v,hv,ne⟩ := Finset.one_lt_card.mp e.large
  intro j
  refine ⟨sub j,?_⟩
  rcases sub u hu with rfl|rfl <;> rcases sub v hv with rfl|rfl <;>
    simp [pair] at ne ⊢ <;> rintro (rfl|rfl) <;> assumption

theorem inherited [Fintype I] (hw : w ∈ base (Option I)) (ba : b ≠ a)
    (ht : ok (some a) none (some b) w)
    (g : Blowup.guard a b (old w) (r (some a) none (some b) w))
    (e : Edge (Option I)) (ha : h ≠ a) (m : some h ∈ e.S) :
    e.node w ↔ ∃ d : Edge I, (∀ j : Option I, j ∈ e.S ↔ j.getD a ∈ d.S) ∧
      d.node (old w) := by
  classical
  rw [node hw,pullback hw ba ht g ha m]
  constructor
  · rintro ⟨eq,n⟩
    let S := Finset.univ.filter fun i : I => some i ∈ e.S
    have p (j : Option I) : j ∈ e.S ↔ j.getD a ∈ S := by
      cases j <;> simp [S,eq]
    have large : 1 < S.card := by
      obtain ⟨u,hu,v,hv,ne⟩ := Finset.one_lt_card.mp e.large
      by_cases f : u.getD a = h
      · exact Finset.one_lt_card.mpr ⟨h,(p _).mp m,v.getD a,(p _).mp hv,by
          cases u <;> cases v <;> simp_all⟩
      exact Finset.one_lt_card.mpr ⟨u.getD a,(p _).mp hu,h,(p _).mp m,f⟩
    obtain ⟨k,hk⟩ := e.proper
    let d : Edge I := ⟨S,large,⟨k.getD a,mt (p k).mpr hk⟩⟩
    refine ⟨d,p,(node (Blowup.restrictBase hw) d).mpr ?_⟩
    intro u i k hu hi hn ne
    exact n u i k ((p (some u)).mpr hu) ((p (some i)).mpr hi) (mt (p (some k)).mp hn) ne
  · rintro ⟨d,p,t⟩
    refine ⟨(p none).trans (p (some a)).symm,?_⟩
    intro u i k hu hi hn ne
    exact (node (Blowup.restrictBase hw) d).mp t u i k
      ((p (some u)).mp hu) ((p (some i)).mp hi) (mt (p (some k)).mpr hn) ne

/-- No old edge can account for the exceptional pair. -/
theorem separate {e : Edge (Option I)} (d : Edge I)
    (p : ∀ j, j ∈ e.S ↔ pair a j)
    (q : ∀ j : Option I, j ∈ e.S ↔ j.getD a ∈ d.S) : False := by
  have only (i : I) (hi : i ∈ d.S) : i = a := by
    have := (p _).mp ((q (some i)).mpr hi)
    simpa [pair] using this
  obtain ⟨i,hi,j,hj,ne⟩ := Finset.one_lt_card.mp d.large
  exact ne ((only i hi).trans (only j hj).symm)

theorem uniqueOld {e : Edge (Option I)} (d d' : Edge I)
    (q : ∀ j : Option I, j ∈ e.S ↔ j.getD a ∈ d.S)
    (q' : ∀ j : Option I, j ∈ e.S ↔ j.getD a ∈ d'.S) : d = d' := by
  have eq : d.S = d'.S := by
    ext i
    exact (q (some i)).symm.trans (q' (some i))
  cases d; cases d'
  congr

theorem liftOld [Fintype I] (a : I) (d : Edge I) :
    ∃ e : Edge (Option I), ∀ j : Option I, j ∈ e.S ↔ j.getD a ∈ d.S := by
  classical
  let S := Finset.univ.filter fun j : Option I => j.getD a ∈ d.S
  have q (j : Option I) : j ∈ S ↔ j.getD a ∈ d.S := by simp [S]
  obtain ⟨i,hi,j,hj,ne⟩ := Finset.one_lt_card.mp d.large
  obtain ⟨k,hk⟩ := d.proper
  exact ⟨⟨S,Finset.one_lt_card.mpr ⟨some i,(q _).mpr hi,some j,(q _).mpr hj,mt Option.some.inj ne⟩,
    ⟨some k,mt (q _).mp hk⟩⟩,q⟩

/-- Complete pointwise description of every boundary divisor in a
leaf-insertion region, uniform in the number and depth of earlier nodes. -/
theorem classify [Fintype I] (hw : w ∈ base (Option I)) (ba : b ≠ a)
    (ht : ok (some a) none (some b) w)
    (g : Blowup.guard a b (old w) (r (some a) none (some b) w))
    (e : Edge (Option I)) : e.node w ↔
      ((∀ j, j ∈ e.S ↔ pair a j) ∧ r (some a) none (some b) w = 0) ∨
      ∃ d : Edge I, (∀ j : Option I, j ∈ e.S ↔ j.getD a ∈ d.S) ∧ d.node (old w) := by
  rcases eitherPair e a with p|⟨h,ha,m⟩
  · rw [Blowup.pairNode hw ba ht (fun i n => (g i n).1) e p]
    refine ⟨fun z => Or.inl ⟨p,z⟩,?_⟩
    rintro (⟨_,z⟩|⟨d,q,_⟩)
    · exact z
    exact False.elim (separate d p q)
  rw [inherited hw ba ht g e ha m]
  refine ⟨Or.inr,?_⟩
  rintro (⟨p,_⟩|u)
  · have bad := (p _).mp m
    simp [pair,ha] at bad
  exact u

theorem chartNodes [Fintype I] [DecidableEq I] [NormedAddCommGroup X] [NormedSpace ℂ X]
    {A B : Data I X} {U : Set X} {q : Ambient I → X} {W : Set (Ambient I)}
    {y : X × ℂ} (p : Recipe.Readout A B U q W) (ba : b ≠ a)
    (hy : y ∈ Blowup.domain A B U W a b) (e : Edge (Option I)) :
    e.node (family (Blowup.num A B a b) (Blowup.den A B a b) y) ↔
      ((∀ j, j ∈ e.S ↔ pair a j) ∧ y.2 = 0) ∨
      ∃ d : Edge I, (∀ j : Option I, j ∈ e.S ↔ j.getD a ∈ d.S) ∧ d.node (family A B y.1) := by
  let w := family (Blowup.num A B a b) (Blowup.den A B a b) y
  have hw : w ∈ base (Option I) := (Blowup.recipe p ba).inside hy
  have oldw : old w = family A B y.1 := rfl
  have k : w (some a) none (some b) = pack y.2 := Blowup.readNew p hy ba
  have ht : ok (some a) none (some b) w := by
    unfold ok; rw [k]; simp only [pack]; positivity
  have eq : r (some a) none (some b) w = y.2 := by unfold r; rw [k,unpack]
  have g : Blowup.guard a b (old w) (r (some a) none (some b) w) := by
    rw [eq,oldw]
    exact hy.2.2
  simpa only [eq,oldw] using classify hw ba ht g e

#print axioms node
#print axioms substitute
#print axioms pullback
#print axioms separate
#print axioms uniqueOld
#print axioms liftOld
#print axioms classify
#print axioms chartNodes

/-- The pointwise classification holds uniformly on the full open
product domain. Each old divisor is pulled back along first projection. -/
theorem oldEquation [Fintype I] [DecidableEq I] [NormedAddCommGroup X] [NormedSpace ℂ X]
    {A B : Data I X} {U : Set X} {q : Ambient I → X} {W : Set (Ambient I)}
    (p : Recipe.Readout A B U q W) (ba : b ≠ a) (d : Edge I) :
    ∃ e : Edge (Option I), (∀ j : Option I, j ∈ e.S ↔ j.getD a ∈ d.S) ∧
      ∀ y ∈ Blowup.domain A B U W a b,
      e.node (family (Blowup.num A B a b) (Blowup.den A B a b) y) ↔
      d.node (family A B y.1) := by
  obtain ⟨e,s⟩ := liftOld a d
  refine ⟨e,s,?_⟩
  intro y hy
  rw [chartNodes p ba hy e]
  refine ⟨?_,fun z => Or.inr ⟨d,s,z⟩⟩
  rintro (⟨m,_⟩|⟨d',s',v⟩)
  · exact False.elim (separate d m s)
  exact uniqueOld d' d s' s ▸ v

theorem newEquation [Fintype I] [DecidableEq I] [NormedAddCommGroup X] [NormedSpace ℂ X]
    {A B : Data I X} {U : Set X} {q : Ambient I → X} {W : Set (Ambient I)}
    (p : Recipe.Readout A B U q W) (ba : b ≠ a) :
    ∃ e : Edge (Option I), (∀ j, j ∈ e.S ↔ pair a j) ∧
      ∀ y ∈ Blowup.domain A B U W a b,
      e.node (family (Blowup.num A B a b) (Blowup.den A B a b) y) ↔ y.2 = 0 := by
  let e : Edge (Option I) := ⟨{some a,none},by simp,⟨some b,by simp [ba]⟩⟩
  have s (j : Option I) : j ∈ e.S ↔ pair a j := by simp [e,pair]
  refine ⟨e,s,?_⟩
  intro y hy
  rw [chartNodes p ba hy e]
  refine ⟨?_,fun z => Or.inl ⟨s,z⟩⟩
  rintro (⟨_,z⟩|⟨d,m,_⟩)
  · exact z
  exact False.elim (separate d s m)

#print axioms oldEquation
#print axioms newEquation

end Nodes
end Stable.Cover

namespace Stable.Cover
variable {I J X : Type} [NormedAddCommGroup X] [NormedSpace ℂ X]

def edges (e : J ≃ I) (d : Edge J) : Edge I where
  S := d.S.map e.toEmbedding
  large := by simpa using d.large
  proper := by
    obtain ⟨k,h⟩ := d.proper
    exact ⟨e k, by simpa using h⟩

theorem memEdges (e : J ≃ I) (d : Edge J) (k : J) : e k ∈ (edges e d).S ↔ k ∈ d.S := by
  simp [edges]

theorem edgeExt (d t : Edge I) (h : ∀ k, k ∈ d.S ↔ k ∈ t.S) : d = t := by
  have m := Finset.ext h
  cases d; cases t; congr

theorem rename (e : J ≃ I) (d : Edge J) {x : Ambient I} (h : x ∈ base I) :
    d.node (restrict e x) ↔ (edges e d).node x := by
  rw [node (missed e e.injective h),node h]
  constructor
  · intro m u i k hu hi hk ne
    obtain ⟨u,rfl⟩ := e.surjective u
    obtain ⟨i,rfl⟩ := e.surjective i
    obtain ⟨k,rfl⟩ := e.surjective k
    exact m u i k ((memEdges e d u).mp hu) ((memEdges e d i).mp hi)
      (mt (memEdges e d k).mpr hk) (fun e' => ne (congrArg e e'))
  · intro m u i k hu hi hk ne
    exact m _ _ _ ((memEdges e d u).mpr hu) ((memEdges e d i).mpr hi)
      (mt (memEdges e d k).mp hk) (e.injective.ne ne)

def Reading (A B : Data I X) (U : Set X) (d : Edge I) (l : X →ₗ[ℂ] ℂ) :=
  ∃ a i k : I, ∀ y ∈ U, Blowup.Gauge (fun j => j ∈ d.S) (family A B y) a i k ∧
    r a i k (family A B y) = l y

/-- Every axis is a linear ratio reading on the full parameter domain.
The linear forms are jointly surjective, with distinct edge labels. -/
def Axes (A B : Data I X) (U : Set X) (d : ℕ) :=
  ∃ (K : Type) (_ : Fintype K), Fintype.card K = d ∧
    ∃ (L : K → X →ₗ[ℂ] ℂ) (D : K → Edge I), Function.Injective D ∧
      (∀ v : K → ℂ, ∃ x : X, ∀ k, L k x = v k) ∧
      (∀ k, Reading A B U (D k) (L k)) ∧
      ∀ y ∈ U, ∀ e : Edge I, e.node (family A B y) ↔ ∃ k, e = D k ∧ L k y = 0

variable {A B : Data I X} {U : Set X} {d : ℕ}

theorem renameAxes (p : Recipe A B U) (e : J ≃ I) (t : Axes A B U d) :
    Axes (relabel e A) (relabel e B) U d := by
  obtain ⟨K,n,c,L,D,i,j,g,m⟩ := t
  refine ⟨K,n,c,L,edges e.symm ∘ D,?_,j,?_,?_⟩
  · intro k l eq
    apply i
    apply edgeExt
    intro b
    rw [← memEdges e.symm _ b,← memEdges e.symm (D l) b]
    exact iff_of_eq (congrArg (fun v : Edge J => e.symm b ∈ v.S) eq)
  · intro k
    obtain ⟨a,u,v,z⟩ := g k
    refine ⟨e.symm a,e.symm u,e.symm v,?_⟩
    intro y hy
    obtain ⟨h,w⟩ := z y hy
    have eq (b : J) : b ∈ (edges e.symm (D k)).S ↔ e b ∈ (D k).S := by
      simpa using memEdges e.symm (D k) (e b)
    change Blowup.Gauge (fun j => j ∈ (edges e.symm (D k)).S) (restrict e (family A B y))
      _ _ _ ∧ r _ _ _ (restrict e (family A B y)) = _
    refine ⟨⟨(memEdges _ _ _).mpr h.ha,(memEdges _ _ _).mpr h.hi,
      mt (memEdges _ _ _).mp h.hk,e.symm.injective.ne h.diff,?_,?_,?_⟩,?_⟩
    · intro b hb; simpa [restrict,ok] using h.inn (e b) ((eq b).mp hb)
    · intro b hb; simpa [restrict,ok] using h.out (e b) (mt (eq b).mpr hb)
    · intro b hb; simpa [restrict,ok] using h.mix (e b) ((eq b).mp hb)
    · simpa [restrict,r] using w
  intro y hy v
  rw [show family (relabel e A) (relabel e B) y = restrict e (family A B y) from rfl,
    rename e v (p.inside hy),m y hy]
  apply exists_congr
  intro k
  apply and_congr_left
  intro _
  constructor
  · intro h
    apply edgeExt
    intro b
    rw [← memEdges e _ b,h]
    simpa using (memEdges e.symm (D k) (e b)).symm
  · intro h
    apply edgeExt
    intro b
    obtain ⟨b,rfl⟩ := e.surjective b
    rw [memEdges,h]
    simpa using memEdges e.symm (D k) (e b)

theorem extendAxes [Fintype I] [DecidableEq I] {a b : I} {q : Ambient I → X}
    {W : Set (Ambient I)} (p : Recipe.Readout A B U q W) (ba : b ≠ a)
    (t : Axes A B U d) : Axes (Blowup.num A B a b) (Blowup.den A B a b)
      (Blowup.domain A B U W a b) (d + 1) := by
  obtain ⟨K,n,c,L,D,i,j,g,m⟩ := t
  obtain ⟨E,s,ex⟩ := newEquation p ba
  choose F u f using fun k => oldEquation p ba (D k)
  let D' : Option K → Edge (Option I) := fun k => k.elim E F
  let L' : Option K → X × ℂ →ₗ[ℂ] ℂ :=
    fun k => k.elim (LinearMap.snd _ _ _) (fun l => (L l).comp (LinearMap.fst _ _ _))
  let R := family (Blowup.num A B a b) (Blowup.den A B a b)
  have edge (k : K) : E ≠ F k := by
    intro eq
    exact separate (D k) s (eq.symm ▸ u k)
  refine ⟨Option K,inferInstance,by simp [c],L',D',?_,?_,?_,?_⟩
  · rintro (_|k) (_|l) h
    · rfl
    · exact False.elim (edge l h)
    · exact False.elim (edge k h.symm)
    · change F k = F l at h
      exact congrArg some (i (uniqueOld (D k) (D l) (u k) (h.symm ▸ u l)))
  · intro v
    obtain ⟨x,h⟩ := j (v ∘ some)
    exact ⟨(x,v none),by rintro (_|k); rfl; exact h k⟩
  · have common (y) (hy : y ∈ Blowup.domain A B U W a b) :
        R y ∈ base (Option I) ∧ ok (some a) none (some b) (R y) ∧
        r (some a) none (some b) (R y) = y.2 := by
      have h : R y (some a) none (some b) = pack y.2 := Blowup.readNew p hy ba
      refine ⟨(Blowup.recipe p ba).inside hy,?_,?_⟩
      · unfold ok; rw [h]; simp only [pack]; positivity
      · unfold r; rw [h,unpack]
    rintro (_|k)
    · refine ⟨some a,none,some b,?_⟩
      intro y hy
      obtain ⟨hw,ht,val⟩ := common _ hy
      exact ⟨Blowup.pairGauge hw ba ht (fun l h => (hy.2.2 l h).1) E s,val⟩
    · obtain ⟨h,l,v,t⟩ := g k
      refine ⟨some h,some l,some v,?_⟩
      intro y hy
      obtain ⟨hw,ht,val⟩ := common _ hy
      have guard : Blowup.guard a b (Blowup.old (R y)) (r (some a) none (some b) (R y)) := by
        rw [val]; exact hy.2.2
      obtain ⟨gau,z⟩ := t y.1 hy.1
      have eq : (fun j => j ∈ (D' (some k)).S) = (fun j : Option I => j.getD a ∈ (D k).S) :=
        funext fun x => propext (u k x)
      refine ⟨?_,z⟩
      rw [eq]
      exact Blowup.Gauge.grow hw ba ht guard gau
  intro y hy e
  constructor
  · intro t
    rcases (chartNodes p ba hy e).mp t with ⟨ne,z⟩|⟨v,w,h⟩
    · exact ⟨none,edgeExt e E (fun x => (ne x).trans (s x).symm),z⟩
    obtain ⟨k,rfl,z⟩ := (m _ hy.1 v).mp h
    exact ⟨some k,edgeExt _ _ (fun x => (w x).trans (u k x).symm),z⟩
  rintro ⟨(_|k),rfl,z⟩
  · exact (ex y hy).mpr z
  · exact (f k y hy).mpr ((m _ hy.1 _).mpr ⟨k,rfl,z⟩)

#print axioms renameAxes
#print axioms extendAxes

/-- Constructible ambient charts of the prescribed dimension, centred over w. -/
def At (w : Ambient I) (d : ℕ) :=
  ∃ (X : Type) (_ : NormedAddCommGroup X) (_ : NormedSpace ℂ X)
    (_ : FiniteDimensional ℂ X), Module.finrank ℂ X = d ∧
    ∃ A B : Data I X, ∃ U q W, Coordinates A B U q W ∧ Axes A B U d ∧ w ∈ W ∧ q w ∈ U

theorem reindex {w : Ambient I} {d : ℕ} (e : J ≃ I)
    (p : At (restrict e w) d) : At w d := by
  obtain ⟨X,n,m,l,r,A,B,U,q,W,c,ax,hw,hu⟩ := p
  exact ⟨X,n,m,l,r,_,_,_,_,_,change c e.symm,renameAxes c.toRecipe e.symm ax,hw,hu⟩

theorem start [Fintype I] (w : Ambient I) (h : Fintype.card I = 2) : At w 0 := by
  let J := PairChart.L Empty
  let e : J ≃ I := Fintype.equivOfCardEq (by simp [J,PairChart.L,h])
  apply reindex e
  have co : Coordinates PairChart.A PairChart.B (PairChart.U Empty)
      PairChart.q (PairChart.W Empty) := by
    refine ⟨PairChart.readout _,?_⟩
    intro Y _ _ f y _ _
    apply AnalyticAt.pi
    intro j
    exact Empty.elim j
  refine ⟨PairChart.V Empty,inferInstance,inferInstance,inferInstance,
    by simp [PairChart.V],_,_,_,_,_,co,?_,fun j => j.elim,?_⟩
  · refine ⟨Empty,inferInstance,by simp,Empty.elim,Empty.elim,fun {x} => x.elim,
      fun _ => ⟨0,fun j => j.elim⟩,fun k => k.elim,?_⟩
    intro y hy d
    obtain ⟨i,hi,j,hj,ne⟩ := Finset.one_lt_card.mp d.large
    obtain ⟨k,hk⟩ := d.proper
    have g := (Fintype.two_lt_card_iff (α := J)).mpr
      ⟨i,j,k,ne,fun e => hk (e ▸ hi),fun e => hk (e ▸ hj)⟩
    simp [J,PairChart.L] at g
  rw [PairChart.iff_no_triple]
  intro a i k h1 h2 h3
  have g := (Fintype.two_lt_card_iff (α := J)).mpr ⟨k,i,a,h3.symm,h1,h2⟩
  simp [J,PairChart.L] at g

open Blowup (old readout)
theorem add [Fintype I] [DecidableEq I] {a b : I} {w : Ambient (Option I)}
    (hw : w ∈ base (Option I)) (hne : b ≠ a) (ht : ok (some a) none (some b) w)
    (h : ∀ i : I, i ≠ a → ok a b i (old w) ∧
      1 - r (some a) none (some b) w * r a b i (old w) ≠ 0)
    {d : ℕ} (p : At (old w) d) : At w (d+1) := by
  obtain ⟨X,n,m,l,rk,A,B,U,q,W,c,ax,hw',hu⟩ := p
  have t := Blowup.inverse c.toReadout hne
  have cs : Coordinates (Blowup.num A B a b) (Blowup.den A B a b)
      (Blowup.domain A B U W a b) (readout q a b) (Blowup.region W a b) := by
    refine ⟨t,?_⟩
    intro Y _ _ f y hf hy
    exact (c.hol (restrictPlot some (Option.some_injective _) hf) hy.1).prod
      (hf.ana _ _ _ hy.2)
  refine ⟨X × ℂ,inferInstance,inferInstance,inferInstance,
    by rw [Module.finrank_prod,rk,Module.finrank_self],_,_,_,_,_,cs,
    extendAxes c.toReadout hne ax,⟨hw',ht⟩,hu,?_⟩
  unfold readout
  dsimp only
  rw [c.onBase (Blowup.restrictBase hw) hw' hu]
  exact ⟨hw',h⟩

theorem coverAux (d : ℕ) (I : Type) [Fintype I]
    (size : Fintype.card I = d + 2) {x : Ambient I} (h : x ∈ base I) : At x d := by
  classical
  induction d generalizing I with
  | zero => exact start x size
  | succ d ih =>
    obtain ⟨a,s,b,c⟩ := safe (by omega) h
    let J := {i : I // i ≠ s}
    let e := Equiv.optionSubtypeNe s
    let u : J := ⟨a,c.sa.symm⟩
    let v : J := ⟨b,c.bs⟩
    have card : Fintype.card J = d + 2 := by
      have g := Fintype.card_congr e
      rw [Fintype.card_option] at g
      change Fintype.card J + 1 = _ at g
      omega
    have h' := missed e e.injective h
    have q := ih J card (missed some (Option.some_injective J) h')
    apply reindex e
    apply add (a := u) (b := v) h' (fun eq => c.ba (congrArg Subtype.val eq)) c.t _ q
    intro i ne
    have neq : i.val ≠ a := fun g => ne (Subtype.ext g)
    refine ⟨c.old i.val neq i.property,?_⟩
    exact norm_pos_iff.mp (lt_of_lt_of_le (by norm_num : (0:ℝ) < 1/2)
      (c.gap i.val neq i.property))

theorem cover [Fintype I] (size : 2 ≤ Fintype.card I) {x : Ambient I}
    (h : x ∈ base I) : At x (Fintype.card I - 2) :=
  coverAux _ _ (by omega) h

theorem nine {x : Ambient (Fin 8)} (h : x ∈ base (Fin 8)) : At x 6 :=
  coverAux 6 _ rfl h

#print axioms safe
#print axioms domain
#print axioms target
#print axioms overlap
#print axioms add
#print axioms cover
#print axioms nine

/-- Any list of distinct active edges selects a jointly surjective set
of linear readings, each named by one triple on the entire chart. -/
theorem select {E : Type} {x : X} (t : Axes A B U d) (hx : x ∈ U)
    (D : E → Edge I) (inj : Function.Injective D) (nodes : ∀ e, (D e).node (family A B x)) :
    ∃ L : E → X →ₗ[ℂ] ℂ, (∀ e, Reading A B U (D e) (L e)) ∧
      ∀ w : E → ℂ, ∃ z, ∀ e, L e z = w e := by
  obtain ⟨K,n,c,L,F,_,j,g,m⟩ := t
  choose k hk using fun e => (m _ hx _).mp (nodes e)
  have u : Function.Injective k := by
    intro i l eq
    exact inj ((hk i).1.trans ((congrArg F eq).trans (hk l).1.symm))
  refine ⟨fun e => L (k e),fun e => ?_,?_⟩
  · rw [(hk e).1]
    exact g _
  intro w
  obtain ⟨z,h⟩ := j (Function.extend k w 0)
  exact ⟨z,fun e => (h (k e)).trans (u.extend_apply w 0 e)⟩

theorem Axes.active (p : Recipe A B U) (t : Axes A B U d) {y : X} (hy : y ∈ U) :
    ∃ v : {e : Edge I // e.node (family A B y)} → X →ₗ[ℂ] ℂ,
      (∀ e, ∃ a i k : I, Blowup.Gauge (fun j => j ∈ e.1.S) (family A B y) a i k ∧
        ⇑(v e) =ᶠ[𝓝 y] r a i k ∘ family A B) ∧
      ∀ w : {e : Edge I // e.node (family A B y)} → ℂ, ∃ x, ∀ e, v e x = w e := by
  let E := {e : Edge I // e.node (family A B y)}
  obtain ⟨L,g,s⟩ := select t hy (fun e : E => e.val) Subtype.val_injective (fun e => e.property)
  refine ⟨L,?_,s⟩
  intro e
  obtain ⟨a,b,l,m⟩ := g e
  refine ⟨a,b,l,(m _ hy).1,?_⟩
  filter_upwards [p.op.eventually_mem hy] with z hz
  exact (m _ hz).2.symm

theorem Axes.resolve [Fintype I] [FiniteDimensional ℂ X] (p : Recipe A B U)
    (t : Axes A B U d) {y : X} (hy : y ∈ U) {i : Index I} (h : family A B y ∈ patch i) :
    ∃ S V : Set X, IsOpen S ∧ y ∈ S ∧ IsOpen V ∧ Nonempty
      (Kummer.graph S (Plot.system (family A B) i) ≃ₜ
        V × ({e : Edge I // ¬ e.node (family A B y)} → Kummer.Inactive.Mu)) := by
  obtain ⟨v,g,s⟩ := t.active p hy
  exact Blowup.resolved (p.plot hy) g s h

#print axioms Axes.active
#print axioms Axes.resolve

variable {q : Ambient I → X} {W : Set (Ambient I)} {S : Set X} {i : Index I}

def scope (W : Set (Ambient I)) (i : Index I) (q : Ambient I → X) (S : Set X) :=
  (W ∩ patch i) ∩ q ⁻¹' S

theorem scopeOpen [Fintype I] (p : Coordinates A B U q W) (op : IsOpen S) :
    IsOpen (scope W i q S) := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  exact inter_mem ((p.openW.inter (patchOpen i)).mem_nhds hx.1)
    ((p.cq _ hx.1.1).preimage_mem_nhds (op.mem_nhds hx.2))

def graphChart (p : Coordinates A B U q W)
    (hs : S ⊆ U ∩ family A B ⁻¹' (W ∩ patch i)) :
    Stable.graph (scope W i q S) i ≃ₜ Kummer.graph S (Plot.system (family A B) i) where
  toFun z := ⟨(z.val.2,q z.val.1),z.property.1.1.2,by
    intro e
    change z.val.2 e ^ 5 = e.t (i e) (family A B (q z.val.1))
    rw [p.onBase z.property.1.2 z.property.1.1.1.1 (hs z.property.1.1.2).1]
    exact z.property.2 e⟩
  invFun z := ⟨(family A B z.val.2,z.val.1),⟨⟨(hs z.property.1).2,by
    change q (family A B z.val.2) ∈ S
    rw [p.onParams (hs z.property.1).1 (hs z.property.1).2.1]
    exact z.property.1⟩,p.inside (hs z.property.1).1⟩,z.property.2⟩
  left_inv z := Subtype.ext (Prod.ext (p.onBase z.property.1.2 z.property.1.1.1.1
    (hs z.property.1.1.2).1) rfl)
  right_inv z := Subtype.ext (Prod.ext rfl (p.onParams (hs z.property.1).1
    (hs z.property.1).2.1))
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply Continuous.prodMk (continuous_snd.comp continuous_subtype_val)
    exact continuous_iff_continuousAt.mpr fun z =>
      (p.cq _ z.property.1.1.1.1).comp (f := Prod.fst ∘ Subtype.val)
        (continuous_fst.comp continuous_subtype_val).continuousAt
  continuous_invFun := by
    apply Continuous.subtype_mk
    refine Continuous.prodMk ?_ (continuous_fst.comp continuous_subtype_val)
    exact continuous_iff_continuousAt.mpr fun z =>
      (p.cont (hs z.property.1).1).comp (f := Prod.snd ∘ Subtype.val)
        (continuous_snd.comp continuous_subtype_val).continuousAt

#print axioms graphChart

/-- Full simultaneous root graph, with all inactive fifth roots retained. -/
def RootChart (x : Ambient I) (i : Index I) (d : ℕ) :=
  ∃ (X : Type) (_ : NormedAddCommGroup X) (_ : NormedSpace ℂ X)
    (_ : FiniteDimensional ℂ X), Module.finrank ℂ X = d ∧
    ∃ T : Set (Ambient I), ∃ V : Set X, IsOpen T ∧ x ∈ T ∧ T ⊆ patch i ∧
      IsOpen V ∧ V.Nonempty ∧ Nonempty (Stable.graph T i ≃ₜ
        V × ({e : Edge I // ¬ e.node x} → Kummer.Inactive.Mu))

theorem At.root [Fintype I] {x : Ambient I} (t : At x d)
    (hx : x ∈ base I) (hi : x ∈ patch i) : RootChart x i d := by
  obtain ⟨X,n,m,l,rk,A,B,U,q,W,p,ax,hw,hy⟩ := t
  have eq := p.onBase hx hw hy
  have good : family A B (q x) ∈ W ∩ patch i := eq.symm ▸ (show x ∈ W ∩ patch i from ⟨hw,hi⟩)
  have near : U ∩ family A B ⁻¹' (W ∩ patch i) ∈ 𝓝 (q x) :=
    inter_mem (p.op.mem_nhds hy)
      ((p.cont hy).preimage_mem_nhds ((p.openW.inter (patchOpen i)).mem_nhds good))
  obtain ⟨v,g,s⟩ := ax.active p.toRecipe hy
  obtain ⟨S,V,o,u,sub,o',z,⟨H⟩⟩ := Blowup.resolvedWithin (p.plot hy) g s good.2 near
  refine ⟨X,n,m,l,rk,scope W i q S,V,scopeOpen p o,⟨⟨hw,hi⟩,u⟩,fun _ h => h.1.2,
    o',⟨q x,z⟩,?_⟩
  have T := (graphChart p sub).trans H
  rw [eq] at T
  exact ⟨T⟩

theorem rootCover [Fintype I] (size : 2 ≤ Fintype.card I) {x : Ambient I}
    (hx : x ∈ base I) (hi : x ∈ patch i) : RootChart x i (Fintype.card I - 2) :=
  (cover size hx).root hx hi

theorem rootNine {x : Ambient (Fin 8)} (t : Object x) : RootChart x t.i 6 :=
  (nine t.mem).root t.mem t.valid

#print axioms rootCover
#print axioms rootNine

theorem finiteRoots : Finite Kummer.Inactive.Mu := by
  have f : {z : ℂ | z ^ 5 = 1}.Finite := by
    simpa [Polynomial.IsRoot,sub_eq_zero] using
      Polynomial.finite_setOfPred_isRoot (Polynomial.X_pow_sub_C_ne_zero (by decide : 0 < 5) (1:ℂ))
  exact f.to_subtype

abbrev Inactive (x : Ambient I) :=
  {e : Edge I // ¬ e.node x} → Kummer.Inactive.Mu

theorem finiteInactive [Fintype I] (x : Ambient I) : Finite (Inactive x) := by
  have : Finite Kummer.Inactive.Mu := finiteRoots
  unfold Inactive
  infer_instance

theorem discreteInactive [Fintype I] (x : Ambient I) : DiscreteTopology (Inactive x) := by
  have : Finite (Inactive x) := finiteInactive x
  infer_instance

/-- A full open restriction of a chosen simultaneous root chart. -/
structure Tile (I : Type) (d : ℕ) where
  x : Ambient I
  mem : x ∈ base I
  i : Index I
  T : Set (Ambient I)
  op : IsOpen T
  center : x ∈ T
  sub : T ⊆ patch i
  split :
    ∃ (X : Type) (_ : NormedAddCommGroup X) (_ : NormedSpace ℂ X)
      (_ : FiniteDimensional ℂ X), Module.finrank ℂ X = d ∧
      ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧
        Nonempty (Stable.graph T i ≃ₜ V × Inactive x)

theorem finiteTiles [Fintype I] (size : 2 ≤ Fintype.card I) :
    ∃ L : Finset (Tile I (Fintype.card I - 2)), base I ⊆ ⋃ p ∈ L, p.T := by
  apply (compact I).elim_finite_subcover Tile.T Tile.op
  intro x hx
  obtain ⟨i,hi⟩ := patchCover hx
  obtain ⟨X,n,m,l,rk,T,V,o,u,s,v,b,h⟩ := rootCover size hx hi
  exact mem_iUnion.mpr ⟨⟨x,hx,i,T,o,u,s,X,n,m,l,rk,V,v,b,h⟩,u⟩

theorem finitePresentation [Fintype I] (size : 2 ≤ Fintype.card I) :
    ∃ L : Finset (Tile I (Fintype.card I - 2)), ∀ (x : Ambient I) (A : Object x),
      ∃ p ∈ L, ∃ B : Object x, B.i = p.i ∧ (x,B.s) ∈ Stable.graph p.T p.i ∧
        Nonempty (Arrow A B) := by
  obtain ⟨L,h⟩ := finiteTiles size
  refine ⟨L,?_⟩
  intro x A
  obtain ⟨p,hp,m⟩ := mem_iUnion₂.mp (h A.mem)
  choose s hs using fun e : Edge I => RootModel.root (e.t (p.i e) x)
  let B : Object x := ⟨p.i,A.mem,p.sub m,s,hs⟩
  exact ⟨p,hp,B,rfl,⟨⟨m,A.mem⟩,hs⟩,Arrow.connected A B⟩

#print axioms discreteInactive
#print axioms finiteTiles
#print axioms finitePresentation

theorem finiteSheets [Fintype I] (size : 2 ≤ Fintype.card I) :
    ∃ L : Finset (Tile I (Fintype.card I - 2)), ∀ (x : Ambient I) (A : Object x),
      ∃ p ∈ L, ∃ B : Object x, B.i = p.i ∧ (x,B.s) ∈ Stable.graph p.T p.i ∧
        ∃ g : Arrow A B, ∃ O m, Sheet g O m := by
  obtain ⟨L,h⟩ := finitePresentation size
  refine ⟨L,?_⟩
  intro x A
  obtain ⟨p,hp,B,e,hB,⟨g⟩⟩ := h x A
  exact ⟨p,hp,B,e,hB,g,localArrow g⟩

theorem activeBound [Fintype I] {x : Ambient I} (size : 2 ≤ Fintype.card I)
    (hx : x ∈ base I) : Nat.card {e : Edge I // e.node x} ≤ Fintype.card I - 2 := by
  obtain ⟨X,n,m,l,_,A,B,U,q,W,p,ax,hw,hy⟩ := cover size hx
  obtain ⟨K,n',c,L,D,_,_,_,m⟩ := ax
  let E := {e : Edge I // e.node x}
  have law := m _ hy
  rw [p.onBase hx hw hy] at law
  choose k hk using fun e : E => (law _).mp e.property
  have inj : Function.Injective k := by
    intro i l eq
    exact Subtype.ext ((hk i).1.trans ((congrArg D eq).trans (hk l).1.symm))
  exact (Nat.card_le_card_of_injective k inj).trans_eq ((Nat.card_eq_fintype_card).trans c)

theorem atMostSix {x : Ambient (Fin 8)} (hx : x ∈ base (Fin 8)) :
    Nat.card {e : Edge (Fin 8) // e.node x} ≤ 6 := activeBound (by decide) hx

#print axioms finiteSheets
#print axioms activeBound
#print axioms atMostSix

variable {Y : Type} [NormedAddCommGroup Y] [NormedSpace ℂ Y] {C D : Data I Y} {V : Set Y}
    {Q : Ambient I → Y} {T : Set (Ambient I)} {x : X}

theorem compareReadings (p : Recipe A B U) (g : Coordinates C D V Q T)
    (hx : x ∈ U) (ht : family A B x ∈ T) (hv : Q (family A B x) ∈ V)
    {e : Edge I} {L : X →ₗ[ℂ] ℂ} {M : Y →ₗ[ℂ] ℂ}
    (l : Reading A B U e L) (m : Reading C D V e M) :
    ∃ H : X → ℂ, AnalyticAt ℂ H x ∧ H x ≠ 0 ∧
      H * ⇑L =ᶠ[𝓝 x] ⇑M ∘ Q ∘ family A B := by
  obtain ⟨a,i,k,h⟩ := l
  obtain ⟨b,j,l,u⟩ := m
  have gauge (z : X) (hz : z ∈ U) (t : family A B z ∈ T) (v : Q (family A B z) ∈ V) :
      Blowup.Gauge (fun j => j ∈ e.S) (family A B z) b j l ∧
      r b j l (family A B z) = M (Q (family A B z)) := by
    have w := u _ v
    rw [g.onBase (p.inside hz) t v] at w
    exact w
  have s := (h x hx).1
  have r := (gauge x hx ht hv).1
  refine ⟨_,Blowup.Gauge.analytic (p.plot hx) s r,s.nonzero r (p.inside hx),?_⟩
  filter_upwards [p.op.eventually_mem hx,(p.cont hx).eventually (g.openW.eventually_mem ht),
    (overlap g p hx ht).continuousAt.eventually (g.op.eventually_mem hv)] with z hz t v
  obtain ⟨h',a'⟩ := h z hz
  obtain ⟨g',b'⟩ := gauge z hz t v
  simp only [Pi.mul_apply,Function.comp_apply,← a',← b']
  exact h'.transform g' (p.inside hz)

abbrev Active (w : Ambient I) := {e : Edge I // e.node w}

/-- At every common center, both chart families simultaneously name
all the active edges by independent linear coordinates. The equations
are compared on a single open neighborhood of the source parameters. -/
theorem transition [Fintype I] {d' : ℕ}
    (p : Recipe A B U) (g : Coordinates C D V Q T)
    (a : Axes A B U d) (b : Axes C D V d')
    (hx : x ∈ U) (ht : family A B x ∈ T) (hv : Q (family A B x) ∈ V) :
    ∃ (L : Active (family A B x) → X →ₗ[ℂ] ℂ) (M : Active (family A B x) → Y →ₗ[ℂ] ℂ),
      (∀ e, Reading A B U e.val (L e) ∧ Reading C D V e.val (M e)) ∧
      (∀ w : Active (family A B x) → ℂ, ∃ z, ∀ e, L e z = w e) ∧
      (∀ w : Active (family A B x) → ℂ, ∃ z, ∀ e, M e z = w e) ∧
      ∃ R : Set X, ∃ P, IsOpen R ∧ x ∈ R ∧ R ⊆ U ∩ family A B ⁻¹' (T ∩ Q ⁻¹' V) ∧
        Kummer.Sheet R (fun e => ⇑(L e)) (fun e => ⇑(M e) ∘ Q ∘ family A B) P := by
  let E := Active (family A B x)
  obtain ⟨L,s,l⟩ := select a hx (fun e : E => e.val) Subtype.val_injective (fun e => e.property)
  obtain ⟨M,t,m⟩ := select b hv (fun e : E => e.val) Subtype.val_injective (by
    intro e
    rw [g.onBase (p.inside hx) ht hv]
    exact e.property)
  choose H op nz eq using fun e => compareReadings p g hx ht hv (s e) (t e)
  obtain ⟨P,R,o,r,k,_⟩ := Kummer.overlap (s := fun e => ⇑(L e))
    (t := fun e => ⇑(M e) ∘ Q ∘ family A B) op nz eq
  let O := U ∩ family A B ⁻¹' (T ∩ Q ⁻¹' V)
  have near : O ∈ 𝓝 x := inter_mem (p.op.mem_nhds hx)
    ((p.cont hx).preimage_mem_nhds ((target g).mem_nhds ⟨ht,hv⟩))
  obtain ⟨S,sub,os,y⟩ := mem_nhds_iff.mp near
  exact ⟨L,M,fun e => ⟨s e,t e⟩,l,m,R ∩ S,P,o.inter os,⟨r,y⟩,
    fun _ hz => sub hz.2,fun _ hz => k.ana _ hz.1,
    fun _ hz => k.nz _ hz.1,fun _ hz => k.eqn _ hz.1⟩

#print axioms select
#print axioms compareReadings
#print axioms transition
end Stable.Cover
