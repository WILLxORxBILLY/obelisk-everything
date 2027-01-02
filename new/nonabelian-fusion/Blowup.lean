import Plumbing

/- One more affine label. From an arbitrary smaller chart, normalized
by the nearest old scale, insert a label without imposing a bound
on the depth of the older collisions. -/
set_option autoImplicit false
noncomputable section
open Filter Topology Set
namespace Stable.Blowup
variable {I X : Type}
def old (w : Ambient (Option I)) : Ambient I := fun a i k => w (some a) (some i) (some k)
def readout (q : Ambient I → X) (a b : I) (w : Ambient (Option I)) :=
  (q (old w),r (some a) none (some b) w)

def omitNew (z : Conf (Option I)) : Conf I :=
  ⟨fun i => z.val (some i),fun _ _ eq => Option.some.inj (z.property eq)⟩

@[simp] theorem restrict (z : Conf (Option I)) : old (embed z) = embed (omitNew z) := rfl

theorem co : Continuous (old (I := I)) := by
  unfold old
  fun_prop

theorem restrictBase {w : Ambient (Option I)} (hw : w ∈ base (Option I)) :
    old w ∈ base I := by
  apply mem_closure_iff_frequently.mpr
  apply (co.continuousAt (x := w)).tendsto.frequently
  refine (mem_closure_iff_frequently.mp hw).mono ?_
  rintro _ ⟨z,rfl⟩
  exact ⟨omitNew z,rfl⟩

variable [NormedAddCommGroup X] [NormedSpace ℂ X]
  {A B : Data I X} {U : Set X} {q : Ambient I → X} {W : Set (Ambient I)}
  {a b : I}

def guard (a b : I) (x : Ambient I) (t : ℂ) :=
  ∀ i, i ≠ a → ok a b i x ∧ 1 - t * r a b i x ≠ 0

def domain (A B : Data I X) (U : Set X) (W : Set (Ambient I)) (a b : I) :=
  {y : X × ℂ | y.1 ∈ U ∧ family A B y.1 ∈ W ∧ guard a b (family A B y.1) y.2}

def region (W : Set (Ambient I)) (a b : I) :=
  {w : Ambient (Option I) | old w ∈ W ∧ ok (some a) none (some b) w}

theorem domainOpen [Finite I] (p : Recipe.Readout A B U q W) (a b : I) :
    IsOpen (domain A B U W a b) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro y ⟨hy,hW,g⟩
  have c := (p.cont hy).comp (f := Prod.fst) (x := y) continuousAt_fst
  refine ((continuousAt_fst.eventually (p.op.eventually_mem hy)).and
    ((c.eventually (p.openW.eventually_mem hW)).and
      (eventually_all.mpr fun i => ?_)) : ∀ᶠ z in 𝓝 y, z.1 ∈ U ∧ family A B z.1 ∈ W ∧
        ∀ i, i ≠ a → ok a b i (family A B z.1) ∧ 1 - z.2 * r a b i (family A B z.1) ≠ 0)
  by_cases h : i = a
  · exact Eventually.of_forall fun _ e => False.elim (e h)
  obtain ⟨h1,h2⟩ := g i h
  have s : ContinuousAt (fun z : X × ℂ => 1 - z.2 * r a b i (family A B z.1)) y :=
    continuousAt_const.sub (continuousAt_snd.mul ((cr h1).comp (f := family A B ∘ Prod.fst) c))
  filter_upwards [c.eventually (stays h1),s.eventually_ne h2] with z a1 a2 _
  exact ⟨a1,a2⟩

theorem regionOpen (op : IsOpen W) (a b : I) : IsOpen (region W a b) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro w ⟨m,k⟩
  exact (co.continuousAt.eventually (op.eventually_mem m)).and (stays k)

theorem crd (p : Recipe.Readout A B U q W) (w : Ambient (Option I))
    (hw : w ∈ region W a b) : ContinuousAt (readout q a b) w :=
  ((p.cq _ hw.1).comp (f := old) co.continuousAt).prodMk (cr hw.2)

variable [DecidableEq I]

def N (A B : Data I X) (a b h i : I) (y : X × ℂ) : ℂ :=
  if h = a then y.2 * r a b i (family A B y.1)
  else A h a i y.1 * (1 - y.2 * r a b h (family A B y.1))

def D (B : Data I X) (a h i : I) (y : X × ℂ) : ℂ :=
  if h = a then 1 else B h a i y.1

theorem normal (p : Recipe.Readout A B U q W) {y : X × ℂ} (hy : y ∈ domain A B U W a b)
    {h i : I} (hi : i ≠ h) : AnalyticAt ℂ (N A B a b h i) y ∧
    AnalyticAt ℂ (D B a h i) y ∧ (N A B a b h i y ≠ 0 ∨ D B a h i y ≠ 0) := by
  have f (k : I) (hk : k ≠ a) : AnalyticAt ℂ (fun u : X × ℂ =>
      u.2 * r a b k (family A B u.1)) y :=
    analyticAt_snd.mul (((p.plot hy.1).ana a b k (hy.2.2 k hk).1).comp
      (f := Prod.fst) analyticAt_fst)
  by_cases he : h = a
  · subst h
    unfold N D; simp only [ite_true]
    exact ⟨f i hi, analyticAt_const, Or.inr one_ne_zero⟩
  obtain ⟨ha,hb,e⟩ := p.regular _ hy.1 h a i
  unfold N D; simp only [ite_eq_right he]
  exact ⟨(ha.comp (f := Prod.fst) analyticAt_fst).mul ((analyticAt_const (v := (1:ℂ))).sub (f h he)),
    hb.comp (f := Prod.fst) analyticAt_fst,
    e.imp_left (fun h' => mul_ne_zero h' (hy.2.2 h he).2)⟩

abbrev Row (X : Type) := (X × ℂ → ℂ) × (X × ℂ → ℂ)
def row (A B : Data I X) (a b : I) : Option I → Option I → Option I → Row X
  | some h, some i, some k => (fun y => A h i k y.1, fun y => B h i k y.1)
  | some h, none, some k =>
    if k = h then (0,1) else (N A B a b h k,D B a h k)
  | some h, some i, none =>
    if i = h then (0,1) else (D B a h i,N A B a b h i)
  | none, some i, some k =>
    if k = i then (1,1) else (N A B a b i k, N A B a b i k - D B a i k)
  | some _, none, none => (1,1)
  | none, _, none => (0,1)
  | none, none, some _ => (0,1)

def num (A B : Data I X) (a b : I) : Data (Option I) (X × ℂ) :=
  fun h i k => (row A B a b h i k).1
def den (A B : Data I X) (a b : I) : Data (Option I) (X × ℂ) :=
  fun h i k => (row A B a b h i k).2

def Regular (y : X × ℂ) (R : Row X) :=
  AnalyticAt ℂ R.1 y ∧ AnalyticAt ℂ R.2 y ∧ (R.1 y ≠ 0 ∨ R.2 y ≠ 0)

