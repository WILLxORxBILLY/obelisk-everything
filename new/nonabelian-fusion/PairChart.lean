import Plumbing
/- An actual chart of dimension n−3, allowing simultaneous disjoint
pair collisions among all affine markings, including the two anchors. -/
set_option autoImplicit false
noncomputable section
namespace Stable.PairChart
open Set Filter Topology
abbrev L (J : Type) := Option (Option J)
abbrev V (J : Type) := J → ℂ
variable {J : Type}
def pos (y : V J) : L J → ℂ
  | none => 0
  | some none => 1
  | some (some j) => y j

def q (w : Ambient (L J)) : V J := fun j => r none (some (some j)) (some none) w
def W (J : Type) := {w : Ambient (L J) | ∀ j : J, ok none (some (some j)) (some none) w}

theorem readConf (z : Conf (L J)) (a : L J) : pos (q (embed z)) a =
    (z.val a - z.val none) / delta z none (some none) := by
  cases a with
  | none => simp [pos]
  | some a =>
    cases a with
    | none => exact (div_self (nz z (show (some none : L J) ≠ none from by simp))).symm
    | some j => exact re _ _ _ _

theorem normalized (z : Conf (L J)) (a b : L J) :
    pos (q (embed z)) b - pos (q (embed z)) a =
      delta z a b / delta z none (some none) := by
  rw [readConf,readConf,← sub_div,sub_sub_sub_cancel_right]; rfl

variable [Fintype J] [DecidableEq J]
def A : Data (L J) (V J) := fun a i k y =>
  if k = a ∨ i = a then 0 else if i = k then 1 else pos y i - pos y a
def B : Data (L J) (V J) := fun a i k y =>
  if k = a ∨ i = a ∨ i = k then 1 else pos y k - pos y a
def U (J : Type) [DecidableEq J] :=
  {y : V J | ∀ a i k, A a i k y ≠ 0 ∨ B a i k y ≠ 0}
abbrev screen (J : Type) [DecidableEq J] := family (A (J := J)) B

omit [DecidableEq J] in
theorem posAna (a : L J) (y : V J) : AnalyticAt ℂ (fun t => pos t a) y := by
  rcases a with _|(_|j)
  · exact analyticAt_const
  · exact analyticAt_const
  · exact (ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : J => ℂ) j).analyticAt y

theorem regular (a i k : L J) (y : V J) :
    AnalyticAt ℂ (A a i k) y ∧ AnalyticAt ℂ (B a i k) y := by
  unfold A B
  by_cases h : k = a
  · simp only [h, true_or, ite_true]; exact ⟨analyticAt_const,analyticAt_const⟩
  by_cases g : i = a
  · simp only [g, true_or, or_true, ite_true]; exact ⟨analyticAt_const,analyticAt_const⟩
  by_cases l : i = k
  · subst i; simp only [h,false_or,ite_false,ite_true]; exact ⟨analyticAt_const,analyticAt_const⟩
  simp only [h,g,l,false_or,ite_false]
  exact ⟨(posAna _ y).sub (posAna _ y),(posAna _ y).sub (posAna _ y)⟩

omit [Fintype J] in
theorem renorm (t : V J) (z : Conf (L J)) (c : ℂ) (hc : c ≠ 0)
    (e : ∀ a b, pos t b - pos t a = delta z a b / c) (a i k : L J) :
    B a i k t ≠ 0 ∧ A a i k t / B a i k t = delta z a i / delta z a k := by
  by_cases h : k = a
  · simp [A,B,h,delta]
  by_cases g : i = a
  · simp [A,B,g,delta]
  by_cases l : i = k
  · subst i; simp [A,B,h,div_self (nz z h)]
  simp only [A,B,h,g,l,false_or,ite_false,e]
  exact ⟨div_ne_zero (nz z h) hc,div_div_div_cancel_right₀ hc _ _⟩

def pert (y : V J) (t : ℂ) (j : J) := y j + t * (1 + ((Fintype.equivFin J j).val : ℂ))
def slope : L J → ℂ
  | none => 0
  | some none => 0
  | some (some j) => 1 + ((Fintype.equivFin J j).val : ℂ)

