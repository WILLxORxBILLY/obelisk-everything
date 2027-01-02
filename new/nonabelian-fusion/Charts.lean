import Degree
import Support
import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul

/- The uniformizing model along a named stratum. E indexes the independently
rooted normal coordinates, F the ordinary coordinates. The holomorphic
descent proof averages convergent multi-index series over the finite
rotation group. The quotient does not require a continuous fifth-root
branch. It applies to regular charts centered at the indicated stratum. -/
set_option autoImplicit false
noncomputable section
open Function Filter Topology
namespace RootModel

abbrev Space (E F : Type) := (E → ℂ) × (F → ℂ)
abbrev Powers (E F : Type) := (E → ℕ) × (F → ℕ)
abbrev Rot (E : Type) := E → Fin 5

variable {E F : Type} {ω : ℂ}

def act (ω : ℂ) (m : Rot E) (s : Space E F) : Space E F :=
  (fun e => ω ^ (m e).val * s.1 e, s.2)

def coarse (s : Space E F) : Space E F :=
  (fun e => (s.1 e)^5, s.2)

theorem act_zero (ω : ℂ) (s : Space E F) : act ω 0 s = s := by simp [act]

theorem act_add (h : IsPrimitiveRoot ω 5) (m n : Rot E) (s : Space E F) :
    act ω (m+n) s = act ω m (act ω n s) := by
  refine Prod.ext (funext fun e => ?_) rfl
  simp only [act,Pi.add_apply,Fin.val_add]
  have r := pow_mod_orderOf ω ((m e).val + (n e).val)
  rw [← h.eq_orderOf, pow_add] at r
  rw [r,mul_assoc]

theorem coarse_act (h : IsPrimitiveRoot ω 5) (m : Rot E) (s : Space E F) :
    coarse (act ω m s) = coarse s := by
  refine Prod.ext (funext fun e => ?_) rfl
  simp only [coarse,act,mul_pow,← pow_mul,mul_comm (m e).val, pow_mul ω 5,
    h.pow_eq_one,one_pow,one_mul]

theorem root (z : ℂ) : ∃ u : ℂ, u^5 = z := by
  by_cases eq : z = 0
  · exact ⟨0,by simp [eq]⟩
  refine ⟨Complex.exp (Complex.log z / 5), ?_⟩
  rw [← Complex.exp_nat_mul]
  norm_num
  rw [mul_div_cancel₀ _ (by norm_num : (5:ℂ) ≠ 0), Complex.exp_log eq]

theorem onto : Surjective (coarse (E := E) (F := F)) := by
  intro x
  choose s hs using fun i => root (x.1 i)
  exact ⟨(s,x.2), Prod.ext (funext hs) rfl⟩

theorem orbit (h : IsPrimitiveRoot ω 5) (s t : Space E F) :
    coarse s = coarse t ↔ ∃ m, act ω m s = t := by
  constructor
  · intro eq
    have localEq (i : E) : ∃ j : Fin 5, ω ^ j.val * s.1 i = t.1 i := by
      have ht : (s.1 i)^5 = (t.1 i)^5 := congrFun (congrArg Prod.fst eq) i
      by_cases hs : s.1 i = 0
      · have hz : t.1 i = 0 := by simpa [hs] using ht.symm
        exact ⟨0,by simp [hs,hz]⟩
      have ratio : (t.1 i / s.1 i)^5 = 1 := by rw [div_pow,← ht,div_self (pow_ne_zero _ hs)]
      obtain ⟨k,b,r⟩ := h.eq_pow_of_pow_eq_one ratio
      exact ⟨⟨k,b⟩, by simp only [r,div_mul_cancel₀ _ hs]⟩
    choose m hm using localEq
    exact ⟨m,Prod.ext (funext hm) (by have hs := congrArg Prod.snd eq; exact hs)⟩
  · rintro ⟨m,rfl⟩
    exact (coarse_act h m s).symm

theorem fixed (h : IsPrimitiveRoot ω 5) (m : Rot E) (s : Space E F) :
    act ω m s = s ↔ ∀ e, m e ≠ 0 → s.1 e = 0 := by
  constructor
  · intro eq e he
    by_contra ne
    have one : ω ^ (m e).val = 1 := (mul_eq_right₀ ne).mp (congrFun (congrArg Prod.fst eq) e)
    exact he (Fin.ext (h.pow_inj (m e).isLt (Fin.isLt (0 : Fin 5)) one))
  · intro z
    refine Prod.ext (funext fun i => ?_) rfl
    by_cases e : m i = 0
    · simp [act,e]
    · simp [act,z _ e]

