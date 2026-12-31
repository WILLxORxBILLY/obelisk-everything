import Mathlib.Data.Fintype.EquivFin
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise

/-!
The coarsest reusable record of a finite deterministic service. The answer alphabet
can include refusal and the successor after a refusal is explicit. An additive
residual measures whether an observable refinement is admissible. Neither the
alphabet nor a law on the input states is manufactured here.
-/
set_option autoImplicit false
open Finset
open scoped Classical

namespace JointFuture

variable {X A O R Y Z G : Type}

structure Service (X A O R : Type) where
  observe : X → O
  reply : A → X → R
  advance : A → X → X

variable (S : Service X A O R)

def trace : List A → X → O × List (R × O)
  | [], x => (S.observe x, [])
  | a :: tail, x =>
    let rest := trace tail (S.advance a x)
    (S.observe x, (S.reply a x, rest.1) :: rest.2)

def Exact (f : X → Y) : Prop :=
  ∀ ⦃x y⦄, f x = f y → S.observe x = S.observe y ∧
    ∀ a, S.reply a x = S.reply a y ∧ f (S.advance a x) = f (S.advance a y)

def Finer (f : X → Y) (g : X → Z) : Prop :=
  ∀ ⦃x y⦄, f x = f y → g x = g y

def future (x : X) (w : List A) := trace S w x

theorem cons_iff (a : A) (w : List A) (x y : X) :
    trace S (a :: w) x = trace S (a :: w) y ↔
    S.observe x = S.observe y ∧ S.reply a x = S.reply a y ∧
    trace S w (S.advance a x) = trace S w (S.advance a y) := by
  simp [trace, Prod.ext_iff, and_assoc]

theorem sound {f : X → Y} (hf : Exact S f) : Finer f (future S) := by
  intro x y h
  funext w
  change trace S w x = trace S w y
  induction w generalizing x y with
  | nil => simp [trace, (hf h).1]
  | cons a w ih =>
    obtain ⟨o,k⟩ := hf h
    exact (cons_iff S a w x y).mpr ⟨o,(k a).1,ih (k a).2⟩

theorem complete : Exact S (future S) := by
  intro x y h
  have he (w : List A) : trace S w x = trace S w y := congrFun h w
  refine ⟨congrArg Prod.fst (he []),fun a => ?_⟩
  exact ⟨((cons_iff S a [] x y).mp (he _)).2.1,
    funext (fun w => ((cons_iff S a w x y).mp (he _)).2.2)⟩

noncomputable def cut (n : ℕ) (x : X) (w : List A) :=
  if w.length ≤ n then some (trace S w x) else none

theorem cut_iff (n : ℕ) (x y : X) :
    cut S n x = cut S n y ↔ ∀ w, w.length ≤ n → trace S w x = trace S w y := by
  constructor
  · intro h w hw
    simpa [cut,hw] using congrFun h w
  intro h
  funext w
  unfold cut
  split
  · exact congrArg some (h w (by assumption))
  · rfl

theorem cut_zero (x y : X) : cut S 0 x = cut S 0 y ↔ S.observe x = S.observe y := by
  rw [cut_iff]
  constructor
  · intro h
    exact congrArg Prod.fst (h [] (by simp))
  rintro h (_|_) hw
  · simp [trace,h]
  · simp at hw

theorem coarsen (n : ℕ) : Finer (cut S (n+1)) (cut S n) := by
  intro x y h
  exact (cut_iff S n x y).mpr (fun w hw =>
    (cut_iff S (n+1) x y).mp h w (Nat.le_succ_of_le hw))

theorem stable (n : ℕ) (h : Finer (cut S n) (cut S (n+1))) : Exact S (cut S n) := by
  intro x y e
  have hh := (cut_iff S (n+1) x y).mp (h e)
  refine ⟨congrArg Prod.fst (hh [] (by simp)),fun a => ?_⟩
  refine ⟨((cons_iff S a [] x y).mp (hh _ (by simp))).2.1,?_⟩
  refine (cut_iff S n _ _).mpr (fun w hw => ?_)
  exact ((cons_iff S a w x y).mp (hh _ (by simpa using hw))).2.2

theorem full (n : ℕ) : Finer (future S) (cut S n) := by
  intro x y e
  exact (cut_iff S n x y).mpr (fun w _ => congrFun e w)

/-- Occupied codes only. -/
noncomputable def codes (s : Finset X) (f : X → Y) := s.image f