omit [DecidableEq J] in
theorem distinct (y : V J) : ∀ᶠ t in 𝓝[≠] (0 : ℂ), Function.Injective (pos (pert y t)) := by
  have f (a : L J) (t : ℂ) : pos (pert y t) a = pos y a + t * slope a := by
    rcases a with _|(_|j) <;> simp [pos,slope,pert]
  change ∀ᶠ t in 𝓝[≠] (0 : ℂ), ∀ ⦃a b : L J⦄, pos (pert y t) a = pos (pert y t) b → a = b
  refine eventually_all.mpr fun a => eventually_all.mpr fun b => ?_
  by_cases h : pos y a = pos y b
  · filter_upwards [self_mem_nhdsWithin] with t ht he
    rw [f,f,h] at he
    have m := mul_left_cancel₀ (show t ≠ 0 from ht) (add_left_cancel he)
    have n (j : J) : (1:ℂ) + (Fintype.equivFin J j).val ≠ 0 := by
      exact_mod_cast (by omega : 1 + (Fintype.equivFin J j).val ≠ 0)
    rcases a with _|(_|j) <;> rcases b with _|(_|k) <;>
      simp [pos,slope,n,Ne.symm (n _)] at h m ⊢
    exact (Fintype.equivFin J).injective (Fin.ext m)
  have c : Continuous (fun t : ℂ => pos y a + t*slope a - (pos y b + t*slope b)) := by fun_prop
  have s := (c.continuousAt (x := 0)).eventually_ne (y := 0) (by simpa using sub_ne_zero.mpr h)
  filter_upwards [s.filter_mono nhdsWithin_le_nhds] with t ht he
  rw [f,f] at he
  exact False.elim (ht (sub_eq_zero.mpr he))

theorem recipe (J : Type) [Fintype J] [DecidableEq J] : Recipe A B (U J) where
  op := by
    refine isOpen_iff_mem_nhds.mpr fun y hy => ?_
    change ∀ᶠ t in 𝓝 y, ∀ a i k, A a i k t ≠ 0 ∨ B a i k t ≠ 0
    refine eventually_all.mpr fun a => eventually_all.mpr fun i => eventually_all.mpr fun k => ?_
    obtain ⟨f,g⟩ := regular a i k y
    rcases hy a i k with h|h
    · exact (f.continuousAt.eventually_ne h).mono fun _ n => Or.inl n
    · exact (g.continuousAt.eventually_ne h).mono fun _ n => Or.inr n
  regular y hy a i k := ⟨(regular a i k y).1,(regular a i k y).2,hy a i k⟩
  smooth y _ := by
    have p : Continuous (pert y) := by unfold pert; fun_prop
    have t : Tendsto (pert y) (𝓝[≠] (0:ℂ)) (𝓝 y) := by
      have h : pert y 0 = y := by funext j; simp [pert]
      have r := (p.continuousAt (x := 0)).tendsto
      rw [h] at r
      exact r.mono_left nhdsWithin_le_nhds
    apply t.frequently
    exact (distinct y).frequently.mono fun s hs => ⟨⟨pos (pert y s),hs⟩,
      renorm _ _ 1 one_ne_zero (fun _ _ => (div_one _).symm)⟩

theorem readout (J : Type) [Fintype J] [DecidableEq J] : Recipe.Readout A B (U J) q (W J) where
  toRecipe := recipe J
  openW := by
    refine isOpen_iff_mem_nhds.mpr fun x hx => ?_
    change ∀ᶠ y in 𝓝 x, ∀ j : J, ok none (some (some j)) (some none) y
    exact eventually_all.mpr fun j => stays (hx j)
  cq _ hw := continuousAt_pi.mpr fun j => cr (hw j)
  left t _ z eq := by
    rw [eq]
    funext j
    change read (ratio (t j - 0) ((1:ℂ)-0)) = t j
    simp [scale,unpack]
  right z _ _ := by
    funext a i k
    have hn := nz z (show (some none : L J) ≠ none from by simp)
    obtain ⟨n,f⟩ := renorm _ z _ hn (normalized z) a i k
    simp only [family,embed,scale _ _ n,f]

omit [Fintype J] in
theorem broad (t : V J) : screen J t ∈ W J := by
  intro j
  change 0 < ‖(1:ℂ)-0‖ / (‖t j - 0‖ + ‖(1:ℂ)-0‖)
  simp only [sub_zero,norm_one]
  positivity