/-- Smooth any specified subset of nodes inside *any* open chart
neighborhood, keeping all already nonzero entries fixed. -/
theorem smooth (x : Space E F) (S : E → Prop) (sub : ∀ e, S e → x.1 e = 0)
    {U : Set (Space E F)} (nb : U ∈ 𝓝 x) :
    ∃ y ∈ U, y.2 = x.2 ∧ (∀ i, x.1 i ≠ 0 → y.1 i = x.1 i) ∧
      ∀ i, y.1 i = 0 ↔ S i := by
  classical
  let p : ℂ → E → ℂ := fun t i => if x.1 i = 0 ∧ ¬ S i then t else x.1 i
  have lim : Tendsto p (𝓝[≠] 0) (𝓝 x.1) := by
    apply tendsto_pi_nhds.mpr
    intro i
    by_cases h : x.1 i = 0 ∧ ¬ S i
    · simp only [p,ite_eq_left h]
      rw [h.1]
      exact tendsto_nhdsWithin_of_tendsto_nhds tendsto_id
    · simp only [p,ite_eq_right h]
      exact tendsto_const_nhds
  have pair : Tendsto (fun t => (p t,x.2)) (𝓝[≠] 0) (𝓝 x) :=
    lim.prodMk_nhds tendsto_const_nhds
  obtain ⟨t,ht,ne⟩ := ((pair.eventually (eventually_mem_set.mpr nb)).and
    eventually_mem_nhdsWithin).exists
  refine ⟨_,ht,rfl,fun i h => by simp [p,h],?_⟩
  intro i
  change p t i = 0 ↔ S i
  have nz : t ≠ 0 := ne
  by_cases h : S i
  · simp [p,h,sub i h]
  · by_cases eq : x.1 i = 0 <;> simp [p,eq,h,nz]

#print axioms act_zero
#print axioms act_add
#print axioms coarse_act
#print axioms root
#print axioms onto
#print axioms orbit
#print axioms fixed
#print axioms smooth

section Atlas
variable [DecidableEq E] (h : IsPrimitiveRoot ω 5)

/-- The centered chart of a point includes only smoothings of its nodes.
Here the full domain is the linear normal model, so this relation simply
forbids the appearance of an additional vanishing normal coordinate. -/
def patch (x y : Space E F) : Prop := ∀ e, y.1 e = 0 → x.1 e = 0

omit [DecidableEq E] in
theorem open_patch [Finite E] (x : Space E F) : IsOpen {y | patch x y} := by
  unfold patch
  rw [Set.ofPred_forall]
  apply isOpen_iInter_of_finite
  intro e
  by_cases he : x.1 e = 0
  · simp [he]
  · simp only [he,imp_false]
    exact isOpen_ne_fun ((continuous_apply e).comp continuous_fst) continuous_const

def atlas (h : IsPrimitiveRoot ω 5) (F : Type) : Support.Atlas (Rot E) (Space E F) E where
  fix x m := act ω m x = x
  node x e := x.1 e = 0
  chart := patch
  χ _ m := m
  detected _ _ _ _ _ eq := eq
  present x m e fx := (fixed h m x).mp fx e
  unitAt x e hxe := by
    refine ⟨Support.unitVector e,(fixed h _ _).mpr ?_,rfl⟩
    intro f hf
    by_cases eq : f = e
    · exact eq.symm ▸ hxe
    · simp [Support.unitVector,eq] at hf
  localFix x y m p := by
    rw [fixed h m y,fixed h m x]
    exact ⟨fun fy => ⟨fun e ne => p e (fy e ne),fy⟩,fun both => both.2⟩
  localChar _ _ _ _ _ := rfl
  move := act ω
  conj _ m := m
  equivFix g x m fx := by rw [← act_add h,add_comm,act_add h,fx]
  equivChar _ _ _ _ := rfl

include h
theorem atlas_smoothing (F : Type) : (atlas (E := E) h F).Smoothing := by
  intro x S sub
  obtain ⟨y,_,_,_,eq⟩ := smooth x S sub (Filter.univ_mem : Set.univ ∈ 𝓝 x)
  exact ⟨y, fun e z => sub e ((eq e).mp z),eq⟩

