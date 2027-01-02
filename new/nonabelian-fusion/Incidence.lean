import Atlas
/- The boundary graph is laminar, and the arrows are local sheets on
the compactification itself. No coarse manifold assumption in this file. -/
set_option autoImplicit false
noncomputable section
open Filter Topology Set
namespace Stable
variable {I : Type} {x : Ambient I}
namespace Edge
variable {e f : Edge I}

/-- A node forces every internal distance to be arbitrarily small
compared with the distance from its anchor to each external point. -/
theorem near (h : e.node x) {b c : I} (hb : b ∈ e.S) (hc : c ∉ e.S) :
    ∀ᶠ y in 𝓝 x, ∀ z : Conf I, y = embed z →
      4 * ‖delta z e.a b‖ < ‖delta z e.a c‖ := by
  have h0 (z : Conf I) := norm_pos_iff.mpr (nz z (e.out ⟨c,hc⟩))
  by_cases eq : b = e.a
  · exact Eventually.of_forall fun _ z _ => by simpa [eq,delta] using h0 z
  have w : (4:ℝ)/5 < (x e.a b c).2 := by
    rw [show (x e.a b c).2 = 1 from h ⟨b,hb,eq⟩ ⟨c,hc⟩]; norm_num
  filter_upwards [(cv e.a b c).continuousAt.eventually (lt_mem_nhds w)] with y hy z he
  subst y
  change (4:ℝ)/5 < (1 + ‖delta z e.a b / delta z e.a c‖)⁻¹ at hy
  rw [norm_div,← one_div,lt_div_iff₀ (by positivity)] at hy
  have hh : 4 * (‖delta z e.a b‖ / ‖delta z e.a c‖) < 1 := by linarith
  rw [← mul_div_assoc,div_lt_one (h0 z)] at hh
  exact hh

theorem closer (h : e.node x) {a b c : I} (ha : a ∈ e.S) (hb : b ∈ e.S) (hc : c ∉ e.S) :
    ∀ᶠ y in 𝓝 x, ∀ z : Conf I, y = embed z → ‖delta z a b‖ < ‖delta z a c‖ := by
  filter_upwards [near h ha hc,near h hb hc] with y hy gy z hz
  have p := hy z hz
  have q := gy z hz
  have ab : ‖delta z a b‖ ≤ ‖delta z e.a b‖ + ‖delta z e.a a‖ := by
    simpa [delta] using norm_sub_le (z.val b - z.val e.a) (z.val a - z.val e.a)
  have ac : ‖delta z e.a c‖ ≤ ‖delta z a c‖ + ‖delta z e.a a‖ := by
    simpa [delta] using norm_add_le (z.val c - z.val a) (z.val a - z.val e.a)
  linarith [norm_nonneg (delta z e.a a)]

theorem laminar (hx : x ∈ base I) (h : e.node x) (g : f.node x)
    {a : I} (he : a ∈ e.S) (hf : a ∈ f.S) : e.S ⊆ f.S ∨ f.S ⊆ e.S := by
  by_contra! bad
  obtain ⟨b,hb,nb⟩ := Finset.not_subset.mp bad.1
  obtain ⟨c,hc,nc⟩ := Finset.not_subset.mp bad.2
  obtain ⟨y,⟨z,hz⟩,p,q⟩ := ((mem_closure_iff_frequently.mp hx).and_eventually
    ((closer h he hb nc).and (closer g hf hc nb))).exists
  exact (p z hz.symm).asymm (q z hz.symm)

theorem detected [DecidableEq I] (hx : x ∈ base I) (C : Finset (Finset I))
    (desc : ∀ s ∈ C, ∃ e : Edge I, e.S = s ∧ e.node x)
    {s : Finset I} (hs : s ∈ C) : ∃ a b, Cluster.Detect C s a b := by
  apply Cluster.pair _ hs
  constructor
  · intro t ht
    obtain ⟨e,rfl,_⟩ := desc _ ht
    exact e.large
  · intro t ht u hu a ht' hu'
    obtain ⟨e,rfl,h⟩ := desc _ ht
    obtain ⟨f,rfl,g⟩ := desc _ hu
    exact laminar hx h g ht' hu'
end Edge

def graph (U : Set (Ambient I)) (i : Index I) :=
  {p : Ambient I × (Edge I → ℂ) | p.1 ∈ U ∩ base I ∧
    ∀ e : Edge I, p.2 e ^ 5 = e.t (i e) p.1}

variable {A B : Object x}
structure Sheet (g : Arrow A B) (U : Set (Ambient I)) (m : Edge I → Ambient I → ℂ) : Prop where
  op : IsOpen U
  center : x ∈ U
  valid : U ⊆ patch A.i ∩ patch B.i
  through : ∀ e, m e x = g.m e
  cont : ∀ y ∈ U, ∀ e, ContinuousAt (m e) y
  power : ∀ y ∈ U, ∀ e : Edge I, m e y ^ 5 = e.u (A.i e) (B.i e) y
  regular : ∀ y ∈ U, ∀ e, m e y ≠ 0
  hol : ∀ {X : Type} [NormedAddCommGroup X] [NormedSpace ℂ X]
    {f : X → Ambient I} {z : X}, Plot f z → f z ∈ U → ∀ e, AnalyticAt ℂ (m e ∘ f) z