theorem regular (p : Recipe.Readout A B U q W) {y : X × ℂ} (hy : y ∈ domain A B U W a b)
    (h i k : Option I) : Regular y (row A B a b h i k) := by
  have zero : Regular y (0,1) := ⟨analyticAt_const,analyticAt_const,Or.inr one_ne_zero⟩
  have one : Regular y (1,1) := ⟨analyticAt_const,analyticAt_const,Or.inr one_ne_zero⟩
  rcases h with _|h <;> rcases i with _|i <;> rcases k with _|k
  · exact zero
  · exact zero
  · exact zero
  · rw [row]
    split
    · exact one
    next ne =>
      obtain ⟨c,d,e⟩ := normal p hy ne
      refine ⟨c,c.sub d,?_⟩
      by_cases n : N A B a b i k y = 0
      · right
        change N A B a b i k y - D B a i k y ≠ 0
        rw [n,zero_sub]
        exact neg_ne_zero.mpr (e.resolve_left (not_not.mpr n))
      · exact Or.inl n
  · exact one
  · rw [row]
    split
    · exact zero
    next ne => exact normal p hy ne
  · rw [row]
    split
    · exact zero
    next ne =>
      obtain ⟨c,d,e⟩ := normal p hy ne
      exact ⟨d,c,e.symm⟩
  · obtain ⟨c,d,e⟩ := p.regular _ hy.1 h i k
    exact ⟨c.comp (f := Prod.fst) analyticAt_fst, d.comp (f := Prod.fst) analyticAt_fst,e⟩

def Smooth (A B : Data I X) (x : X) (z : Conf I) :=
  ∀ h i k, B h i k x ≠ 0 ∧ A h i k x / B h i k x = delta z h i / delta z h k

omit [NormedAddCommGroup X] [NormedSpace ℂ X] [DecidableEq I] in
theorem eval {x : X} {z : Conf I} (sm : Smooth A B x z) :
    family A B x = embed z := by
  funext h i k
  obtain ⟨n,e⟩ := sm h i k
  simp only [family,embed,scale _ _ n,e]

omit [NormedAddCommGroup X] [NormedSpace ℂ X] [DecidableEq I] in
theorem unEval {x : X} {z : Conf I} (e : family A B x = embed z) :
    Smooth A B x z := by
  intro h i k
  have f : ratio (A h i k x) (B h i k x) = pack (delta z h i / delta z h k) :=
    congrFun (congrFun (congrFun e h) i) k
  have n : B h i k x ≠ 0 := finiteRatio _ _ (by rw [f]; unfold pack; dsimp; positivity)
  rw [scale _ _ n] at f
  exact ⟨n,by simpa only [unpack] using congrArg read f⟩

def New (a b : I) (t : ℂ) (z : Conf (Option I)) :=
  z.val none = z.val (some a) + t * delta (omitNew z) a b

omit [NormedAddCommGroup X] [NormedSpace ℂ X] in
theorem newValue {y : X × ℂ} {z : Conf (Option I)} (sm : Smooth A B y.1 (omitNew z))
    (fresh : New a b y.2 z) {h i : I} (hi : i ≠ h) :
    D B a h i y ≠ 0 ∧ N A B a b h i y / D B a h i y =
      delta z (some h) none / delta z (some h) (some i) := by
  have w : delta z (some h) none =
      delta (omitNew z) h a + y.2 * delta (omitNew z) a b := by
    unfold delta
    rw [fresh]
    change _ + _ * (z.val (some b) - z.val (some a)) - _ =
      z.val (some a) - z.val (some h) + _ * (z.val (some b) - z.val (some a))
    ring
  rw [w]
  change _ ∧ _ = _ / delta (omitNew z) h i
  unfold N D
  by_cases e : h = a
  · subst h
    simp only [ite_true,eval sm,re,div_one,delta,sub_self,zero_add]
    exact ⟨one_ne_zero, (mul_div_assoc _ _ _).symm⟩
  simp only [ite_eq_right e,eval sm,re]
  obtain ⟨n,t⟩ := sm h a i
  refine ⟨n,?_⟩
  rw [mul_div_right_comm,t]
  have k : delta (omitNew z) h a = -delta (omitNew z) a h := by
    unfold delta; rw [neg_sub]
  rw [k]
  have hn := nz (omitNew z) e
  have hm := nz (omitNew z) hi
  field_simp
  ring


omit [NormedAddCommGroup X] [NormedSpace ℂ X] in
theorem allValues {y : X × ℂ} {z : Conf (Option I)} (sm : Smooth A B y.1 (omitNew z))
    (fresh : New a b y.2 z) :
    Smooth (num A B a b) (den A B a b) y z := by
  intro h i k
  unfold num den
  rcases h with _|h <;> rcases i with _|i <;> rcases k with _|k
  · simp [row,delta]
  · simp [row,delta]
  · simp [row,delta]
  · rw [row]
    split
    next e =>
      subst k
      simp [div_self (nz z (show some i ≠ none by simp))]
    next ne =>
      obtain ⟨n,eq⟩ := newValue sm fresh ne
      let u := delta z (some i) none
      let v := delta z (some i) (some k)
      have nv : v ≠ 0 := nz z (mt Option.some.inj ne)
      have p : delta z none (some i) = -u := by unfold u delta; rw [neg_sub]
      have q : delta z none (some k) = -(u - v) := by
        unfold u v delta; ring
      have ns : u-v ≠ 0 := by
        apply neg_ne_zero.mp
        rw [← q]
        exact nz z (by simp)
      have g : N A B a b i k y = u / v * D B a i k y := (div_eq_iff n).mp eq
      have w : N A B a b i k y - D B a i k y =
          (u-v)/v * D B a i k y := by
        rw [g,sub_div,div_self nv,sub_mul,one_mul]
      dsimp only [Pi.sub_apply]
      rw [w,g,p,q,neg_div_neg_eq]
      refine ⟨mul_ne_zero (div_ne_zero ns nv) n,?_⟩
      rw [mul_div_mul_right _ _ n,div_div_div_cancel_right₀ nv]
  · simp [row,div_self (nz z (show none ≠ some h by simp))]
  · rw [row]
    split
    next e => subst k; simp [delta]
    next ne => exact newValue sm fresh ne
  · rw [row]
    split
    next e => subst i; simp [delta]
    next ne =>
      obtain ⟨n,eq⟩ := newValue sm fresh ne
      have nz' := div_ne_zero (nz z (show none ≠ some h by simp))
        (nz z (mt Option.some.inj ne))
      rw [← eq] at nz'
      have nn : N A B a b h i y ≠ 0 := fun e => nz' (by rw [e,zero_div])
      refine ⟨nn,?_⟩
      simpa only [inv_div] using congrArg Inv.inv eq
  · exact sm h i k