theorem appears (f : X → Y) {s : Finset X} (u : ↥(codes s f)) :
    ∃ x ∈ s, f x = u.val := Finset.mem_image.mp u.property

noncomputable def rep {s : Finset X} {f : X → Y} (u : ↥(codes s f)) : X :=
  Classical.choose (appears f u)

theorem rep_mem {s : Finset X} {f : X → Y} (u : ↥(codes s f)) : rep u ∈ s :=
  (Classical.choose_spec (appears f u)).1

theorem rep_eq {s : Finset X} {f : X → Y} (u : ↥(codes s f)) : f (rep u) = u.val :=
  (Classical.choose_spec (appears f u)).2

noncomputable def label {s : Finset X} (f : X → Y) (x : X) (hx : x ∈ s) :
    ↥(codes s f) := ⟨f x, Finset.mem_image_of_mem f hx⟩

/-- A strict refinement gives strictly more occupied codes. -/
theorem strict [Fintype X] {f : X → Y} {g : X → Z} (h : Finer f g)
    (hh : ¬Finer g f) : (codes univ g).card < (codes univ f).card := by
  let map : ↥(codes univ f) → ↥(codes univ g) :=
    fun u => label g (rep u) (mem_univ _)
  have act (x : X) : map (label f x (mem_univ _)) = label g x (mem_univ _) :=
    Subtype.ext (h (rep_eq (label f x (mem_univ _))))
  have onto : Function.Surjective map := by
    intro u
    refine ⟨label f (rep u) (mem_univ _), ?_⟩
    rw [act]
    exact Subtype.ext (rep_eq u)
  have many : ¬ Function.Injective map := by
    intro inj
    apply hh
    intro x y e
    have ee : map (label f x (mem_univ _)) = map (label f y (mem_univ _)) := by
      rw [act,act]
      exact Subtype.ext e
    exact congrArg Subtype.val (inj ee)
  simpa only [Fintype.card_coe] using Fintype.card_lt_of_surjective_not_injective map onto many

variable [Fintype X]

noncomputable def initial : ℕ := (codes univ S.observe).card

noncomputable def deadline : ℕ := Fintype.card X - initial S

theorem growth (n : ℕ) (hs : ∀ i < n, ¬ Finer (cut S i) (cut S (i+1))) :
    initial S + n ≤ (codes univ (cut S n)).card := by
  induction n with
  | zero =>
    have h : Finer (cut S 0) S.observe := fun {x y} => (cut_zero S x y).mp
    let inject : ↥(codes univ S.observe) → ↥(codes univ (cut S 0)) :=
      fun u => label (cut S 0) (rep u) (mem_univ _)
    have im : Function.Injective inject := by
      intro u v e
      have eq : S.observe (rep u) = S.observe (rep v) := h (congrArg Subtype.val e)
      rw [rep_eq u, rep_eq v] at eq
      exact Subtype.ext eq
    simpa only [Fintype.card_coe,initial,Nat.add_zero] using
      Fintype.card_le_of_injective inject im
  | succ n ih =>
    have lt := strict (coarsen S n) (hs n (Nat.lt_succ_self _))
    have lo := ih (fun i hi => hs i (Nat.lt_succ_of_lt hi))
    omega

theorem bounded : Exact S (cut S (deadline S)) := by
  by_cases h : ∃ i ≤ deadline S, Finer (cut S i) (cut S (i+1))
  · obtain ⟨i,hi,he⟩ := h
    apply stable
    intro x y ex
    have hxy := (cut_iff S (deadline S) x y).mp ex
    exact full S _ (sound S (stable S i he)
      ((cut_iff S i x y).mpr (fun w hw => hxy w (le_trans hw hi))))
  have hs : ∀ i < deadline S + 1, ¬ Finer (cut S i) (cut S (i+1)) :=
    fun i hi e => h ⟨i,Nat.le_of_lt_succ hi,e⟩
  have hcard : (codes univ (cut S (deadline S + 1))).card ≤ Fintype.card X := by
    exact le_trans Finset.card_image_le (le_of_eq Finset.card_univ)
  have ineq := le_trans (growth S _ hs) hcard
  unfold deadline at ineq
  omega

theorem short (x y : X) (h : future S x ≠ future S y) :
    ∃ w, w.length ≤ deadline S ∧ trace S w x ≠ trace S w y := by
  by_contra! he
  exact h (sound S (bounded S) ((cut_iff S _ _ _).mpr he))