omit [Fintype J] in
theorem iff_no_triple (t : V J) : t ∈ U J ↔
    ∀ a i k, k ≠ a → i ≠ a → i ≠ k → pos t i = pos t a → pos t k ≠ pos t a := by
  constructor
  · intro h a i k hk hi hik eq
    have := h a i k
    simpa [A,B,hk,hi,hik,eq,sub_eq_zero] using this
  · intro h a i k
    by_cases hk : k = a
    · simp [B,hk]
    by_cases hi : i = a
    · simp [B,hi]
    by_cases hik : i = k
    · simp [B,hik]
    by_cases eq : pos t i = pos t a
    · exact Or.inr (by simpa [B,hk,hi,hik] using sub_ne_zero.mpr (h a i k hk hi hik eq))
    exact Or.inl (by simpa [A,hk,hi,hik] using sub_ne_zero.mpr eq)

variable {t : V J} (e : Edge (L J))
omit [Fintype J] in
theorem value (t : V J) (i : e.Inner) (k : e.Outer) :
    screen J t e.a i k = ratio (pos t i - pos t e.a) (pos t k - pos t e.a) := by
  have ne : i.val ≠ k.val := fun h => k.property (h ▸ i.property.1)
  simp [screen,family,A,B,ne,e.out k,i.property.2]

omit [Fintype J] in
theorem different (ht : t ∈ U J) (i : e.Inner) (k : e.Outer)
    (eq : pos t i = pos t e.a) : pos t k ≠ pos t e.a :=
  (iff_no_triple _).mp ht e.a i k (e.out k) i.property.2
    (fun h => k.property (h ▸ i.property.1)) eq

omit [Fintype J] in
theorem collapsed (ht : t ∈ U J) : e.node (screen J t) ↔ ∀ i : e.Inner, pos t i = pos t e.a := by
  constructor
  · intro h i
    let k := Classical.choice (inferInstance : Nonempty e.Outer)
    have b := h i k
    rw [value] at b
    have n := finiteRatio _ _ (show 0 < _ from b.symm ▸ (by norm_num : (0:ℝ) < 1))
    rw [scale _ _ n] at b
    simp [pack,n] at b
    exact sub_eq_zero.mp b
  · intro h i k
    have n := sub_ne_zero.mpr (different e ht i k (h i))
    rw [value,scale _ _ n,h i]
    simp [pack]

omit [Fintype J] in
theorem smoothing (ht : t ∈ U J) (h : e.node (screen J t)) (p : e.Pair) :
    ∀ᶠ y in 𝓝 t, e.eqn p (screen J y) =
      (pos y p.1 - pos y e.a) / (pos y p.2 - pos y e.a) := by
  have n := sub_ne_zero.mpr (different e ht p.1 p.2 ((collapsed e ht).mp h p.1))
  have co : Continuous (fun y : V J => pos y p.2 - pos y e.a) := by
    have c (a : L J) : Continuous (fun y : V J => pos y a) := by
      rcases a with _|(_|j)
      · exact continuous_const
      · exact continuous_const
      · exact continuous_apply j
    exact (c _).sub (c _)
  filter_upwards [co.continuousAt.eventually_ne n] with y hy
  unfold Edge.eqn r
  rw [value,scale _ _ hy,unpack]

theorem analyticLift (ht : t ∈ U J) {a b : Object (screen J t)} (g : Arrow a b) :
    ∃ L' : Edge (L J) → V J → ℂ, (∀ e, L' e t = g.m e) ∧
      ∃ V' : Set (V J), IsOpen V' ∧ t ∈ V' ∧
        Kummer.Sheet V' (Plot.system (screen J) a.i) (Plot.system (screen J) b.i) L' := by
  obtain ⟨m,h,V',op,mem,s,_⟩ := ((recipe J).plot ht).lift g
  exact ⟨m,fun e => (h e).2,V',op,mem,s⟩

#print axioms distinct
#print axioms recipe
#print axioms readout
#print axioms iff_no_triple
#print axioms collapsed
#print axioms smoothing
#print axioms analyticLift
end Stable.PairChart