omit [DecidableEq I] in
theorem perturb [Finite I] (hne : b ≠ a) (z : Conf I) (t : ℂ) :
    ∃ᶠ s in 𝓝 t, ∃ z' : Conf (Option I), omitNew z' = z ∧ New a b s z' := by
  have near : ∀ᶠ s in 𝓝[≠] t, ∀ i, s ≠ delta z a i / delta z a b := by
    refine eventually_all.mpr fun i => ?_
    by_cases e : t = delta z a i / delta z a b
    · rw [← e]; exact self_mem_nhdsWithin
    exact eventually_ne_nhdsWithin e
  apply (near.frequently.filter_mono nhdsWithin_le_nhds).mono
  intro s hs
  let w := z.val a + s * delta z a b
  have nw (i : I) : w ≠ z.val i := by
    intro eq
    apply hs i
    rw [eq_div_iff (nz z hne),delta]
    change z.val a + s * delta z a b = z.val i at eq
    exact (eq_sub_iff_add_eq.mpr ((add_comm _ _).trans eq))
  let f (i : Option I) := i.elim w z.val
  have inj : Function.Injective f := by
    rintro (_|i) (_|j) e
    · rfl
    · exact False.elim (nw j e)
    · exact False.elim (nw i e.symm)
    · exact congrArg some (z.property e)
  exact ⟨⟨f,inj⟩,rfl,rfl⟩