/-- Implementation is required only on attained public labels. -/
noncomputable def encode (f : X → Y) (x : X) := label f x (mem_univ _)

def Implements (f : X → Y) (Q : Service ↥(codes univ f) A O R) : Prop :=
  ∀ x, Q.observe (encode f x) = S.observe x ∧
    ∀ a, Q.reply a (encode f x) = S.reply a x ∧
      Q.advance a (encode f x) = encode f (S.advance a x)

noncomputable def realize (f : X → Y) : Service ↥(codes univ f) A O R where
  observe := fun u => S.observe (rep u)
  reply := fun a u => S.reply a (rep u)
  advance := fun a u => encode f (S.advance a (rep u))

theorem realizes {f : X → Y} (h : Exact S f) : Implements S f (realize S f) := by
  intro x
  obtain ⟨o,k⟩ := h (rep_eq (encode f x))
  exact ⟨o,fun a => ⟨(k a).1,Subtype.ext (k a).2⟩⟩

theorem implementation_iff (f : X → Y) :
    (∃ Q, Implements S f Q) ↔ Exact S f := by
  refine ⟨?_,fun h => ⟨_,realizes S h⟩⟩
  rintro ⟨Q,h⟩ x y e
  have eq : encode f x = encode f y := Subtype.ext e
  refine ⟨(h x).1.symm.trans ((congrArg Q.observe eq).trans (h y).1),?_⟩
  intro a
  obtain ⟨rx,tx⟩ := (h x).2 a
  obtain ⟨ry,ty⟩ := (h y).2 a
  exact ⟨rx.symm.trans ((congrArg (Q.reply a) eq).trans ry),
    congrArg Subtype.val (tx.symm.trans ((congrArg (Q.advance a) eq).trans ty))⟩

/- Equalities of cell moments. The target need not be one scalar. -/
variable [AddCommMonoid G]

def Safe (d : X → G) (f : X → Y) : Prop :=
  ∀ y, ∑ x ∈ univ.filter (fun x => f x = y), d x = 0

theorem survives {f : X → Y} {g : X → Z} {d : X → G}
    (fg : Finer f g) (hf : Safe d f) : Safe d g := by
  intro z
  let cell := univ.filter (fun x => g x = z)
  have mem : ∀ x ∈ cell, f x ∈ codes cell f := fun _ hx => mem_image_of_mem f hx
  rw [← Finset.sum_fiberwise_of_maps_to mem d]
  apply Finset.sum_eq_zero
  intro y hy
  obtain ⟨x,hx,e⟩ := Finset.mem_image.mp hy
  have he : cell.filter (fun t => f t = y) = univ.filter (fun t => f t = y) := by
    ext t
    simp only [cell,Finset.mem_filter,Finset.mem_univ,true_and]
    exact and_iff_right_of_imp (fun h => (fg (h.trans e.symm)).trans (mem_filter.mp hx).2)
  rw [he]
  exact hf y

def together (a : X → Y) (b : X → Z) (x : X) := (a x,b x)

noncomputable def occupied (f : X → Y) (y : Y) :=
  univ.filter (fun x => f x = y)

theorem occupied_iff (f : X → Y) (x : X) (y : Y) :
    x ∈ occupied f y ↔ f x = y := by simp [occupied]

def Fits (side : X → Y) (goal : X → Z) (m : ℕ) : Prop :=
  ∀ y, (codes (occupied side y) goal).card ≤ m

theorem necessary {side : X → Y} {goal : X → Z} {m : ℕ}
    {c : X → Fin m} (hc : Finer (together side c) goal) : Fits side goal m := by
  intro y
  let put : ↥(codes (occupied side y) goal) → Fin m := fun u => c (rep u)
  have inj : Function.Injective put := by
    intro u v e
    have su := (occupied_iff _ _ _).mp (rep_mem u)
    have sv := (occupied_iff _ _ _).mp (rep_mem v)
    have eq : goal (rep u) = goal (rep v) := hc (Prod.ext (su.trans sv.symm) e)
    rw [rep_eq u,rep_eq v] at eq
    exact Subtype.ext eq
  simpa only [Fintype.card_coe,Fintype.card_fin] using Fintype.card_le_of_injective put inj

