import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions

/- Methods for Report 21. A missing edge is observable refusal. -/
set_option autoImplicit false
namespace Repair21

variable {X A O R Y W : Type}

def Ready (d : A → X → Option X) (t : X → O) (w : X → W) : Prop :=
  ∀ ⦃x y⦄, w x = w y → t x = t y ∧ ∀ a, (d a x).map w = (d a y).map w

def ask (d : A → X → Option X) (t : X → O) : List A → X → Option O
  | [], x => some (t x)
  | a :: as, x => (d a x).bind (ask d t as)

def future (d : A → X → Option X) (t : X → O) (x : X) (as : List A) :=
  ask d t as x

theorem all_words {d : A → X → Option X} {t : X → O} {w : X → W}
    (h : Ready d t w) {x y : X} (he : w x = w y) :
    future d t x = future d t y := by
  funext as
  unfold future
  induction as generalizing x y with
  | nil => exact congrArg some (h he).1
  | cons a as ih =>
    have eq := (h he).2 a
    rw [ask,ask]
    cases hh : d a x <;> cases hk : d a y <;> simp [hh,hk] at eq ⊢
    exact ih eq

theorem future_ready (d : A → X → Option X) (t : X → O) :
    Ready d t (future d t) := by
  intro x y h
  have he (as : List A) : ask d t as x = ask d t as y := congrFun h as
  refine ⟨Option.some.inj (he []), ?_⟩
  intro a
  have q (as : List A) := he (a :: as)
  have r := q []
  cases hh : d a x <;> cases hk : d a y <;> simp [ask,hh,hk] at r q ⊢
  exact funext q

inductive Slot (A X : Type) where
  | unary (a : A)
  | left (z : X)
  | right (z : X)

def contexts (d : A → X → Option X) (op : X → X → Option X) : Slot A X → X → Option X
  | .unary a, x => d a x
  | .left z, x => op x z
  | .right z, x => op z x

theorem both_slots (d : A → X → Option X) (op : X → X → Option X)
    (t : X → O) (w : X → W) :
    Ready (contexts d op) t w ↔ Ready d t w ∧
      ∀ ⦃x y u v⦄, w x = w y → w u = w v → (op x u).map w = (op y v).map w := by
  constructor
  · intro h
    exact ⟨fun _ _ e => ⟨(h e).1, fun a => (h e).2 (.unary a)⟩,
      fun _ y u _ e f => Eq.trans ((h e).2 (.left u)) ((h f).2 (.right y))⟩
  · rintro ⟨h,h₂⟩ x y e
    refine ⟨(h e).1, ?_⟩
    rintro (a|z|z)
    · exact (h e).2 a
    · exact h₂ e (rfl : w z = w z)
    · exact h₂ (rfl : w z = w z) e

section Linear
variable {F V U : Type} [Field F] [AddCommGroup V] [Module F V] [AddCommGroup U] [Module F U]
variable (d : A → X → Option X) (s : X → R) (t : X → O) (g : X → V)

/-- Enforced propagation rule on live transitions. -/
def Closed (K : Submodule F V) : Prop :=
  ∀ ⦃x y b c⦄, s x = s y → g x - g y ∈ K →
    ∀ a, d a x = some b → d a y = some c → g b - g c ∈ K

/-- Each identified pair must agree on the question, refusals and the next base. -/
def Clean (K : Submodule F V) : Prop :=
  ∀ ⦃x y⦄, s x = s y → g x - g y ∈ K →
    t x = t y ∧ ∀ a, (d a x).map s = (d a y).map s

def record (L : V →ₗ[F] U) (x : X) := (s x,L (g x))

theorem same (L : V →ₗ[F] U) (x y : X) :
    record s g L x = record s g L y ↔ s x = s y ∧ g x - g y ∈ LinearMap.ker L := by
  simp [record,LinearMap.mem_ker,map_sub,sub_eq_zero]

