import Simulation
set_option autoImplicit false
noncomputable section
namespace Recurrence
open Otherness.Return Privilege Simulation

section Orbit
variable {S : Type} {gate : S → Prop} {normal actual : S → S}

def path (f : S → S) (s : S) : ℕ → S
  | 0 => s
  | n+1 => path f (f s) n

def returns (gate : S → Prop) (f : S → S) (s : S) :=
  ∃ n, gate (path f s n)

theorem transfer (same : ∀ s, ¬ gate s → actual s = normal s)
    (s : S) (w : returns gate actual s) : returns gate normal s := by
  obtain ⟨n,hn⟩ := w
  induction n generalizing s with
  | zero => exact ⟨0,hn⟩
  | succ n ih =>
    by_cases e : gate s
    · exact ⟨0,e⟩
    rw [path,same s e] at hn
    obtain ⟨k,hk⟩ := ih _ hn
    exact ⟨k+1,hk⟩

/-- A hit includes activation immediately upon reaching the tested endpoint. -/
theorem orbit (same : ∀ s, ¬ gate s → actual s = normal s) (s : S) :
    returns gate actual s ↔ returns gate normal s :=
  ⟨transfer same s,transfer (fun t e => (same t e).symm) s⟩

theorem blocked (same : ∀ s, ¬ gate s → actual s = normal s)
    {s : S} (start : gate s) (period : ∃ n, path normal s (n+1) = s) :
    returns gate actual (normal s) := by
  obtain ⟨n,p⟩ := period
  exact (orbit same _).mpr ⟨n,show gate (path normal s (n+1)) from p.symm ▸ start⟩

theorem twoCycle {f : S → S} {s t : S} (st : f s = t) (ts : f t = s) (n : ℕ) :
    (path f s n = s ∧ path f t n = t) ∨ (path f s n = t ∧ path f t n = s) := by
  induction n with
  | zero => exact Or.inl ⟨rfl,rfl⟩
  | succ n ih =>
    simp only [path,st,ts]
    rcases ih with h|h
    · exact Or.inr ⟨h.2,h.1⟩
    · exact Or.inl ⟨h.2,h.1⟩
end Orbit

variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V} {r x y : V}

def reverseOrder (B : LinearMap.BilinForm F V) (s : V × V) :=
  (fresh B s.swap).swap

theorem backwards (a : B.IsAlt) (h : B x y = 1) :
    reverseOrder B (x,y) = (y,x+y) := by
  change (fresh B (y,x)).swap = _
  rw [(freshStep a ((Otherness.Return.symm a y x).trans h)).1,add_comm y x]
  rfl

theorem retry (a : B.IsAlt) (h : B x y = 1) (u : B x r = 1) (v : B y r = 0) :
    leftOnly B (x,y) = (x+y,y) ∧
    leftOnly B (x+y,y) = (x,y) ∧
    runs B r (x+y,y) ∧
    step B r (x+y,y) = (x,x+y) ∧
    B (x+y) r = 1 ∧ B x (x+y) = 1 := by
  have p : B (x+y) y = 1 := by rw [map_add,LinearMap.add_apply,h,a.self_eq_zero,add_zero]
  have k : B (x+y) r = 1 := by rw [map_add,LinearMap.add_apply,u,v,add_zero]
  have eq : x+y+y = x := by rw [add_assoc,double,add_zero]
  have next := (collision a p k v).2.2.1
  rw [eq] at next
  refine ⟨?_,?_,⟨p,v⟩,next,k,?_⟩
  · exact Prod.ext (hit h) rfl
  · exact Prod.ext ((hit p).trans eq) rfl
  · rw [map_add,a.self_eq_zero,zero_add,h]

/-- The default changes the entire marked triple by a common turn. -/
theorem invisible (a : B.IsAlt) (v : B y r = 0)
    (gate : V → V → V → Prop)
    (inv : ∀ q i j k, gate (turn B q i) (turn B q j) (turn B q k) ↔ gate i j k) :
    gate (turn B y x) y r ↔ gate x y r := by
  have t := inv y x y r
  rw [Otherness.Return.self a,miss ((Otherness.Return.symm a r y).trans v)] at t
  exact t