noncomputable def slot {side : X → Y} {goal : X → Z} {m : ℕ}
    (h : Fits side goal m) (y : Y) :
    ↥(codes (occupied side y) goal) ↪ Fin m :=
  Classical.choice (Function.Embedding.nonempty_of_card_le (by
    simpa only [Fintype.card_coe, Fintype.card_fin] using h y))

noncomputable def digit {side : X → Y} {goal : X → Z} {m : ℕ}
    (h : Fits side goal m) (x : X) :=
  slot h (side x) (label goal x ((occupied_iff _ _ _).mpr rfl))

theorem digit_iff {side : X → Y} {goal : X → Z} {m : ℕ}
    (h : Fits side goal m) {x y : X} (e : side x = side y) :
    digit h x = digit h y ↔ goal x = goal y := by
  have bridge (z : X) (a : Y) (hz : side z = a) :
      digit h z = slot h a (label goal z ((occupied_iff _ _ _).mpr hz)) := by
    subst a
    rfl
  rw [bridge x _ e,bridge y _ rfl]
  exact ⟨fun he => congrArg Subtype.val ((slot h _).injective he),
    fun he => congrArg (slot h _) (Subtype.ext he)⟩

theorem capacity (side : X → Y) (goal : X → Z) (m : ℕ) :
    (∃ c : X → Fin m, Finer (together side c) goal) ↔ Fits side goal m := by
  refine ⟨fun ⟨_, hc⟩ => necessary hc, ?_⟩
  intro h
  refine ⟨digit h, ?_⟩
  intro x y e
  exact (digit_iff h (congrArg Prod.fst e)).mp (congrArg Prod.snd e)

/-- A declared old code, any collection of additive tests, and a new alphabet
    of m symbols. Both interfaces below use exactly the attained code labels. -/
theorem synthesis (base : X → Y) (hb : Finer S.observe base) (d : X → G) (m : ℕ) :
    (∃ c : X → Fin m, (∃ Q, Implements S (together base c) Q) ∧
                       Safe d (together base c)) ↔
    Safe d (cut S (deadline S)) ∧ Fits base (cut S (deadline S)) m := by
  constructor
  · rintro ⟨c,hQ,hs⟩
    have he := (implementation_iff S _).mp hQ
    have hq : Finer (together base c) (cut S (deadline S)) := by
      intro x y e
      exact full S _ (sound S he e)
    exact ⟨survives hq hs,necessary hq⟩
  rintro ⟨hs,hc⟩
  let f := together base (digit hc)
  have forward : Finer f (cut S (deadline S)) := by
    intro x y e
    exact (digit_iff hc (congrArg Prod.fst e)).mp (congrArg Prod.snd e)
  have backward : Finer (cut S (deadline S)) f := by
    intro x y e
    have eq := hb ((bounded S) e).1
    exact Prod.ext eq ((digit_iff hc eq).mpr e)
  refine ⟨digit hc,(implementation_iff S _).mpr ?_,survives backward hs⟩
  intro x y e
  obtain ⟨o,k⟩ := bounded S (forward e)
  exact ⟨o,fun a => ⟨(k a).1,backward (k a).2⟩⟩

/-- Signed residual of a pair experiment giving the two points equal mass. -/
noncomputable def pulse (x y : X) (t : X) : ℤ :=
  (if t = x then 1 else 0) - (if t = y then 1 else 0)

