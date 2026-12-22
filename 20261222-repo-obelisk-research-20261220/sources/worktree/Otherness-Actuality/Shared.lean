import Continuation
set_option autoImplicit false
noncomputable section
namespace Otherness.Actuality

/-- Atomic questions may inspect the entire projected assignment.
No atomic operation compares raw representatives for equality. -/
inductive Question (V : Type) where
  | atom (p : (Nat → V) → Prop)
  | neg (q : Question V)
  | both (q r : Question V)
  | someAt (i : Nat) (q : Question V)

variable {V X Y : Type}

def ask (p : X → V) (e : Nat → X) : Question V → Prop
  | .atom a => a (p ∘ e)
  | .neg q => ¬ ask p e q
  | .both q r => ask p e q ∧ ask p e r
  | .someAt i q => ∃ x, ask p (Function.update e i x) q

theorem replaceSlot {p : X → V} {r : Y → V} {e : Nat → X} {f : Nat → Y}
    (h : p ∘ e = r ∘ f) (i : Nat) {x : X} {y : Y} (k : p x = r y) :
    p ∘ Function.update e i x = r ∘ Function.update f i y := by
  funext j
  by_cases c : j = i
  · subst j; simp [k]
  · simpa [c] using congrFun h j

theorem duplicateInvariant (p : X → V) (r : Y → V)
    (hp : Function.Surjective p) (hr : Function.Surjective r)
    (q : Question V) (e : Nat → X) (f : Nat → Y) (h : p ∘ e = r ∘ f) :
    ask p e q ↔ ask r f q := by
  induction q generalizing e f with
  | atom a => simp only [ask,h]
  | neg q ih => exact not_congr (ih e f h)
  | both q t ih jh => exact and_congr (ih e f h) (jh e f h)
  | someAt i q ih =>
    simp only [ask]
    constructor
    · rintro ⟨x,a⟩
      obtain ⟨y,b⟩ := hr (p x)
      exact ⟨y,(ih _ _ (replaceSlot h i b.symm)).mp a⟩
    · rintro ⟨y,a⟩
      obtain ⟨x,b⟩ := hp (r y)
      exact ⟨x,(ih _ _ (replaceSlot h i b)).mpr a⟩

theorem definableIdentity (p : X → V) (hp : Function.Surjective p) :
    (∃ q : Question V, ∀ e : Nat → X, ask p e q ↔ e 0 = e 1) ↔
    Function.Injective p := by
  constructor
  · rintro ⟨q,ok⟩ x y h
    let e := fun _ : Nat => x
    let f := Function.update e 1 y
    have k : p ∘ e = p ∘ f := by
      funext j
      by_cases c : j = 1 <;> simp [e,f,c,h]
    have eq := (ok f).mp ((duplicateInvariant p p hp hp q e f k).mp ((ok e).mpr rfl))
    simpa [f,e] using eq
  · intro inj
    exact ⟨.atom (fun a => a 0 = a 1),fun _ => inj.eq_iff⟩

open Otherness.Return
variable [AddCommGroup V] [Module F V]

theorem profileOnly {B : LinearMap.BilinForm F V} (nd : B.Nondegenerate)
    (p : X → V) (hp : Function.Surjective p) (x y : X) :
    (∀ z, B (p x) (p z) = B (p y) (p z)) ↔ p x = p y := by
  constructor
  · intro a
    apply (profiles nd).mp
    intro v
    obtain ⟨z,rfl⟩ := hp v
    exact a z
  · intro a z; rw [a]

theorem tokenSum [DecidableEq X] (p : X → V) {x y : X} (h : p x = p y)
    (nz : p x ≠ 0) :
    (∑ z ∈ ({x,y} : Finset X), p z) = p x ↔ x = y := by
  by_cases eq : x = y
  · subst y; simp
  · rw [Finset.sum_insert (by simpa using eq),Finset.sum_singleton,← h,double]
    simp [eq,Ne.symm nz]

omit [Module F V] in
theorem profileSum [DecidableEq V] (p : X → V) {x y : X} (h : p x = p y) :
    total ({p x,p y} : Finset V) = p x := by simp [total,h]

theorem twice (p : X → V) {x y : X} (h : p x = p y) :
    p x + p y = 0 := by rw [h,double]

end Otherness.Actuality