theorem atlas_strata (F : Type) : (atlas (E := E) h F).Strata := by
  intro x y same
  have keep : ∀ e, (atlas h F).node y e ↔ (atlas h F).node x e := fun e => (same e).symm
  exact ⟨0,y,act_zero ω y, .step (.start (fun _ => Iff.rfl)) keep
    (.inl (fun e z => (same e).mpr z))⟩

#print axioms open_patch
#print axioms atlas
#print axioms atlas_smoothing
#print axioms atlas_strata
end Atlas

/-- The two polydisks have the same index sets, with a fifth power
on every normal radius downstairs. -/
def disk (r : E → ℝ) (b : F → ℝ) (s : Space E F) : Prop :=
  (∀ e, ‖s.1 e‖ < r e) ∧ (∀ i, ‖s.2 i‖ < b i)

theorem disk_iff {r : E → ℝ} {b : F → ℝ} (hr : ∀ e, 0 < r e) (s : Space E F) :
    disk (fun i => (r i)^5) b (coarse s) ↔ disk r b s := by
  simp only [disk,coarse,norm_pow]
  exact and_congr (forall_congr' (fun i => pow_lt_pow_iff_left₀ (norm_nonneg _)
    (hr i).le (by decide))) Iff.rfl

def stretch (p : Powers E F) : Powers E F := (fun i => 5 * p.1 i, p.2)

theorem stretch_inj : Injective (stretch (E := E) (F := F)) := by
  intro p q eq
  refine Prod.ext (funext fun i => ?_) (by have b := congrArg Prod.snd eq; exact b)
  exact Nat.eq_of_mul_eq_mul_left (by decide : 0 < 5) (congrFun (congrArg Prod.fst eq) i)

section Series
variable [Fintype E] [Fintype F]

def mono (p : Powers E F) (s : Space E F) : ℂ :=
  (∏ i, (s.1 i)^(p.1 i)) * (∏ i, (s.2 i)^(p.2 i))

theorem mono_stretch (p : Powers E F) (s : Space E F) :
    mono (stretch p) s = mono p (coarse s) := by simp only [mono,coarse,stretch,pow_mul]

variable [DecidableEq E]