theorem dense [Finite I] (p : Recipe.Readout A B U q W) (hne : b ≠ a)
    (y : X × ℂ) (hy : y ∈ domain A B U W a b) :
    ∃ᶠ t in 𝓝 y, ∃ z : Conf (Option I), Smooth (num A B a b) (den A B a b) t z := by
  rcases y with ⟨x,t⟩
  rw [nhds_prod_eq,frequently_iff]
  intro S hS
  obtain ⟨V,hV,T,hT,m⟩ := mem_prod_iff.mp hS
  obtain ⟨x',vx,z,sm⟩ := frequently_iff.mp (p.smooth _ hy.1) hV
  obtain ⟨s,ts,z',e,h⟩ := frequently_iff.mp (perturb hne z t) hT
  subst z
  exact ⟨(x',s),m ⟨vx,ts⟩,z',allValues sm h⟩

theorem recipe [Finite I] (p : Recipe.Readout A B U q W) (hne : b ≠ a) :
    Recipe (num A B a b) (den A B a b) (domain A B U W a b) where
  op := domainOpen p _ _
  regular _ hy := regular p hy
  smooth := dense p hne

omit [NormedAddCommGroup X] [NormedSpace ℂ X] in
theorem fixed (y : X × ℂ) : old (family (num A B a b) (den A B a b) y) = family A B y.1 := rfl

omit [DecidableEq I] in
theorem self (p : Recipe.Readout A B U q W) {x : X} (hx : x ∈ U)
    (hne : b ≠ a) (h : ok a b b (family A B x)) : r a b b (family A B x) = 1 := by
  apply extend (p.inside hx) (cr h) (continuousAt_const (y := (1:ℂ)))
  intro z
  rw [re,div_self (nz z hne)]


theorem readNew (p : Recipe.Readout A B U q W) {y : X × ℂ} (hy : y ∈ domain A B U W a b)
    (hne : b ≠ a) : family (num A B a b) (den A B a b) y (some a) none (some b) = pack y.2 := by
  simp only [family,num,den,row,ite_eq_right hne,N,D,ite_true]
  rw [self p hy.1 hne (hy.2.2 b hne).1,mul_one,scale _ _ one_ne_zero,div_one]

theorem inverse [Finite I] (p : Recipe.Readout A B U q W) (hne : b ≠ a) :
    Recipe.Readout (num A B a b) (den A B a b) (domain A B U W a b)
      (readout q a b) (region W a b) where
  toRecipe := recipe p hne
  openW := regionOpen p.openW _ _
  cq := crd p
  left y hy z e := by
    rw [e]
    apply Prod.ext
    · exact p.onParams hy.1 hy.2.1
    · unfold readout r
      dsimp only
      rw [readNew p hy hne,unpack]
  right z hw hu := by
    apply eval
    apply allValues
    · exact unEval (p.right (omitNew z) hw.1 hu.1)
    · change z.val none = z.val (some a) + r (some a) none (some b) (embed z) *
        delta (omitNew z) a b
      rw [re,show delta (omitNew z) a b = delta z (some a) (some b) from rfl,
        div_mul_cancel₀ _ (nz z (mt Option.some.inj hne)),delta]
      ring

omit [DecidableEq I] in
theorem insert [Finite I] [DecidableEq I] (p : Recipe.Readout A B U q W)
    {w : Ambient (Option I)} (hw : w ∈ base (Option I)) (hm : old w ∈ W)
    (hu : q (old w) ∈ U) (hne : b ≠ a) (ht : ok (some a) none (some b) w)
    (h : ∀ i : I, i ≠ a → ok a b i (old w) ∧
      1 - r (some a) none (some b) w * r a b i (old w) ≠ 0) :
    ∃ A' B' : Data (Option I) (X × ℂ), ∃ U' W',
      Recipe.Readout A' B' U' (readout q a b) W' ∧ w ∈ W' ∧ readout q a b w ∈ U' := by
  refine ⟨num A B a b,den A B a b,domain A B U W a b,region W a b,
    inverse p hne,⟨hm,ht⟩,hu,?_⟩
  unfold readout
  dsimp only
  rw [p.onBase (restrictBase hw) hm hu]
  exact ⟨hm,h⟩

#print axioms restrictBase
#print axioms normal
#print axioms regular
#print axioms allValues
#print axioms perturb
#print axioms recipe
#print axioms readNew
#print axioms inverse
#print axioms insert

end Stable.Blowup

namespace Stable.Blowup
variable {I : Type}

/-- A named scale reading at any anchor, on a neighborhood of the node.
At the node all inside/outside ratios are zero. -/
structure Gauge (S : I → Prop) (x : Ambient I) (a i k : I) : Prop where
  ha : S a
  hi : S i
  hk : ¬ S k
  diff : i ≠ a
  inn : ∀ j, S j → ok a j i x
  out : ∀ l, ¬ S l → ok a k l x
  mix : ∀ j, S j → ok a j k x

variable {S : I → Prop} {x : Ambient I} {a i k b j l : I}

def unit (a i k b j l : I) (x : Ambient I) :=
  (r a j i x - r a b i x) * (r a k l x * (1 - r b a l x))

namespace Gauge
theorem extNe (h : Gauge S x a i k) : k ≠ a :=
  fun e => h.hk (e.symm ▸ h.ha)

theorem cu (h : Gauge S x a i k) (g : Gauge S x b j l) :
    ContinuousAt (unit a i k b j l) x :=
  by
    have c := (cr (h.inn j g.hi)).sub (cr (h.inn b g.ha))
    have p := (continuousAt_const (y := (1:ℂ))).sub (cr (g.mix a h.ha))
    have d := (cr (h.out l g.hk)).mul p
    have v := c.mul d
    exact v

theorem formula (h : Gauge S x a i k) (g : Gauge S x b j l) (z : Conf I) :
    unit a i k b j l (embed z) = delta z b j / delta z a i * (delta z a k / delta z b l) := by
  unfold unit
  simp only [re,← sub_div]
  have h1 := nz z (show l ≠ a from fun e => g.hk (e.symm ▸ h.ha))
  have h2 := nz z g.extNe
  have h3 := nz z h.diff
  rw [show delta z a j - delta z a b = delta z b j by unfold delta; ring]
  congr 1
  field_simp
  unfold delta
  ring

theorem transform (h : Gauge S x a i k) (g : Gauge S x b j l) (hx : x ∈ base I) :
    unit a i k b j l x * r a i k x = r b j l x := by
  apply extend hx ((h.cu g).mul (cr (h.mix i h.hi))) (cr (g.mix j g.hi))
  intro z
  rw [Pi.mul_apply,h.formula g,re,re]
  have := nz z h.diff
  have := nz z h.extNe
  have := nz z g.extNe
  field_simp

theorem inverse (h : Gauge S x a i k) (g : Gauge S x b j l) (hx : x ∈ base I) :
    unit a i k b j l x * unit b j l a i k x = 1 := by
  apply extend hx ((h.cu g).mul (g.cu h)) (continuousAt_const (y := (1:ℂ)))
  intro z
  rw [Pi.mul_apply,h.formula g,g.formula h]
  have := nz z h.diff
  have := nz z h.extNe
  have := nz z g.diff
  have := nz z g.extNe
  field_simp

theorem nonzero (h : Gauge S x a i k) (g : Gauge S x b j l) (hx : x ∈ base I) :
    unit a i k b j l x ≠ 0 := by
  intro h0
  have e := h.inverse g hx
  rw [h0,zero_mul] at e
  exact zero_ne_one e


theorem staysGauge [Finite I] (h : Gauge S x a i k) : ∀ᶠ w in 𝓝 x, Gauge S w a i k := by
  have inn : ∀ᶠ w in 𝓝 x, ∀ j, S j → ok a j i w := by
    refine eventually_all.mpr fun j => ?_
    by_cases n : S j
    · exact (stays (h.inn _ n)).mono fun _ e _ => e
    exact Eventually.of_forall fun _ p => False.elim (n p)
  have out : ∀ᶠ w in 𝓝 x, ∀ l, ¬ S l → ok a k l w := by
    refine eventually_all.mpr fun l => ?_
    by_cases n : S l
    · exact Eventually.of_forall fun _ p => False.elim (p n)
    exact (stays (h.out _ n)).mono fun _ e _ => e
  have mix : ∀ᶠ w in 𝓝 x, ∀ j, S j → ok a j k w := by
    refine eventually_all.mpr fun j => ?_
    by_cases n : S j
    · exact (stays (h.mix _ n)).mono fun _ e _ => e
    exact Eventually.of_forall fun _ p => False.elim (n p)
  filter_upwards [inn,out,mix] with w e f t
  exact ⟨h.ha,h.hi,h.hk,h.diff,e,f,t⟩

variable {X : Type} [NormedAddCommGroup X] [NormedSpace ℂ X]
    {y : X} {f : X → Ambient I}
theorem analytic (p : Plot f y)
    (h : Gauge S (f y) a i k) (g : Gauge S (f y) b j l) :
    AnalyticAt ℂ (unit a i k b j l ∘ f) y := by
  have c := (p.ana _ _ _ (h.inn j g.hi)).sub (p.ana _ _ _ (h.inn b g.ha))
  have t := (analyticAt_const (v := (1:ℂ))).sub (p.ana _ _ _ (g.mix a h.ha))
  have d := (p.ana _ _ _ (h.out l g.hk)).mul t
  have v := c.mul d
  exact v

theorem germ [Finite I] (p : Plot f y)
    (h : Gauge S (f y) a i k) (g : Gauge S (f y) b j l) :
    (unit a i k b j l ∘ f) * (r a i k ∘ f) =ᶠ[𝓝 y] r b j l ∘ f := by
  filter_upwards [p.nearby,p.cont.eventually h.staysGauge,p.cont.eventually g.staysGauge]
    with z hz he ge
  exact he.transform ge hz

theorem lift [Finite I] (p : Plot f y)
    (h : Gauge S (f y) a i k) (g : Gauge S (f y) b j l) :
    ∃ m, Kummer.Branch y (unit a i k b j l ∘ f) m ∧
      ∀ᶠ z in 𝓝 y, m z ^ 5 * r a i k (f z) = r b j l (f z) := by
  obtain ⟨m,hm⟩ := Kummer.lift (analytic p h g) (h.nonzero g p.nearby.self_of_nhds)
  refine ⟨m,hm,?_⟩
  filter_upwards [hm.root,germ p h g] with z a' b'
  rw [a']
  exact b'


theorem zeroOk (x : Ambient I) (hx : x ∈ base I) (a k : I) : ok a a k x := by
  have s : (x a a k).2 = 1 := by
    apply tendsto_nhds_unique_of_frequently_eq (cv a a k).continuousAt
      (continuousAt_const (y := (1:ℝ)))
    apply (mem_closure_iff_frequently.mp hx).mono
    rintro _ ⟨z,rfl⟩
    simp [embed,pack,delta]
  unfold ok
  rw [s]; exact zero_lt_one

theorem ofGood {e : Edge I} {q : e.Pair} (hx : x ∈ base I)
    (h : e.Good q x) (g : e.node x) : Gauge (fun i => i ∈ e.S) x e.a q.1 q.2 := by
  refine ⟨e.inside,q.1.property.1,q.2.property,q.1.property.2,?_,?_,?_⟩
  · intro i hi
    by_cases n : i = e.a
    · subst i; exact zeroOk x hx e.a q.1
    exact h.inn ⟨i,hi,n⟩
  · intro l hl; exact h.ext ⟨l,hl⟩
  · intro j hj
    by_cases n : j = e.a
    · subst j; exact zeroOk x hx e.a q.2
    unfold ok
    rw [show (x e.a j q.2).2 = 1 from g ⟨j,hj,n⟩ q.2]
    exact zero_lt_one
end Gauge

theorem reading (hx : x ∈ base I) (a i k : I) {g : Ambient I → ℂ}
    (c : ContinuousAt g x) (e : ∀ z : Conf I, g (embed z) = r a i k (embed z)) :
    (x a i k).2 * (1 + ‖g x‖) = 1 := by
  apply tendsto_nhds_unique_of_frequently_eq
    ((cv a i k).continuousAt.mul (continuousAt_const.add c.norm))
    (continuousAt_const (y := (1:ℝ)))
  apply (mem_closure_iff_frequently.mp hx).mono
  rintro _ ⟨z,rfl⟩
  change (embed z a i k).2 * (1 + ‖g (embed z)‖) = 1
  rw [e,re]; exact inv_mul_cancel₀ (by positivity : 1 + ‖delta z a i / delta z a k‖ ≠ 0)

theorem vanishes (hx : x ∈ base I) (ho : ok a i k x) :
    (x a i k).2 = 1 ↔ r a i k x = 0 := by
  have w := weight hx ho
  constructor
  · intro g; rw [g] at w; simpa using w
  · intro g; simpa [g] using w

theorem shift (hx : x ∈ base I) (ha : k ≠ a) (hi : k ≠ i) (e : (x a i k).2 = 1) :
    (x i a k).2 = 1 := by
  have u : ok a i k x := by unfold ok; rw [e]; norm_num
  have v := (vanishes hx u).mp e
  let f := fun w => -r a i k w / (1 - r a i k w)
  have c : ContinuousAt f x :=
    (cr u).neg.div (continuousAt_const.sub (cr u)) (by simp [v])
  have eq (z : Conf I) : f (embed z) = r i a k (embed z) := by
    simp only [f,re]
    have n := nz z ha
    have m := nz z hi
    rw [one_sub_div n,show delta z a k - delta z a i = delta z i k by unfold delta; ring]
    field_simp
    unfold delta
    ring
  have w := reading hx i a k c eq
  simpa [f,v] using w

theorem vanishProduct (hx : x ∈ base I) (n : b ≠ a)
    (ho : ok a i b x) (g : ok a b k x) (h : r a i b x = 0) :
    (x a i k).2 = 1 := by
  have eq (z : Conf I) : (r a i b * r a b k) (embed z) = r a i k (embed z) := by
    rw [Pi.mul_apply,re,re,re,← mul_div_assoc,div_mul_cancel₀ _ (nz z n)]
  have w := reading hx a i k ((cr ho).mul (cr g)) eq
  simpa [h] using w

theorem unitOk (hx : x ∈ base I) (ha : i ≠ a) : ok a i i x := by
  have e := reverse hx ha ha
  unfold ok; linarith

theorem pairGauge {w : Ambient (Option I)} (hw : w ∈ base (Option I)) (hne : b ≠ a)
    (ht : ok (some a) none (some b) w) (h : ∀ i : I, i ≠ a → ok a b i (old w))
    (e : Edge (Option I)) (m : ∀ j, j ∈ e.S ↔ j = some a ∨ j = none) :
    Gauge (fun j => j ∈ e.S) w (some a) none (some b) := by
  refine ⟨(m _).mpr (Or.inl rfl),(m _).mpr (Or.inr rfl),?_,by simp,?_,?_,?_⟩
  · exact fun g => hne (Option.some.inj (((m _).mp g).resolve_right (by simp)))
  · intro j hj
    rcases (m j).mp hj with rfl|rfl
    · exact Gauge.zeroOk _ hw _ _
    · exact unitOk hw (by simp)
  · rintro (_|l) g
    · exact False.elim (g ((m _).mpr (Or.inr rfl)))
    exact h l (fun e => g ((m _).mpr (Or.inl (congrArg some e))))
  · intro j hj
    rcases (m j).mp hj with rfl|rfl
    · exact Gauge.zeroOk _ hw _ _
    · exact ht

theorem pairNode {w : Ambient (Option I)} (hw : w ∈ base (Option I))
    (hne : b ≠ a) (ht : ok (some a) none (some b) w)
    (h : ∀ i : I, i ≠ a → ok a b i (old w))
    (e : Edge (Option I)) (S : ∀ j, j ∈ e.S ↔ j = some a ∨ j = none) :
    e.node w ↔ r (some a) none (some b) w = 0 := by
  have ga := pairGauge hw hne ht h e S
  constructor
  · intro node
    apply (vanishes hw ht).mp
    rcases (S _).mp e.inside with u|u
    · have g := node ⟨none,ga.hi,by rw [u]; simp⟩ ⟨some b,ga.hk⟩
      change (w e.a none (some b)).2 = 1 at g
      rwa [u] at g
    · have g := node ⟨some a,ga.ha,by rw [u]; simp⟩ ⟨some b,ga.hk⟩
      change (w e.a (some a) (some b)).2 = 1 at g
      rw [u] at g
      exact shift hw (by simp) (mt Option.some.inj hne) g
  · intro z i k
    have ka : k.val ≠ some a := fun eq => k.property (eq.symm ▸ ga.ha)
    have kt : k.val ≠ none := fun eq => k.property (eq.symm ▸ ga.hi)
    have g := vanishProduct hw (mt Option.some.inj hne) ht (ga.out _ k.property) z
    have neq := i.property.2
    change (w e.a i.val k.val).2 = 1
    rcases (S _).mp e.inside with u|u
    · have v := ((S i.val).mp i.property.1).resolve_left (fun e => neq (e.trans u.symm))
      exact (congrArg (fun pair : Option I × Option I => (w pair.1 pair.2 k.val).2)
        (show (e.a,i.val) = (some a,none) from Prod.ext u v)).trans g
    · have v := ((S i.val).mp i.property.1).resolve_right (fun e => neq (e.trans u.symm))
      have hg : (w none (some a) k.val).2 = 1 := shift hw ka kt g
      exact (congrArg (fun pair : Option I × Option I => (w pair.1 pair.2 k.val).2)
        (show (e.a,i.val) = (none,some a) from Prod.ext u v)).trans hg

#print axioms Gauge.transform
#print axioms Gauge.inverse
#print axioms Gauge.nonzero
#print axioms Gauge.germ
#print axioms Gauge.lift
#print axioms Gauge.ofGood
#print axioms pairGauge
#print axioms pairNode

theorem Gauge.cocycle {c d f : I} (hx : x ∈ base I)
    (h : Gauge S x a i k) (g : Gauge S x b j l) (t : Gauge S x c d f) :
    unit a i k b j l x * unit b j l c d f x = unit a i k c d f x := by
  apply extend hx ((h.cu g).mul (g.cu t)) (h.cu t)
  intro z
  rw [Pi.mul_apply,h.formula g,g.formula t,h.formula t]
  have := nz z h.diff
  have := nz z t.extNe
  have := nz z g.diff
  have := nz z g.extNe
  field_simp

theorem forceOk (hx : x ∈ base I) (a i k : I) {g : Ambient I → ℂ}
    (c : ContinuousAt g x) (e : ∀ z : Conf I, g (embed z) = r a i k (embed z)) :
    ok a i k x := by
  have u := reading hx a i k c e
  have s : 0 < 1 + ‖g x‖ := by positivity
  unfold ok
  exact (mul_pos_iff_of_pos_right s).mp (by rw [u]; exact zero_lt_one)

theorem productOk (hx : x ∈ base I) (n : b ≠ a)
    (ho : ok a i b x) (g : ok a b k x) : ok a i k x := by
  apply forceOk hx _ _ _ ((cr ho).mul (cr g))
  intro z
  rw [Pi.mul_apply,re,re,re,← mul_div_assoc,div_mul_cancel₀ _ (nz z n)]

theorem oneMinus (hx : x ∈ base I) (hk : k ≠ a) (ho : ok a i k x)
    (h : 1 - r a i k x ≠ 0) : ok k i a x ∧ ok k a i x := by
  have e (z : Conf I) : 1 - r a i k (embed z) = r k i a (embed z) := by
    have := nz z hk
    have := nz z hk.symm
    rw [re,re]
    field_simp
    unfold delta
    ring
  refine ⟨forceOk hx _ _ _ (continuousAt_const.sub (cr ho)) e,?_⟩
  apply forceOk hx _ _ _ ((continuousAt_const.sub (cr ho)).inv₀ h)
  intro z
  change (1 - r a i k (embed z))⁻¹ = _
  rw [e,re,re,inv_div]

theorem broad {w : Ambient (Option I)} (hw : w ∈ base (Option I))
    (hne : b ≠ a) (ht : ok (some a) none (some b) w)
    (g : guard a b (old w) (r (some a) none (some b) w))
    (l : I) (hl : l ≠ a) :
    ok (some a) none (some l) w ∧ ok (some l) none (some a) w ∧
      ok (some l) (some a) none w := by
  have p : ok (some a) (some b) (some l) w := (g _ hl).1
  have ne : some b ≠ some a := mt Option.some.inj hne
  have good := productOk hw ne ht p
  refine ⟨good,oneMinus hw (mt Option.some.inj hl) good ?_⟩
  have et : r (some a) none (some b) w * r (some a) (some b) (some l) w =
      r (some a) none (some l) w := by
    apply extend hw ((cr ht).mul (cr p)) (cr good)
    intro z
    rw [Pi.mul_apply,re,re,re,← mul_div_assoc,div_mul_cancel₀ _ (nz z ne)]
  rw [← et]
  exact (g _ hl).2


/-- Every old adapted scale survives when the new leaf is placed on the
same side of every old cut as its anchor. Its reading is literally unchanged. -/
theorem Gauge.grow {w : Ambient (Option I)} {h : I} (hw : w ∈ base (Option I))
    (hne : b ≠ a) (ht : ok (some a) none (some b) w)
    (g : guard a b (old w) (r (some a) none (some b) w))
    (u : Gauge S (old w) h i k) :
    Gauge (fun j => S (j.getD a)) w (some h) (some i) (some k) := by
  have growInside (l : I) (hl : l ≠ h) (d : ok h a l (old w)) :
      ok (some h) none (some l) w := by
    by_cases e : h = a
    · subst h; exact (broad hw hne ht g l hl).1
    exact productOk hw (mt Option.some.inj (Ne.symm e)) (broad hw hne ht g h e).2.1 d
  refine ⟨u.ha,u.hi,u.hk,mt Option.some.inj u.diff,?_,?_,?_⟩
  · rintro (_|j) m
    · exact growInside i u.diff (u.inn a m)
    exact u.inn j m
  · rintro (_|l) m
    · have e : h ≠ a := fun eq => m (eq ▸ u.ha : S a)
      have d : ok (some h) (some k) (some a) w := u.out a m
      exact productOk hw (mt Option.some.inj e.symm) d (broad hw hne ht g h e).2.2
    exact u.out l m
  · rintro (_|j) m
    · exact growInside k u.extNe (u.mix a m)
    exact u.mix j m

#print axioms Gauge.cocycle
#print axioms Gauge.grow


section Coordinates
variable {X : Type} [NormedAddCommGroup X] [NormedSpace ℂ X] {y : X} {f : X → Ambient I}
  {e : Edge I} {s : X → ℂ}

/-- Coordinate germ named by a triple for an active edge and 1 otherwise. -/
def Named (e : Edge I) (f : X → Ambient I) (y : X) (s : X → ℂ) :=
  (e.node (f y) ∧ ∃ a i k : I, Gauge (fun j => j ∈ e.S) (f y) a i k ∧
    s =ᶠ[𝓝 y] r a i k ∘ f) ∨ (¬e.node (f y) ∧ s =ᶠ[𝓝 y] 1)

theorem Named.compare [Finite I] (p : Plot f y) (c : Named e f y s)
    {d : e.Frame} (h : e.valid d (f y)) :
    ∃ D : X → ℂ, AnalyticAt ℂ D y ∧ D y ≠ 0 ∧ D * s =ᶠ[𝓝 y] e.t d ∘ f := by
  rcases c with ⟨he,a,i,k,hg,t⟩|⟨he,t⟩
  · cases d with
    | none => exact False.elim (h he)
    | some q =>
      have g := Gauge.ofGood (e := e) (q := q) p.nearby.self_of_nhds h he
      refine ⟨_,Gauge.analytic p hg g,hg.nonzero g p.nearby.self_of_nhds,?_⟩
      exact (EventuallyEq.mul (EventuallyEq.refl _ _) t).trans (Gauge.germ p hg g)
  · refine ⟨_,p.equation h,mt (Edge.zero p.nearby.self_of_nhds h).mp he,?_⟩
    filter_upwards [t] with z hz
    simp only [Pi.mul_apply,hz,Pi.one_apply,mul_one]

theorem simultaneous [Fintype I] (p : Plot f y) {v : Edge I → X → ℂ}
    (c : ∀ e, Named e f y (v e)) {d : Index I} (h : f y ∈ patch d) :
    ∃ A : Edge I → X → ℂ, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧
      Kummer.Sheet U v (Plot.system f d) A := by
  choose D u n eq using fun e => (c e).compare p (h e)
  obtain ⟨A,U,op,m,g,_⟩ :=
    Kummer.overlap (s := v) (t := Plot.system f d) u n eq
  exact ⟨A,U,op,m,g⟩

#print axioms Named.compare
#print axioms simultaneous


def reindex {J K : Type} (σ : J ≃ K) (U : Set X) (u : J → X → ℂ) (v : K → X → ℂ)
    (eq : ∀ j, u j = v (σ j)) : Kummer.graph U u ≃ₜ Kummer.graph U v where
  toFun z := ⟨(fun k => z.1.1 (σ.symm k),z.1.2),z.2.1, by
    intro k
    simpa only [eq,Equiv.apply_symm_apply] using z.2.2 (σ.symm k)⟩
  invFun z := ⟨(fun j => z.1.1 (σ j),z.1.2),z.2.1, by
    intro j
    rw [eq]; exact z.2.2 (σ j)⟩
  left_inv z := by
    refine Subtype.ext (Prod.ext (funext fun j => ?_) rfl)
    exact congrArg z.1.1 (σ.symm_apply_apply j)
  right_inv z := by
    refine Subtype.ext (Prod.ext (funext fun k => ?_) rfl)
    exact congrArg z.1.1 (σ.apply_symm_apply k)
  continuous_toFun := by
    apply Continuous.subtype_mk
    fun_prop
  continuous_invFun := by
    apply Continuous.subtype_mk
    fun_prop

/-- Ignore inactive divisors after preserving their independent free root labels. -/
theorem activeWithin [Fintype I] (p : Plot f y)
    {v : {e : Edge I // e.node (f y)} → X → ℂ}
    (c : ∀ e, ∃ a i k : I, Gauge (fun j => j ∈ e.1.S) (f y) a i k ∧
      v e =ᶠ[𝓝 y] r a i k ∘ f) {d : Index I} (h : f y ∈ patch d)
    {O : Set X} (mO : O ∈ 𝓝 y) :
    ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ U ⊆ O ∧ Nonempty
      (Kummer.graph U (Plot.system f d) ≃ₜ
        Kummer.graph U v × ({e : Edge I // ¬ e.node (f y)} → Kummer.Inactive.Mu)) := by
  classical
  let P := fun e : Edge I => e.node (f y)
  let w : Edge I → X → ℂ := fun e => if g : P e then v ⟨e,g⟩ else 1
  have n (e : Edge I) : Named e f y (w e) := by
    by_cases t : P e
    · rw [show w e = v ⟨e,t⟩ from dite_eq_left t]
      exact Or.inl ⟨t,c ⟨e,t⟩⟩
    rw [show w e = 1 from dite_eq_right t]
    exact Or.inr ⟨t,EventuallyEq.refl _ _⟩
  obtain ⟨A,R,oR,mR,tR⟩ := simultaneous p n h
  obtain ⟨U,u,o,m⟩ := mem_nhds_iff.mp (inter_mem (oR.mem_nhds mR) mO)
  have t : Kummer.Sheet U w (Plot.system f d) A :=
    ⟨fun z hz => tR.ana z (u hz).1,fun z hz => tR.nz z (u hz).1,fun z hz => tR.eqn z (u hz).1⟩
  let σ := Equiv.sumCompl P
  have eq : ∀ j, Sum.elim v (1 : {e // ¬ P e} → X → ℂ) j = w (σ j) := by
    rintro (i|k)
    · change v i = w i.1
      symm
      exact dite_eq_left (show P i.val from i.property)
    · change 1 = w k.1
      symm
      exact dite_eq_right k.property
  let : Fintype (Edge I) := Fintype.ofFinite _
  exact ⟨U,o,m,fun _ h => (u h).2,⟨t.homeo.symm.trans ((reindex σ U _ _ eq).symm.trans
    (Kummer.Inactive.split U v _))⟩⟩

theorem active [Fintype I] (p : Plot f y)
    {v : {e : Edge I // e.node (f y)} → X → ℂ}
    (c : ∀ e, ∃ a i k : I, Gauge (fun j => j ∈ e.1.S) (f y) a i k ∧
      v e =ᶠ[𝓝 y] r a i k ∘ f) {d : Index I} (h : f y ∈ patch d) :
    ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ Nonempty
      (Kummer.graph U (Plot.system f d) ≃ₜ
        Kummer.graph U v × ({e : Edge I // ¬ e.node (f y)} → Kummer.Inactive.Mu)) := by
  obtain ⟨U,o,m,_,t⟩ := activeWithin p c h univ_mem
  exact ⟨U,o,m,t⟩

#print axioms reindex
#print axioms active


section LinearRoots
variable {J : Type} (v : J → X →ₗ[ℂ] ℂ) (T : (J → ℂ) →ₗ[ℂ] X)

def lower (x : X) := x + T (fun j => v j x ^ 5 - v j x)
def raise (z : Kummer.Ambient J X) := z.2 + T (fun j => z.1 j - v j z.2)

variable (h : ∀ w j, v j (T w) = w j)
include h in
theorem lowerVal (x : X) (j : J) : v j (lower v T x) = v j x ^ 5 := by
  rw [lower,map_add,h]; abel

include h in
theorem raiseVal (z : Kummer.Ambient J X) (j : J) : v j (raise v T z) = z.1 j := by
  rw [raise,map_add,h]; abel

include h in
theorem reconstruct (x : X) : raise v T (fun j => v j x,lower v T x) = x := by
  simp only [raise,lowerVal v T h]
  unfold lower
  rw [add_assoc,← map_add,show (fun j => v j x ^ 5 - v j x) + (fun j => v j x - v j x ^ 5) = 0 by
    funext j; simp,map_zero,add_zero]

include h in
theorem project (z : Kummer.Ambient J X) (eq : ∀ j, z.1 j ^ 5 = v j z.2) :
    lower v T (raise v T z) = z.2 := by
  simp only [lower,raiseVal v T h,eq]
  unfold raise
  rw [add_assoc,← map_add,show (fun j => z.1 j - v j z.2) + (fun j => v j z.2 - z.1 j) = 0 by
    funext j; simp,map_zero,add_zero]

variable [FiniteDimensional ℂ X] [Fintype J]

theorem lowerHol (x : X) : AnalyticAt ℂ (lower v T) x := by
  have av (j : J) : AnalyticAt ℂ (v j) x := (LinearMap.toContinuousLinearMap (v j)).analyticAt x
  have ap := AnalyticAt.pi (fun j => ((av j).pow 5).sub (av j))
  exact analyticAt_id.add (((LinearMap.toContinuousLinearMap T).analyticAt _).comp ap)

theorem raiseHol (z : Kummer.Ambient J X) : AnalyticAt ℂ (raise v T) z := by
  have av (j : J) : AnalyticAt ℂ (v j) z.2 := (LinearMap.toContinuousLinearMap (v j)).analyticAt _
  have pr (j : J) : AnalyticAt ℂ (fun w : Kummer.Ambient J X => w.1 j) z :=
    ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : J => ℂ) j).analyticAt _).comp
      (f := Prod.fst) analyticAt_fst
  have ap := AnalyticAt.pi (fun j => (pr j).sub ((av j).comp (x := z) (f := Prod.snd) analyticAt_snd))
  exact analyticAt_snd.add (((LinearMap.toContinuousLinearMap T).analyticAt _).comp ap)

def unfoldGraph (h : ∀ w j, v j (T w) = w j) (U : Set X) :
    Kummer.graph U (fun j => ⇑(v j)) ≃ₜ (lower v T ⁻¹' U : Set X) where
  toFun z := ⟨raise v T z.val,by
    change lower v T (raise v T z.val) ∈ U
    rw [project v T h _ z.property.2]; exact z.property.1⟩
  invFun x := ⟨(fun j => v j x.val,lower v T x.val),x.property,fun j => (lowerVal v T h _ j).symm⟩
  left_inv z := Subtype.ext (Prod.ext (funext (raiseVal v T h _)) (project v T h _ z.property.2))
  right_inv x := Subtype.ext (reconstruct v T h _)
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact (continuous_iff_continuousAt.mpr fun z => (raiseHol v T z).continuousAt).comp
      continuous_subtype_val
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply Continuous.prodMk
    · exact continuous_pi fun j => (v j).continuous_of_finiteDimensional.comp continuous_subtype_val
    exact (continuous_iff_continuousAt.mpr fun x => (lowerHol v T x).continuousAt).comp
      continuous_subtype_val

end LinearRoots


/-- A split analytic chart for the actual simultaneous root equations,
with the finite inactive factors explicit. -/
theorem resolvedWithin [Fintype I] [FiniteDimensional ℂ X] (p : Plot f y)
    {v : {e : Edge I // e.node (f y)} → X →ₗ[ℂ] ℂ}
    (c : ∀ e, ∃ a i k : I, Gauge (fun j => j ∈ e.1.S) (f y) a i k ∧
      ⇑(v e) =ᶠ[𝓝 y] r a i k ∘ f)
    (sur : ∀ w : {e : Edge I // e.node (f y)} → ℂ, ∃ x, ∀ e, v e x = w e)
    {d : Index I} (h : f y ∈ patch d)
    {O : Set X} (mO : O ∈ 𝓝 y) :
    ∃ U V : Set X, IsOpen U ∧ y ∈ U ∧ U ⊆ O ∧ IsOpen V ∧ y ∈ V ∧ Nonempty
      (Kummer.graph U (Plot.system f d) ≃ₜ
        V × ({e : Edge I // ¬ e.node (f y)} → Kummer.Inactive.Mu)) := by
  classical
  let J := {e : Edge I // e.node (f y)}
  let _ : Fintype J := Fintype.ofFinite _
  have full : Function.Surjective (LinearMap.pi v) := by
    intro w
    obtain ⟨x,hx⟩ := sur w
    exact ⟨x,funext hx⟩
  obtain ⟨T,t⟩ := LinearMap.exists_rightInverse_of_surjective _
    (LinearMap.range_eq_top.mpr full)
  have eq (w : J → ℂ) (j : J) : v j (T w) = w j :=
    congrFun (LinearMap.congr_fun t w) j
  obtain ⟨U,o,m,sub,⟨g⟩⟩ := activeWithin (v := fun e => ⇑(v e)) p c h mO
  have cl : Continuous (lower v T) :=
    continuous_iff_continuousAt.mpr fun x => (lowerHol v T x).continuousAt
  have van (e : J) : v e y = 0 := by
    have nc : Named e.val f y (v e) := Or.inl ⟨e.property,c e⟩
    obtain ⟨D,_,nD,eqD⟩ := nc.compare p (h e.val)
    apply (mul_eq_zero.mp ?_).resolve_left nD
    exact eqD.self_of_nhds.trans ((Edge.zero p.nearby.self_of_nhds (h e.val)).mpr e.property)
  have center : y ∈ lower v T ⁻¹' U := by
    have e : (fun j => v j y ^ 5 - v j y) = 0 := by funext j; simp [van]
    change y + T (fun j => v j y ^ 5 - v j y) ∈ U
    rwa [e,map_zero,add_zero]
  exact ⟨U,_,o,m,sub,o.preimage cl,center,⟨g.trans ((unfoldGraph v T eq U).prodCongr
    (Homeomorph.refl _))⟩⟩

theorem resolved [Fintype I] [FiniteDimensional ℂ X] (p : Plot f y)
    {v : {e : Edge I // e.node (f y)} → X →ₗ[ℂ] ℂ}
    (c : ∀ e, ∃ a i k : I, Gauge (fun j => j ∈ e.1.S) (f y) a i k ∧
      ⇑(v e) =ᶠ[𝓝 y] r a i k ∘ f)
    (sur : ∀ w : {e : Edge I // e.node (f y)} → ℂ, ∃ x, ∀ e, v e x = w e)
    {d : Index I} (h : f y ∈ patch d) :
    ∃ U V : Set X, IsOpen U ∧ y ∈ U ∧ IsOpen V ∧ Nonempty
      (Kummer.graph U (Plot.system f d) ≃ₜ
        V × ({e : Edge I // ¬ e.node (f y)} → Kummer.Inactive.Mu)) := by
  obtain ⟨U,V,o,m,_,o',_,t⟩ := resolvedWithin p c sur h univ_mem
  exact ⟨U,V,o,m,o',t⟩

#print axioms resolvedWithin
#print axioms lowerHol
#print axioms raiseHol
#print axioms unfoldGraph
#print axioms resolved

end Coordinates
end Stable.Blowup


namespace Stable.Blowup
variable {J X : Type} [NormedAddCommGroup X] [NormedSpace ℂ X]
    (v : J → X →ₗ[ℂ] ℂ) (T : (J → ℂ) →ₗ[ℂ] X)
    (h : ∀ w j, v j (T w) = w j)

def deck (a : J → ℂ) (x : X) := raise v T (fun j => a j * v j x,lower v T x)

include h in
theorem deckNormal (a : J → ℂ) (x : X) (j : J) :
    v j (deck v T a x) = a j * v j x := raiseVal v T h _ _

include h in
theorem deckCoarse {a : J → ℂ} (m : ∀ j, a j ^ 5 = 1) (x : X) :
    lower v T (deck v T a x) = lower v T x := by
  apply project v T h (fun j => a j * v j x,lower v T x)
  intro j
  simp only [mul_pow,m,one_mul,lowerVal v T h]

include h in
theorem deckMul (a : J → ℂ) {b : J → ℂ} (m : ∀ j, b j ^ 5 = 1) (x : X) :
    deck v T a (deck v T b x) = deck v T (a*b) x := by
  unfold deck at *
  have ne := deckNormal v T h b x
  have pr := deckCoarse v T h m x
  unfold deck at ne pr
  simp only [ne,pr,Pi.mul_apply,mul_assoc]

include h in
theorem deckFixed (a : J → ℂ) (x : X) :
    deck v T a x = x ↔ ∀ j, a j = 1 ∨ v j x = 0 := by
  constructor
  · intro e j
    have g := deckNormal v T h a x j
    rw [e] at g
    exact (mul_eq_zero.mp (show (a j - 1) * v j x = 0 by rw [sub_mul,one_mul,← g,sub_self])).imp_left
      sub_eq_zero.mp
  intro e
  have g : (fun j => a j * v j x) = fun j => v j x := by
    funext j
    rcases e j with l|l <;> simp [l]
  rw [deck,g,reconstruct v T h]

theorem deckHol [Fintype J] [FiniteDimensional ℂ X] (a : J → ℂ) (x : X) :
    AnalyticAt ℂ (deck v T a) x := by
  have av (j : J) : AnalyticAt ℂ (v j) x := (LinearMap.toContinuousLinearMap (v j)).analyticAt x
  have ar := AnalyticAt.pi (fun j => (analyticAt_const (v := a j)).mul (av j))
  exact (raiseHol v T _).comp (ar.prod (lowerHol v T x))

#print axioms deckNormal
#print axioms deckCoarse
#print axioms deckMul
#print axioms deckFixed
#print axioms deckHol
end Stable.Blowup


namespace Stable.Blowup
/-- Fibres of the split chart downstairs are exactly deck orbits. -/
theorem deckOrbit {J X : Type} [NormedAddCommGroup X] [NormedSpace ℂ X]
    (v : J → X →ₗ[ℂ] ℂ) (T : (J → ℂ) →ₗ[ℂ] X)
    (h : ∀ w j, v j (T w) = w j) (x y : X) :
    lower v T x = lower v T y ↔ ∃ a : J → ℂ, (∀ j, a j ^ 5 = 1) ∧ deck v T a x = y := by
  constructor
  · intro e
    have m (j : J) : ∃ a : ℂ, a ^ 5 = 1 ∧ a * v j x = v j y := by
      have p : v j x ^ 5 = v j y ^ 5 := by rw [← lowerVal v T h,e,lowerVal v T h]
      by_cases z : v j x = 0
      · have w : v j y = 0 := by
          by_contra n
          apply pow_ne_zero 5 n
          rw [← p,z]; norm_num
        exact ⟨1,one_pow _,by rw [w,z,mul_zero]⟩
      exact ⟨v j y / v j x,by rw [div_pow,← p,div_self (pow_ne_zero 5 z)],div_mul_cancel₀ _ z⟩
    choose a u b using m
    exact ⟨a,u,by rw [deck,funext b,e,reconstruct v T h]⟩
  rintro ⟨a,u,rfl⟩
  exact (deckCoarse v T h u x).symm
#print axioms deckOrbit
end Stable.Blowup