theorem pair_test (x y : X) (f : X → Y) : Safe (pulse x y) f ↔ f x = f y := by
  have h (u : Y) :
      (∑ t ∈ univ.filter (fun t => f t = u), pulse x y t) =
      (if f x = u then (1 : ℤ) else 0) - (if f y = u then 1 else 0) := by
    simp [pulse, Finset.sum_sub_distrib, Finset.sum_ite_eq']
  constructor
  · intro safe
    have z := safe (f y)
    rw [h] at z
    by_contra hn
    simp [hn] at z
  intro eq u
  rw [h,eq,sub_self]

def TwoPoint (base : X → Y) (s : X → Bool) (g : X → Z) : Prop :=
  ∀ x y, base x = base y → s x ≠ s y → Safe (pulse x y) g

def Mixed (base : X → Y) (s : X → Bool) (x : X) : Prop :=
  ∃ y, base x = base y ∧ s x ≠ s y

theorem robust_iff (base : X → Y) (s : X → Bool) (g : X → Z) :
    TwoPoint base s g ↔ ∀ x y, base x = base y → Mixed base s x → g x = g y := by
  constructor
  · intro tests x y eq hx
    obtain ⟨z,e,b⟩ := hx
    by_cases same : s x = s y
    · have left := (pair_test x z g).mp (tests x z e b)
      have right := (pair_test y z g).mp (tests y z (eq.symm.trans e)
        (fun h => b (same.trans h)))
      exact left.trans right.symm
    exact (pair_test x y g).mp (tests x y eq same)
  intro h x y eq b
  exact (pair_test x y g).mpr (h x y eq ⟨y,eq,b⟩)

theorem uniform_obstruction (base : X → Y) (s : X → Bool)
    (mixed : ∀ x, Mixed base s x) {g : X → Z} :
    TwoPoint base s g ↔ ∀ d : X → ℤ, Safe d base → Safe d g := by
  constructor
  · intro h d hd
    exact survives (f:=base) (fun {x _} e => (robust_iff base s g).mp h x _ e (mixed x)) hd
  intro h x y e _
  exact h _ ((pair_test x y base).mpr e)

omit [Fintype X] in
/-- Algebraic reusability is closed under joint observation. -/
theorem join {f : X → Y} {g : X → Z} (hf : Exact S f) (hg : Exact S g) :
    Exact S (together f g) := by
  intro x y e
  obtain ⟨o,lf⟩ := hf (congrArg Prod.fst e)
  have rg := (hg (congrArg Prod.snd e)).2
  exact ⟨o,fun a => ⟨(lf a).1,Prod.ext (lf a).2 (rg a).2⟩⟩

/-- Refining the future trace does not automatically provide update of every
    gratuitous extra bit. -/
def silent : Service (Fin 3) Unit Unit Unit where
  observe := fun _ => ()
  reply := fun _ _ => ()
  advance := fun _ x => if x = 1 then 2 else x

def extra (x : Fin 3) : Bool := decide (x = 2)

theorem extra_fails : Finer extra (future silent) ∧ ¬ Exact silent extra := by
  have he : Exact silent (fun _ => ()) :=
    fun {_ _} _ => ⟨rfl,fun _ => ⟨rfl,rfl⟩⟩
  constructor
  · intro x y _
    exact sound silent he rfl
  intro h
  have bad : extra (silent.advance () 0) = extra (silent.advance () 1) :=
    ((h (x:=0) (y:=1) (by decide)).2 ()).2
  exact (by decide : extra (silent.advance () 0) ≠ extra (silent.advance () 1)) bad

def first (x : Fin 4) := decide (x = 2 ∨ x = 3)
def second (x : Fin 4) := decide (x = 1 ∨ x = 3)
def delta (x : Fin 4) : ℤ := if x = 0 ∨ x = 3 then 1 else -1
def idle : Service (Fin 4) Unit Unit Unit where
  observe := fun _ => ()
  reply := fun _ _ => ()
  advance := fun _ x => x

theorem join_leaks :
    Exact idle first ∧ Exact idle second ∧ Safe delta first ∧ Safe delta second ∧
    ¬ Safe delta (together first second) := by
  have hu : (univ : Finset (Fin 4)) = {0,1,2,3} := by decide
  refine ⟨fun {_ _} e => ⟨rfl,fun _ => ⟨rfl,e⟩⟩,
          fun {_ _} e => ⟨rfl,fun _ => ⟨rfl,e⟩⟩,?_,?_,?_⟩
  · intro b
    cases b <;> simp [hu,first,Finset.filter_insert,Finset.filter_singleton,delta]
  · intro b
    cases b <;> simp [hu,second,Finset.filter_insert,Finset.filter_singleton,delta]
  intro safe
  have e := safe (false,false)
  simp [hu,together,first,second,Finset.filter_insert,Finset.filter_singleton,delta] at e

#print axioms cons_iff
#print axioms sound
#print axioms complete
#print axioms cut_iff
#print axioms cut_zero
#print axioms coarsen
#print axioms stable
#print axioms full
#print axioms appears
#print axioms rep_mem
#print axioms rep_eq
#print axioms strict
#print axioms growth
#print axioms bounded
#print axioms short
#print axioms realizes
#print axioms implementation_iff
#print axioms survives
#print axioms occupied_iff
#print axioms necessary
#print axioms digit_iff
#print axioms capacity
#print axioms synthesis
#print axioms pair_test
#print axioms robust_iff
#print axioms uniform_obstruction
#print axioms join
#print axioms extra_fails
#print axioms join_leaks
end JointFuture
