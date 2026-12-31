import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
set_option autoImplicit false

/-! Report 25. A legal menu can be a part of the observation. The dynamics
and exposure of that menu are supplied. We characterize exact quotients. -/
namespace ObservableAction

variable {X O Q A : Type*}

/-- Equality of the observed readings must imply equality of the answer. -/
def Determines (g : X → O) (q : X → Q) : Prop :=
  ∀ x y, g x = g y → q x = q y

def attained (g : X → O) (x : X) : Set.range g := ⟨g x,x,rfl⟩

theorem factor_iff (g : X → O) (q : X → Q) :
    Determines g q ↔ ∃ f : Set.range g → Q, ∀ x, f (attained g x) = q x := by
  constructor
  · intro h
    exact ⟨fun t => q (Classical.choose t.property),
      fun x => h _ _ (Classical.choose_spec (attained g x).property)⟩
  · rintro ⟨f,hf⟩ x y hxy
    exact (hf x).symm.trans ((congrArg f (Subtype.ext hxy)).trans (hf y))

/-- Possible answers over one observed reading. The output type need not be finite. -/
def Answers (g : X → O) (q : X → Q) (o : O) :=
  {z : Q // ∃ x, g x = o ∧ q x = z}

def answer (g : X → O) (q : X → Q) (o : O) (x : X) (h : g x = o) :
    Answers g q o := ⟨q x,x,h,rfl⟩

noncomputable instance finiteAnswers [Finite X] (g : X → O) (q : X → Q) (o : O) :
    Fintype (Answers g q o) := by
  let f : {x // g x = o} → Answers g q o := fun x => answer g q o x x.property
  have hf : Function.Surjective f := by
    rintro ⟨z,x,hx,rfl⟩
    exact ⟨⟨x,hx⟩,rfl⟩
  let _ := Finite.of_surjective f hf
  exact Fintype.ofFinite _

theorem exact_receipt [Finite X] (g : X → O) (q : X → Q) (k : ℕ)
    (h : ∀ o, Fintype.card (Answers g q o) ≤ k) :
    ∃ c : X → Fin k, Determines (fun x => (g x,c x)) q ∧
      Determines (fun x => (g x,q x)) c := by
  let f : ∀ o, Answers g q o ↪ Fin k := fun o =>
    Classical.choice (Function.Embedding.nonempty_of_card_le
      (by rw [Fintype.card_fin]; exact h o))
  refine ⟨fun x => f (g x) (answer g q (g x) x rfl), ?_, ?_⟩
  · intro x y eq
    obtain ⟨hg,he⟩ := Prod.mk.inj eq
    have move (a b : O) (ha : g x = a) (hb : g y = b) (e : a = b)
        (cc : f a (answer g q a x ha) = f b (answer g q b y hb)) : q x = q y := by
      cases e
      exact congrArg Subtype.val ((f a).injective cc)
    exact move (g x) (g y) rfl rfl hg he

  · intro x y eq
    obtain ⟨hg,hq⟩ := Prod.mk.inj eq
    have move (a b : O) (ha : g x = a) (hb : g y = b) (e : a = b) :
        f a (answer g q a x ha) = f b (answer g q b y hb) := by
      cases e
      exact congrArg (f a) (Subtype.ext hq)
    exact move (g x) (g y) rfl rfl hg

/-- One fixed side alphabet can be reused across different readings. -/
theorem receipt_iff [Finite X] (g : X → O) (q : X → Q) (k : ℕ) :
    (∃ c : X → Fin k, Determines (fun x => (g x,c x)) q) ↔
      ∀ o, Fintype.card (Answers g q o) ≤ k := by
  constructor
  · rintro ⟨c,hc⟩ o
    have ex (z : Answers g q o) : ∃ x, g x = o ∧ q x = z.val := z.property
    choose w hw using ex
    have hinj : Function.Injective (fun z => c (w z)) := by
      intro u v e
      have same := hc (w u) (w v) (Prod.ext ((hw u).1.trans (hw v).1.symm) e)
      exact Subtype.ext ((hw u).2.symm.trans (same.trans (hw v).2))
    simpa only [Fintype.card_fin] using Fintype.card_le_of_injective _ hinj
  · intro h
    obtain ⟨c,hc,_⟩ := exact_receipt g q k h
    exact ⟨c,hc⟩

/-- Words act chronologically. Their values include the empty observation. -/
def future (g : X → O) (T : A → X → X) (x : X) : List A → O
  | [] => g x
  | a::w => future g T (T a x) w

theorem all_words_iff (g : X → O) (T : A → X → X) :
    Determines g (future g T) ↔ ∀ a, Determines g (g ∘ T a) := by
  constructor
  · intro h a x y e
    exact congrFun (h x y e) [a]
  · intro h x y e
    funext w
    induction w generalizing x y with
    | nil => exact e
    | cons a w ih => exact ih _ _ (h a x y e)

theorem future_step (g : X → O) (T : A → X → X) (a : A) :
    Determines (future g T) (future g T ∘ T a) := by
  intro x y e
  funext w
  exact congrFun e (a::w)

theorem smallest (g : X → O) (T : A → X → X) (c : X → Q)
    (now : Determines c g) (next : ∀ a, Determines c (c ∘ T a)) :
    Determines c (future g T) := by
  intro x y e
  funext w
  induction w generalizing x y with
  | nil => exact now _ _ e
  | cons a w ih => exact ih _ _ (next a _ _ e)

/-- A finite quotient of any surjective update, if well defined, is reversible. -/
theorem permutation [Finite X] (c : X → Q) (t : X → X) (onto : Function.Surjective t)
    (next : Determines c (c ∘ t)) :
    ∃ u : Equiv.Perm (Set.range c), ∀ x, u (attained c x) = attained c (t x) := by
  have eq : Determines c (attained c ∘ t) := by
    intro x y hxy
    exact Subtype.ext (next x y hxy)
  obtain ⟨f,hf⟩ := (factor_iff _ _).mp eq
  have surj : Function.Surjective f := by
    rintro ⟨_,x,rfl⟩
    obtain ⟨y,rfl⟩ := onto x
    exact ⟨attained c y,hf y⟩
  let _ : Finite (Set.range c) := Finite.of_surjective (attained c) (by
    rintro ⟨_,x,rfl⟩
    exact ⟨x,rfl⟩)
  exact ⟨Equiv.ofBijective f ⟨Finite.injective_iff_surjective.mpr surj,surj⟩,hf⟩

def Operates (c : X → Q) (T : A → X → X) : Prop :=
  ∀ a, ∃ u : Equiv.Perm (Set.range c), ∀ x, u (attained c x) = attained c (T a x)

/-- The static label bound for the *whole* future is attained by permutations
on reachable pairs. No claim of synthesis in a smaller instruction set. -/
theorem reversible_capacity [Finite X] (g : X → O) (T : A → X → X)
    (onto : ∀ a, Function.Surjective (T a)) (k : ℕ) :
    (∃ c : X → Fin k, Operates (fun x => (g x,c x)) T) ↔
      ∀ o, Fintype.card (Answers g (future g T) o) ≤ k := by
  constructor
  · rintro ⟨c,h⟩
    apply (receipt_iff _ _ _).mp
    refine ⟨c, smallest _ _ _ (fun _ _ e => (Prod.mk.inj e).1) ?_⟩
    intro a x y e
    obtain ⟨u,hu⟩ := h a
    exact congrArg Subtype.val
      ((hu x).symm.trans ((congrArg u (Subtype.ext e)).trans (hu y)))
  · intro h
    obtain ⟨c,hc,clean⟩ := exact_receipt g (future g T) k h
    refine ⟨c,fun a => permutation _ _ (onto a) ?_⟩
    intro x y e
    have hf := future_step g T a x y (hc _ _ e)
    have hg : g (T a x) = g (T a y) := congrFun hf []
    exact Prod.ext hg (clean _ _ (Prod.ext hg hf))

#print axioms factor_iff
#print axioms exact_receipt
#print axioms receipt_iff
#print axioms all_words_iff
#print axioms future_step
#print axioms smallest
#print axioms permutation
#print axioms reversible_capacity

open Finset
variable [Fintype X]

def loss (p s : X → ℝ) : ℝ :=
  ∑ x, ∑ y, p x * p y * (s x - s y)^2

theorem loss_zero (p s : X → ℝ) (hp : ∀ x, 0 < p x) :
    loss p s = 0 ↔ ∀ x y, s x = s y := by
  have term (x y : X) : 0 ≤ p x * p y * (s x - s y)^2 :=
    mul_nonneg (mul_pos (hp x) (hp y)).le (sq_nonneg _)
  constructor
  · intro h x y
    have row := (sum_eq_zero_iff_of_nonneg (s := univ)
      (fun i _ => sum_nonneg (s := univ) (fun j _ => term i j))).mp h x (mem_univ x)
    have het := (sum_eq_zero_iff_of_nonneg (fun j _ => term x j)).mp row y (mem_univ y)
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp
      ((mul_eq_zero.mp het).resolve_left (mul_pos (hp x) (hp y)).ne'))
  · intro h
    unfold loss
    refine sum_eq_zero fun x _ => sum_eq_zero fun y _ => ?_
    rw [h x y,sub_self]
    ring

theorem signed_loss (p s : X → ℝ) (m : ℝ)
    (hs : ∀ x, s x ^ 2 = 1) (avg : ∑ x, p x * s x = (∑ x, p x) * m) :
    loss p s = 2 * (∑ x, p x)^2 * (1-m^2) := by
  have term (x y : X) :
      p x * p y * (s x - s y)^2 =
      2 * p x * p y - 2 * (p x*s x) * (p y*s y) := by
    rw [sub_sq,hs,hs]
    ring
  unfold loss
  simp_rw [term, sum_sub_distrib, ← mul_sum]
  rw [← sum_mul, ← sum_mul, ← mul_sum, ← mul_sum, avg]
  ring

#print axioms loss_zero
#print axioms signed_loss

variable [DecidableEq O]
noncomputable def cellLoss (g : X → O) (p s : X → ℝ) (o : O) : ℝ :=
  loss (fun x : {x // g x = o} => p x.val) (fun x => s x.val)

theorem all_cells (g : X → O) (p s : X → ℝ) (hp : ∀ x, 0 < p x) :
    (∀ o, cellLoss g p s o = 0) ↔ Determines g s := by
  constructor
  · intro h x y eq
    exact (loss_zero _ _ (fun i : {i // g i = g x} => hp i.val)).mp
      (h (g x)) ⟨x,rfl⟩ ⟨y,eq.symm⟩
  · intro h o
    exact (loss_zero _ _ (fun i : {i // g i = o} => hp i.val)).mpr
      (fun i j => h _ _ (i.property.trans j.property.symm))

/-- The signs tested here must separate the *whole retained observation*.
They may include permissions for the next moves. -/
theorem dynamic_iff {I : Type*} (g : X → O) (T : A → X → X)
    (p : X → ℝ) (hp : ∀ x, 0 < p x) (probe : O → I → ℝ)
    (sep : Function.Injective probe) :
    Determines g (future g T) ↔
      ∀ a i o, cellLoss g p (fun x => probe (g (T a x)) i) o = 0 := by
  rw [all_words_iff]
  constructor
  · intro h a i
    apply (all_cells _ _ _ hp).mpr
    intro x y e
    exact congrFun (congrArg probe (h a x y e)) i
  · intro h a x y e
    apply sep
    funext i
    exact (all_cells g p (fun t => probe (g (T a t)) i) hp).mp (h a i) x y e

/-- A nonzero loss forces a collision for every receipt alphabet
of size strictly less than two. -/
theorem positive_cost (g : X → O) (p s : X → ℝ) (o : O) (hp : ∀ x, 0 < p x)
    (hm : cellLoss g p s o ≠ 0) (k : ℕ) (c : X → Fin k)
    (hc : Determines (fun x => (g x,c x)) s) : 2 ≤ k := by
  by_contra h
  apply hm
  apply (loss_zero _ _ (fun i : {i // g i = o} => hp i.val)).mpr
  intro x y
  have he : c x.val = c y.val := by
    apply Fin.ext
    omega
  exact hc x.val y.val (Prod.ext (x.property.trans y.property.symm) he)

/-- Exact local entropy-maximum proxy for a sign. -/
theorem full_loss (p s : X → ℝ) (m : ℝ)
    (hs : ∀ x, s x ^ 2 = 1) (avg : ∑ x, p x * s x = (∑ x, p x) * m)
    (hn : ∑ x, p x ≠ 0) :
    loss p s ≤ 2 * (∑ x, p x)^2 ∧
    (loss p s = 2 * (∑ x, p x)^2 ↔ m = 0) := by
  rw [signed_loss _ _ _ hs avg]
  have pos := mul_pos (by exact zero_lt_two : (0:ℝ) < 2) (sq_pos_of_ne_zero hn)
  refine ⟨mul_le_of_le_one_right pos.le (sub_le_self _ (sq_nonneg m)),?_⟩
  exact (mul_eq_left₀ pos.ne').trans (by simp)

#print axioms all_cells
#print axioms dynamic_iff
#print axioms positive_cost
#print axioms full_loss

section Joint
variable {I : Type*} [Fintype I]
def sign (b : Bool) : ℝ := if b then -1 else 1
def character (b : I → Bool) (u : Finset I) : ℝ := ∏ i ∈ u, sign (b i)

def Balanced (p : X → ℝ) (r : X → I → Bool) : Prop :=
  ∀ u : Finset I, u ≠ ∅ → ∑ x, p x * character (r x) u = 0

theorem indicator (b t : I → Bool) :
    (∑ u ∈ (univ : Finset I).powerset, character t u * character b u) =
      if b = t then (2:ℝ)^Fintype.card I else 0 := by
  unfold character
  simp_rw [← prod_mul_distrib]
  rw [← prod_one_add]
  split
  · next h =>
    subst b
    have two (i : I) : 1 + sign (t i) * sign (t i) = 2 := by
      cases (t i) <;> unfold sign <;> simp <;> ring
    simp_rw [two]
    rw [prod_const,card_univ]
  · next h =>
    have ex : ∃ i, b i ≠ t i := by
      by_contra! no
      exact h (funext no)
    obtain ⟨i,hi⟩ := ex
    apply prod_eq_zero (mem_univ i)
    cases h₁ : t i <;> cases h₂ : b i <;> simp [h₁,h₂,sign] at hi ⊢

/-- Uniformity is a conclusion on the response row, given balance of all
nonempty parity tests on the same preparation. -/
theorem row_mass (p : X → ℝ) (r : X → I → Bool) (h : Balanced p r) (t : I → Bool) :
    (∑ x, if r x = t then p x else 0) * (2:ℝ)^Fintype.card I = ∑ x, p x := by
  have point (x : X) :
      (if r x = t then p x else 0) * (2:ℝ)^Fintype.card I =
      ∑ u ∈ (univ : Finset I).powerset, character t u * (p x * character (r x) u) := by
    calc
      _ = p x * (if r x = t then (2:ℝ)^Fintype.card I else 0) := by split <;> simp
      _ = _ := by
        rw [← indicator, mul_sum]
        exact sum_congr rfl (fun _ _ => by ring)
  rw [sum_mul]
  simp_rw [point]
  rw [sum_comm,sum_eq_single (∅ : Finset I)]
  · simp [character]
  · intro u _ ne
    rw [← mul_sum,h u ne,mul_zero]
  · simp

theorem full_support (p : X → ℝ) (r : X → I → Bool) (h : Balanced p r)
    (hn : ∑ x, p x ≠ 0) : Function.Surjective r := by
  intro t
  by_contra miss
  apply hn
  rw [← row_mass p r h t]
  have no (x : X) : r x ≠ t := fun e => miss ⟨x,e⟩
  simp [no]

/-- Exact static label cost in a single cell. -/
theorem parity_capacity [DecidableEq I] (p : X → ℝ) (r : X → I → Bool) (h : Balanced p r)
    (hn : ∑ x, p x ≠ 0) (k : ℕ) :
    (∃ c : X → Fin k, Determines c r) ↔ 2 ^ Fintype.card I ≤ k := by
  have size : Fintype.card (I → Bool) = 2 ^ Fintype.card I := by
    rw [Fintype.card_fun,Fintype.card_bool]
  constructor
  · rintro ⟨c,hc⟩
    choose w hw using full_support p r h hn
    have inj : Function.Injective (c ∘ w) := by
      intro x y e
      exact (hw x).symm.trans ((hc _ _ e).trans (hw y))
    simpa only [size,Fintype.card_fin] using Fintype.card_le_of_injective _ inj
  · intro bound
    obtain ⟨f⟩ : Nonempty ((I → Bool) ↪ Fin k) :=
      Function.Embedding.nonempty_of_card_le (by rw [size,Fintype.card_fin]; exact bound)
    exact ⟨f ∘ r, fun _ _ eq => f.injective eq⟩

omit [Fintype I] in
theorem sign_square (b : I → Bool) (u : Finset I) : character b u ^ 2 = 1 := by
  unfold character
  rw [← prod_pow]
  have unit (i : I) : sign (b i)^2 = 1 := by cases b i <;> simp [sign]
  simp_rw [unit]
  exact prod_const_one

omit [Fintype I] in
theorem balanced_iff (p : X → ℝ) (r : X → I → Bool) (hn : ∑ x, p x ≠ 0) :
    Balanced p r ↔ ∀ u : Finset I, u ≠ ∅ →
      loss p (fun x => character (r x) u) = 2 * (∑ x, p x)^2 := by
  unfold Balanced
  refine forall_congr' fun u => forall_congr' fun _ => ?_
  let μ := (∑ x, p x * character (r x) u) / (∑ x, p x)
  have av : ∑ x, p x * character (r x) u = (∑ x, p x) * μ := by
    exact (mul_div_cancel₀ _ hn).symm
  rw [(full_loss p _ μ (fun x => sign_square (r x) u) av hn).2]
  simp [μ,div_eq_zero_iff,hn]

theorem characterSum [DecidableEq I] (u : Finset I) (nu : u ≠ ∅) :
    (∑ t : I → Bool, character t u) = 0 := by
  obtain ⟨i,hi⟩ := nonempty_iff_ne_empty.mpr nu
  let flip : (I → Bool) → (I → Bool) := fun t j => if j = i then !(t j) else t j
  have back : Function.Involutive flip := by
    intro t
    funext j
    by_cases h : j = i <;> simp [flip,h]
  let e : Equiv.Perm (I → Bool) := ⟨flip,flip,back,back⟩
  have neg (t : I → Bool) : character (e t) u = -character t u := by
    unfold character
    have eq : ∏ j ∈ u.erase i, sign (e t j) = ∏ j ∈ u.erase i, sign (t j) := by
      refine prod_congr rfl ?_
      intro j hj
      have ne : j ≠ i := (mem_erase.mp hj).1
      change sign (flip t j) = sign (t j)
      simp [flip,ne]
    rw [← mul_prod_erase u _ hi, ← mul_prod_erase u (fun j => sign (t j)) hi,eq]
    have opposite : sign (e t i) = -sign (t i) := by
      change sign (flip t i) = -sign (t i)
      cases h : t i <;> simp [flip,h,sign]
    rw [opposite,neg_mul]
  have h := Equiv.sum_comp e (fun t => character t u)
  simp only [neg,sum_neg_distrib] at h
  have hz : (2:ℝ) * (∑ t : I → Bool, character t u) = 0 := by
    rw [two_mul]
    exact eq_neg_iff_add_eq_zero.mp h.symm
  exact (mul_eq_zero.mp hz).resolve_left two_ne_zero

theorem uniform_iff [DecidableEq I] (p : X → ℝ) (r : X → I → Bool) :
    Balanced p r ↔ ∀ t, (∑ x, if r x = t then p x else 0) *
      (2:ℝ)^Fintype.card I = ∑ x, p x := by
  refine ⟨row_mass p r, ?_⟩
  intro h u nu
  have partition :
      (∑ t, (∑ x, if r x = t then p x else 0) * character t u) =
      ∑ x, p x * character (r x) u := by
    simp_rw [sum_mul]
    rw [sum_comm]
    simp [ite_mul]
  rw [← partition]
  have ne : (2:ℝ)^Fintype.card I ≠ 0 := pow_ne_zero _ two_ne_zero
  apply (mul_left_inj' ne).mp
  rw [zero_mul,sum_mul]
  have terms (t : I → Bool) :
      (∑ x, if r x = t then p x else 0) * character t u * (2:ℝ)^Fintype.card I =
      (∑ x, p x) * character t u := by rw [mul_right_comm,h t]
  simp_rw [terms]
  rw [← mul_sum,characterSum u nu,mul_zero]

#print axioms indicator
#print axioms row_mass
#print axioms full_support
#print axioms parity_capacity
#print axioms sign_square
#print axioms balanced_iff
#print axioms characterSum
#print axioms uniform_iff
end Joint
end ObservableAction