theorem single (h : IsPrimitiveRoot ω 5) (p : Powers E F) (i : E) (m : Rot E)
    (s : Space E F) :
    mono p (act ω (Support.unitVector i + m) s) =
      ω ^ p.1 i * mono p (act ω m s) := by
  rw [act_add h]
  generalize act ω m s = t
  simp only [mono,act,mul_pow,Finset.prod_mul_distrib]
  have eq : (∏ e, (ω ^ (Support.unitVector i e).val) ^ p.1 e) = ω ^ p.1 i := by
    rw [← Fintype.prod_ite_eq' i (fun e => ω ^ p.1 e)]
    apply Finset.prod_congr rfl
    intro e _
    by_cases eq : e = i <;> simp [Support.unitVector,eq]
  rw [eq,mul_assoc]

theorem cancel (h : IsPrimitiveRoot ω 5) (p : Powers E F) (s : Space E F)
    (off : p ∉ Set.range stretch) :
    (∑ m : Rot E, mono p (act ω m s)) = 0 := by
  have bad : ∃ i, ¬5 ∣ p.1 i := by
    classical
    by_contra! all
    choose q hq using all
    exact off ⟨(q,p.2),Prod.ext (funext fun i => (hq i).symm) rfl⟩
  obtain ⟨i,hi⟩ := bad
  by_contra nz
  apply hi
  apply (h.pow_eq_one_iff_dvd _).mp
  apply (mul_eq_right₀ nz).mp
  rw [Finset.mul_sum]
  have eq := Equiv.sum_comp (Equiv.addLeft (Support.unitVector i)) (fun m => mono p (act ω m s))
  simpa only [Equiv.coe_addLeft,single h] using eq

/-- A convergent local expansion evaluated on the full orbit. -/
def SeriesAt (c : Powers E F → ℂ) (s : Space E F) (v : ℂ) : Prop :=
  HasSum (fun p => c p * mono p s) v

theorem descend (h : IsPrimitiveRoot ω 5) (s : Space E F)
    (c : Powers E F → ℂ) (v : ℂ) (orbitSum : ∀ m, SeriesAt c (act ω m s) v) :
    SeriesAt (c ∘ stretch) (coarse s) v := by
  let A (p : Powers E F) := ∑ m : Rot E, c p * mono p (act ω m s)
  have sum : HasSum A ((Fintype.card (Rot E) : ℂ) * v) := by
    have eq := hasSum_sum (s := Finset.univ)
      (f := fun m p => c p * mono p (act ω m s)) (a := fun _ => v) (fun m _ => orbitSum m)
    simpa only [A,Finset.sum_const,Finset.card_univ,nsmul_eq_mul] using eq
  have kill (p) (off : p ∉ Set.range stretch) : A p = 0 := by
    unfold A
    rw [← Finset.mul_sum,cancel h _ s off,mul_zero]
  have ne : (Fintype.card (Rot E) : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_pos.ne'
  apply (hasSum_mul_left_iff ne).mp
  apply ((stretch_inj.hasSum_iff kill).mpr sum).congr_fun
  intro p
  simp only [comp_apply,A,mono_stretch,coarse_act h,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]

def value (c : Powers E F → ℂ) (x : Space E F) : ℂ := ∑' p, c p * mono p x

theorem onDisk (h : IsPrimitiveRoot ω 5) {r : E → ℝ} (hr : ∀ i, 0 < r i) (b : F → ℝ)
    (c : Powers E F → ℂ) (f : Space E F → ℂ)
    (series : ∀ s, disk r b s → SeriesAt c s (f s))
    (invar : ∀ s, disk r b s → ∀ m, f (act ω m s) = f s) :
    (∀ x, disk (fun i => (r i)^5) b x →
      SeriesAt (c ∘ stretch) x (value (c ∘ stretch) x)) ∧
    ∀ s, disk r b s → value (c ∘ stretch) (coarse s) = f s := by
  have down (s) (hs : disk r b s) : SeriesAt (c ∘ stretch) (coarse s) (f s) := by
    apply descend h
    intro m
    rw [← invar s hs m]
    apply series
    rw [← disk_iff hr,coarse_act h,disk_iff hr]
    exact hs
  have pull (s) (hs : disk r b s) : value (c ∘ stretch) (coarse s) = f s :=
    HasSum.tsum_eq (down s hs)
  refine ⟨?_,pull⟩
  intro x hx
  obtain ⟨s,rfl⟩ := onto x
  have hs := (disk_iff hr s).mp hx
  rw [pull s hs]
  exact down s hs

#print axioms disk_iff
#print axioms stretch_inj
#print axioms mono_stretch
#print axioms single
#print axioms cancel
#print axioms descend
#print axioms onDisk
end Series

section Frame
variable {G : Type} [AddGroup G] [Fintype G]

/-- Extra marking or fixed-node inertia may act trivially on coordinates.
The surjection π forgets these rotations. The scalar cocycle A may depend
on the chart point, as happens in a non-invariant local frame. -/
structure Line (G E F : Type) [AddGroup G] (ω : ℂ) (r : E → ℝ) (b : F → ℝ) where
  exponent : ∀ g : G, (5:ℕ) • g = 0
  π : G →+ Rot E
  lifts : Surjective π
  A : G → Space E F → ℂ
  continuous : ∀ g, ContinuousAt (A g) 0
  id : A 0 0 = 1
  law : ∀ g k s, disk r b s → A (g+k) s = A g (act ω (π k) s) * A k s

namespace Line
variable {r : E → ℝ} {b : F → ℝ} (L : Line G E F ω r b)

def unit (s : Space E F) : ℂ := ∑ g, (L.A g s)^5

omit [Fintype G] in
theorem atOrigin (origin : disk r b 0) (g : G) : (L.A g 0)^5 = 1 := by
  have eq (n : ℕ) : L.A (n • g) 0 = (L.A g 0)^n := by
    induction n with
    | zero => simp [L.id]
    | succ n ih =>
      rw [succ_nsmul,L.law _ _ _ origin]
      have z : act ω (L.π g) (0 : Space E F) = 0 := by simp [act,funext_iff]
      rw [z,ih,pow_succ]
  rw [← eq,L.exponent,L.id]

theorem nonvanishing (origin : disk r b 0) : ∀ᶠ s in 𝓝 0, L.unit s ≠ 0 := by
  have h : ContinuousAt L.unit 0 := by
    unfold unit ContinuousAt
    exact tendsto_finsetSum _ (fun i _ => (L.continuous i).pow 5)
  apply h.eventually_ne
  simp only [unit,atOrigin L origin,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one]
  exact Nat.cast_ne_zero.mpr Fintype.card_pos.ne'

theorem unit_law (s : Space E F) (hs : disk r b s) (k : G) :
    L.unit (act ω (L.π k) s) * (L.A k s)^5 = L.unit s := by
  unfold unit
  rw [Finset.sum_mul]
  have eq := Equiv.sum_comp (Equiv.addRight k) (fun g => L.A g s ^ 5)
  simpa only [Equiv.coe_addRight,L.law _ _ s hs,mul_pow] using eq

theorem scalar (s : Space E F) (hs : disk r b s)
    (f : Space E F → ℂ) (equiv : ∀ g, f (act ω (L.π g) s) = L.A g s * f s)
    (m : Rot E) : L.unit (act ω m s) * f (act ω m s)^5 = L.unit s * f s^5 := by
  obtain ⟨k,rfl⟩ := L.lifts m
  rw [equiv,mul_pow,← mul_assoc,L.unit_law _ hs]

/-- Coarse section in the averaged frame with its actual convergent
series. The input series is that of the holomorphic product upstairs. -/
theorem powerSection [Fintype E] [Fintype F] [DecidableEq E] (h : IsPrimitiveRoot ω 5)
    (origin : disk r b 0) (f : Space E F → ℂ) (c : Powers E F → ℂ)
    (equiv : ∀ s, disk r b s → ∀ g, f (act ω (L.π g) s) = L.A g s * f s)
    (series : ∀ s, disk r b s → SeriesAt c s (L.unit s * f s^5)) :
    (∀ x, disk (fun i => (r i)^5) b x → SeriesAt (c ∘ stretch) x (value (c ∘ stretch) x)) ∧
    (∀ s, disk r b s → value (c ∘ stretch) (coarse s) = L.unit s * f s^5) ∧
    (∀ᶠ s in 𝓝 0, disk r b s → (value (c ∘ stretch) (coarse s) = 0 ↔ f s = 0)) := by
  have hr : ∀ i, 0 < r i := fun i => by simpa using origin.1 i
  obtain ⟨conv,pull⟩ := onDisk h hr b c (fun s => L.unit s * f s^5) series
    (fun s hs => L.scalar s hs f (equiv s hs))
  refine ⟨conv,pull,?_⟩
  filter_upwards [L.nonvanishing origin] with s nz
  intro hs
  rw [pull s hs,mul_eq_zero,pow_eq_zero_iff (by decide : 5 ≠ 0),or_iff_right nz]

#print axioms atOrigin
#print axioms nonvanishing
#print axioms unit_law
#print axioms scalar
#print axioms powerSection
end Line
end Frame

/-- A nonzero holomorphic germ is a power of the normal parameter times
a holomorphic unit. We keep this presentation to work directly with the
local zero order of the differential, including ramified points. -/
def Order (f : ℂ → ℂ) (k : ℕ) := ∃ g : ℂ → ℂ, AnalyticAt ℂ g 0 ∧ g 0 ≠ 0 ∧
  ∀ᶠ s in 𝓝 (0:ℂ), f s = s^k * g s

theorem order_unique {f : ℂ → ℂ} {k l : ℕ} (a : Order f k) (b : Order f l) : k = l := by
  apply AnalyticAt.unique_eventuallyEq_pow_smul_ne_zero (f := f) (z₀ := 0)
  · simpa [Order] using a
  · simpa [Order] using b

theorem exponent {f : ℂ → ℂ} {k : ℕ} (o : Order f k) (z : ℂ)
    (law : ∀ᶠ s in 𝓝 (0:ℂ), f (ω * s) = z * f s) : ω^k = z := by
  obtain ⟨g,an,nz,eq⟩ := o
  have lin : Tendsto (fun s => ω * s) (𝓝 0) (𝓝 0) := by
    simpa using (tendsto_id (x := (𝓝 (0:ℂ)))).const_mul ω
  have l : Tendsto g (𝓝 0) (𝓝 (g 0)) := an.continuousAt
  apply mul_right_cancel₀ nz
  apply tendsto_nhds_unique_of_eventuallyEq
    (((l.comp lin).const_mul (ω^k)).mono_left (nhdsWithin_le_nhds (s := {0}ᶜ)))
    ((l.const_mul z).mono_left nhdsWithin_le_nhds)
  apply eventually_nhdsWithin_iff.mpr
  filter_upwards [law,eq,lin.eventually eq] with s h a b ns
  have ne : s ≠ 0 := ns
  rw [b,a,mul_pow] at h
  apply mul_left_cancel₀ (pow_ne_zero k ne)
  simp only [comp_apply]
  linear_combination h

theorem dropOne {f : ℂ → ℂ} {k : ℕ} (o : Order f (k+1)) : Order (deriv f) k := by
  obtain ⟨g,an,nz,eq⟩ := o
  refine ⟨fun s => ((k+1:ℕ):ℂ)*g s + s*deriv g s,?_,?_,?_⟩
  · exact (analyticAt_const.mul an).add (analyticAt_id.mul an.deriv)
  · simpa only [zero_mul,add_zero] using mul_ne_zero
      (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero k) : ((k+1:ℕ):ℂ) ≠ 0) nz
  · have e : f =ᶠ[𝓝 0] (fun s => s^(k+1) * g s) := eq
    filter_upwards [e.deriv,an.eventually_analyticAt] with z h ag
    have d := ((hasDerivAt_pow (k+1) z).mul ag.differentiableAt.hasDerivAt).deriv
    rw [h,show (fun s => s^(k+1) * g s) = (fun s => s^(k+1)) * g from rfl,d]
    simp only [Nat.add_sub_cancel,pow_succ]
    ring

theorem period {f : ℂ → ℂ} (an : AnalyticAt ℂ f 0) (zero : f 0 = 0)
    (live : ¬∀ᶠ s in 𝓝 (0:ℂ), f s = 0) (z : ℂ)
    (law : ∀ᶠ s in 𝓝 (0:ℂ), f (ω * s) = z * f s) :
    ∃ k : ℕ, Order (deriv f) k ∧ ω^(k+1) = z := by
  obtain ⟨n,g,ag,nz,eq⟩ := an.exists_eventuallyEq_pow_smul_ne_zero_iff.mpr live
  have order : Order f n := ⟨g,ag,nz,by simpa using eq⟩
  cases n with
  | zero =>
    have h := eq.self_of_nhds
    simp [zero] at h
    exact False.elim (nz h.symm)
  | succ k => exact ⟨k,dropOne order,exponent order z law⟩

theorem triangle (prim : IsPrimitiveRoot ω 5) (f : Fin 3 → ℂ → ℂ) (eps : Fin 3 → ℕ)
    (an : ∀ i, AnalyticAt ℂ (f i) 0) (zero : ∀ i, f i 0 = 0)
    (live : ∀ i, ¬∀ᶠ s in 𝓝 (0:ℂ), f i s = 0)
    (choice : ∀ i, eps i = 1 ∨ eps i = 4)
    (laws : ∀ i, ∀ᶠ s in 𝓝 (0:ℂ), f i (ω * s) = ω^(eps i) * f i s)
    (ordinary : ℕ) (l : ℝ) (positive : 0 < l)
    (degree : ∀ k : Fin 3 → ℕ, (∀ i, Order (deriv (f i)) (k i)) →
      (k 0 : ℝ) + k 1 + k 2 + 5 * ordinary = 2 - 10*l) :
    (∀ i, deriv (f i) 0 ≠ 0 ∧ eps i = 1) ∧ ordinary = 0 ∧ l = 1/5 := by
  choose k order law using fun i => period (an i) (zero i) (live i) _ (laws i)
  obtain ⟨h,o,d⟩ := FifthRoot.triangle prim (fun i => k i + 1) eps choice
    (fun i => Nat.succ_pos _) law ordinary l positive (by
      simp only [Nat.cast_add,Nat.cast_one]
      linarith [degree k order])
  refine ⟨fun i => ⟨?_,(h i).2⟩,o,d⟩
  obtain ⟨g,_,nz,eq⟩ := order i
  have e : k i = 0 := Nat.succ.inj (h i).1
  rw [eq.self_of_nhds,e,pow_zero,one_mul]
  exact nz

#print axioms order_unique
#print axioms exponent
#print axioms dropOne
#print axioms period
#print axioms triangle
end RootModel