theorem localArrow [Fintype I] (g : Arrow A B) :
    ∃ U m, Sheet g U m := by
  let D (e : Edge I) := e.u (A.i e) (B.i e)
  choose a ha using fun e : Edge I =>
    Kummer.liftAt (u := fun w : ℂ => w) (x := D e x) analyticAt_id
      (Edge.invertible A.mem (A.valid e) (B.valid e)) (g.pow e)
  have near : ∀ᶠ y in 𝓝 x, y ∈ patch A.i ∩ patch B.i ∧ ∀ e, AnalyticAt ℂ (a e) (D e y) ∧
      a e (D e y) ^ 5 = D e y ∧ a e (D e y) ≠ 0 ∧ ContinuousAt (D e) y := by
    refine (((patchOpen A.i).inter (patchOpen B.i)).eventually_mem
      ⟨A.valid,B.valid⟩).and (eventually_all.mpr fun e => ?_)
    have c : ContinuousAt (D e) x := Edge.cu A.mem (A.valid e) (B.valid e)
    have b := (ha e).1
    have st : ∀ᶠ y in 𝓝 x, ContinuousAt (D e) y := by
      have l := A.valid e
      have r := B.valid e
      unfold D
      generalize A.i e = i at l ⊢
      generalize B.i e = j at r ⊢
      cases i with
      | none => exact (e.openFrame _ r).mono fun _ h => Edge.ct h
      | some i =>
        cases j with
        | some j =>
          exact (e.openFrame _ l).mono fun _ h =>
            (cr ((show e.Good i _ from h).inn j.1)).mul (cr ((show e.Good i _ from h).ext j.2))
        | none =>
          have ne : e.eqn i x ≠ 0 := mt (e.divisor A.mem i l).mp r
          filter_upwards [e.openFrame _ l,(cr (show e.Good i _ from l).mid).eventually_ne ne]
            with y hy ny
          exact (cr (show e.Good i _ from hy).mid).inv₀ ny
    exact (c.eventually b.ana.eventually_analyticAt).and ((c.eventually b.root).and
      ((c.eventually (b.ana.continuousAt.eventually_ne b.nz)).and st))
  obtain ⟨U,hU,op,mem⟩ := mem_nhds_iff.mp near
  refine ⟨U,fun e => a e ∘ D e,op,mem,fun _ hy => (hU hy).1,fun e => (ha e).2,
    fun _ hy e => ((hU hy).2 e).1.continuousAt.comp ((hU hy).2 e).2.2.2,
    fun _ hy e => ((hU hy).2 e).2.1,fun _ hy e => ((hU hy).2 e).2.2.1,?_⟩
  intro X _ _ f z hf hz e
  exact ((hU hz).2 e).1.comp (f := D e ∘ f)
    (hf.multiplier ((hU hz).1.1 e) ((hU hz).1.2 e))

variable {g : Arrow A B} {U : Set (Ambient I)} {m : Edge I → Ambient I → ℂ}
def Sheet.change (h : Sheet g U m) : graph U A.i ≃ₜ graph U B.i where
  toFun p := ⟨(p.val.1,fun e => m e p.val.1 * p.val.2 e),p.property.1,fun e => by
    obtain ⟨hy,hb⟩ := p.property.1
    obtain ⟨ha,hb'⟩ := h.valid hy
    dsimp only
    rw [mul_pow,h.power _ hy,p.property.2,Edge.transition hb (ha e) (hb' e)]⟩
  invFun p := ⟨(p.val.1,fun e => p.val.2 e / m e p.val.1),p.property.1,fun e => by
    obtain ⟨hy,hb⟩ := p.property.1
    obtain ⟨ha,hb'⟩ := h.valid hy
    dsimp only
    rw [div_pow,div_eq_iff (pow_ne_zero _ (h.regular _ hy e)),h.power _ hy,p.property.2,
      mul_comm,Edge.transition hb (ha e) (hb' e)]⟩
  left_inv p := Subtype.ext (Prod.ext rfl (funext fun e =>
    mul_div_cancel_left₀ _ (h.regular _ p.property.1.1 e)))
  right_inv p := Subtype.ext (Prod.ext rfl (funext fun e =>
    mul_div_cancel₀ _ (h.regular _ p.property.1.1 e)))
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply Continuous.prodMk (continuous_fst.comp continuous_subtype_val)
    apply continuous_pi
    intro e
    refine Continuous.mul ?_ ((continuous_apply e).comp (continuous_snd.comp continuous_subtype_val))
    exact continuous_iff_continuousAt.mpr fun p => (h.cont _ p.property.1.1 e).comp (f := fun q : graph U A.i => q.val.1)
      (continuous_fst.comp continuous_subtype_val).continuousAt
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply Continuous.prodMk (continuous_fst.comp continuous_subtype_val)
    apply continuous_pi
    intro e
    refine Continuous.div ((continuous_apply e).comp (continuous_snd.comp continuous_subtype_val))
      ?_ (fun p => h.regular _ p.property.1.1 e)
    exact continuous_iff_continuousAt.mpr fun p => (h.cont _ p.property.1.1 e).comp (f := fun q : graph U B.i => q.val.1)
      (continuous_fst.comp continuous_subtype_val).continuousAt

theorem Sheet.realizes (h : Sheet g U m) :
    (h.change ⟨(x,A.s),⟨h.center,A.mem⟩,A.root⟩).val = (x,B.s) :=
  Prod.ext rfl (funext fun e => by
    change m e x * A.s e = B.s e
    rw [h.through,g.map])

#print axioms Edge.laminar
#print axioms Edge.detected
#print axioms localArrow
#print axioms Sheet.change
#print axioms Sheet.realizes
end Stable