/-- A right-hand charge hitting r stays fixed through the entire skipped orbit. -/
theorem locked (v : B y r = 1) (x : V) (n : ℕ) :
    (path (step B r) (x,y) n).2 = y ∧ ¬ runs B r (path (step B r) (x,y) n) := by
  have no : ∀ w : V, ¬ runs B r (w,y) := fun _ g => zero_ne_one (g.2.symm.trans v)
  induction n generalizing x with
  | zero => exact ⟨rfl,no x⟩
  | succ n ih =>
    rw [path,step,ite_eq_right (no x)]
    exact ih (turn B y x)

/-- Both the realized forecast and the opposite order permanently leave the gate.
    In the second case the right charge stays positively related to the forecast. -/
theorem openError (a : B.IsAlt) (h : B x y = 1) (u : B x r = 1) (v : B y r = 0) :
    ¬ returns (runs B r) (step B r) (fresh B (x,y)) ∧
    ¬ returns (runs B r) (step B r) (reverseOrder B (x,y)) ∧
    ∀ n, B (fresh B (x,y)).2 (path (step B r) (reverseOrder B (x,y)) n).2 = 1 := by
  have k : B (x+y) r = 1 := by rw [map_add,LinearMap.add_apply,u,v,add_zero]
  rw [(freshStep a h).1,backwards a h]
  refine ⟨?_,?_,?_⟩
  · rintro ⟨n,p⟩
    exact (locked u (x+y) n).2 p
  · rintro ⟨n,p⟩
    exact (locked k y n).2 p
  · intro n
    rw [(locked k y n).1]
    exact (retry a h u v).2.2.2.2.2

/-- Two blocked attempts restore the state. After one block and one
ordinary retry, the right-hand charge remains different from the original
forecast for all time, even though its comparison with r is right. -/
theorem afterRetry (a : B.IsAlt) (h : B x y = 1) (u : B x r = 1) (v : B y r = 0) :
    ∀ n, let w := path (step B r) (step B r (leftOnly B (x,y))) n
         ¬ runs B r w ∧ B w.2 r = B (fresh B (x,y)).2 r ∧
         B (fresh B (x,y)).2 w.2 = 1 := by
  obtain ⟨l,_,_,f,k,e⟩ := retry a h u v
  intro n
  dsimp only
  rw [l,f,(freshStep a h).1]
  refine ⟨(locked k x n).2,?_,?_⟩
  · rw [(locked k x n).1]
    exact k.trans u.symm
  · rw [(locked k x n).1]
    exact e

/-- Even an exact agreement can reactivate the original simulation rule. -/
theorem agreeingAgain (a : B.IsAlt) (h : B x y = 1) (u : B x r = 0) (v : B y r = 0) :
    step B r (x,y) = (x+y,y) ∧ runs B r (x+y,y) := by
  have on : runs B r (x,y) := ⟨h,v⟩
  constructor
  · unfold step
    rw [ite_eq_left on,(freshStep a h).1]
    unfold selectPlan
    rw [ite_eq_left (show B (leftOnly B (x,y)).2 r = B (x+y,x).2 r from v.trans u.symm)]
    exact Prod.ext (hit h) rfl
  · refine ⟨?_,v⟩
    change B (x+y) y = 1
    rw [map_add,LinearMap.add_apply,h,a.self_eq_zero,add_zero]

/-- Compare the two exit snapshots, with no elapsed-time record. -/
theorem exitTwins (a : B.IsAlt) (h : B x y = 1) (v : B y r = 0)
    (test : V → V → V → Prop)
    (inv : ∀ q i j k, test (turn B q i) (turn B q j) (turn B q k) ↔ test i j k) :
    test x (x+y) r ↔ test (x+y) x r := by
  have t := inv y (x+y) x r
  have e : turn B y (x+y) = x := by
    have j := involutive a y x
    rw [hit h] at j
    exact j
  rw [e,hit h,miss ((Otherness.Return.symm a r y).trans v)] at t
  exact t

#print axioms exitTwins
#print axioms afterRetry
#print axioms agreeingAgain
#print axioms orbit
#print axioms blocked
#print axioms twoCycle
#print axioms backwards
#print axioms retry
#print axioms invisible
#print axioms locked
#print axioms openError
end Recurrence