theorem kernel_test (L : V →ₗ[F] U) :
    Ready d t (record s g L) ↔
      Closed d s g (LinearMap.ker L) ∧ Clean d s t g (LinearMap.ker L) := by
  constructor
  · intro h
    constructor
    · intro x y b c e f a p q
      have h' := (h ((same s g L x y).mpr ⟨e,f⟩)).2 a
      rw [p,q] at h'
      exact ((same s g L b c).mp (Option.some.inj h')).2
    · intro x y e f
      obtain ⟨et,r⟩ := h ((same s g L x y).mpr ⟨e,f⟩)
      refine ⟨et,fun a => ?_⟩
      have p := r a
      cases i : d a x <;> cases j : d a y <;> simp [i,j] at p ⊢
      exact congrArg Prod.fst p
  · rintro ⟨h,b⟩ x y p
    obtain ⟨e,f⟩ := (same s g L x y).mp p
    obtain ⟨et,r⟩ := b e f
    refine ⟨et,fun a => ?_⟩
    have q := r a
    cases i : d a x <;> cases j : d a y <;> simp [i,j] at q ⊢
    exact (same s g L _ _).mpr ⟨q,h e f a i j⟩

inductive Forced (F : Type) [Field F] [Module F V] : V → Prop
  | zero : Forced F 0
  | add {u v} : Forced F u → Forced F v → Forced F (u+v)
  | scale (c : F) {u} : Forced F u → Forced F (c • u)
  | move {x y b c} (a : A) : s x = s y → Forced F (g x - g y) →
    d a x = some b → d a y = some c → Forced F (g b - g c)

def mandatory (F : Type) [Field F] [Module F V] : Submodule F V where
  carrier := {v | Forced d s g F v}
  zero_mem' := .zero
  add_mem' := fun p q => Forced.add p q
  smul_mem' := fun a _ => Forced.scale a

theorem mandatory_closed : Closed d s g (mandatory d s g F) :=
  fun _ _ _ _ p q a i j => Forced.move a p q i j

theorem least {K : Submodule F V} (h : Closed d s g K) : mandatory d s g F ≤ K := by
  intro v f
  change Forced d s g F v at f
  induction f with
  | zero => exact K.zero_mem
  | add _ _ hu hv => exact K.add_mem hu hv
  | scale c _ hu => exact K.smul_mem c hu
  | move a e _ i j hu => exact h e hu a i j

variable [FiniteDimensional F V]
open Module
theorem width (k : ℕ) :
    (∃ n ≤ k, ∃ L : V →ₗ[F] (Fin n → F), Ready d t (record s g L)) ↔
      ∃ K : Submodule F V, finrank F (V ⧸ K) ≤ k ∧ Closed d s g K ∧ Clean d s t g K := by
  constructor
  · rintro ⟨n,hn,L,h⟩
    refine ⟨LinearMap.ker L,?_,(kernel_test d s t g L).mp h⟩
    rw [L.quotKerEquivRange.finrank_eq]
    exact ((LinearMap.range L).finrank_le.trans_eq (finrank_fin_fun F)).trans hn
  · rintro ⟨K,hk,hc,ht⟩
    let n := finrank F (V ⧸ K)
    obtain ⟨e⟩ : Nonempty ((V ⧸ K) ≃ₗ[F] (Fin n → F)) :=
      FiniteDimensional.nonempty_linearEquiv_of_finrank_eq (finrank_fin_fun F).symm
    let L := e.toLinearMap.comp K.mkQ
    have ke : LinearMap.ker L = K := by
      ext x
      simp [L]
    refine ⟨n,hk,L,(kernel_test d s t g L).mpr ?_⟩
    rw [ke]
    exact ⟨hc,ht⟩

theorem unlimited :
    (∃ n, ∃ L : V →ₗ[F] (Fin n → F), Ready d t (record s g L)) ↔
      Clean d s t g (mandatory d s g F) := by
  constructor
  · rintro ⟨n,L,h⟩
    obtain ⟨c,b⟩ := (kernel_test d s t g L).mp h
    exact fun _ _ e f => b e (least d s g c f)
  · intro b
    obtain ⟨n,_,L,h⟩ := (width (F:=F) d s t g (finrank F (V ⧸ mandatory d s g F))).mpr
      ⟨mandatory d s g F,le_rfl,mandatory_closed d s g,b⟩
    exact ⟨n,L,h⟩

end Linear
#print axioms all_words
#print axioms future_ready
#print axioms both_slots
#print axioms same
#print axioms kernel_test
#print axioms mandatory_closed
#print axioms least
#print axioms width
#print axioms unlimited
end Repair21
