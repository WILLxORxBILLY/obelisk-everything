import Privilege

/- Forecasts, persistent comparison, and past occurrence. -/
set_option autoImplicit false
noncomputable section
namespace Simulation
open Otherness.Return Privilege

variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V}

/-- The third charge r is retained in both alternatives. -/
def leftOnly (B : LinearMap.BilinForm F V) (s : V × V) :=
  (turn B s.2 s.1, s.2)

def runs (B : LinearMap.BilinForm F V) (r : V) (s : V × V) : Prop :=
  live B s ∧ B s.2 r = 0

def selectPlan (B : LinearMap.BilinForm F V) (r : V) (u v : V × V) :=
  if B u.2 r = B v.2 r then u else v

open Classical in
def step (B : LinearMap.BilinForm F V) (r : V) (s : V × V) :=
  if runs B r s then selectPlan B r (leftOnly B s) (fresh B s)
  else leftOnly B s

theorem continuousCapacity (a : B.IsAlt) (r : V) (s : V × V) :
    live B (step B r s) ↔ live B s := by
  have fl : live B (fresh B s) ↔ live B s := by
    simpa only [evolve,ite_true,and_true] using forecast a (fun _ => true) s
  have ll : live B (leftOnly B s) ↔ live B s := by
    change B (turn B s.2 s.1) s.2 = 1 ↔ B s.1 s.2 = 1
    have h := isometry a s.2 s.1 s.2
    rw [Otherness.Return.self a] at h
    rw [h]
  unfold step selectPlan
  split
  · split
    · exact ll
    · exact fl
  · exact ll

theorem effective (a : B.IsAlt) {x y r : V} (h : B x y = 1) :
    step B r (x,y) ≠ leftOnly B (x,y) → B x r = 1 ∧ B y r = 0 := by
  intro moves
  by_cases on : runs B r (x,y)
  · have hy : B y r = 0 := on.2
    refine ⟨?_,hy⟩
    rcases binary (B x r) with hx|hx
    · apply False.elim
      apply moves
      unfold step
      rw [ite_eq_left on,(freshStep a h).1]
      unfold selectPlan
      exact ite_eq_left (hy.trans hx.symm)
    · exact hx
  · apply False.elim
    apply moves
    unfold step
    rw [ite_eq_right on]

theorem collision (a : B.IsAlt) {x y r : V} (h : B x y = 1)
    (hx : B x r = 1) (hy : B y r = 0) :
    runs B r (x,y) ∧ ¬ runs B r (y,x) ∧
    step B r (x,y) = (x+y,x) ∧ step B r (y,x) = (x+y,x) ∧
    step B r (x,y) ≠ leftOnly B (x,y) := by
  have on : runs B r (x,y) := ⟨h,hy⟩
  have off : ¬ runs B r (y,x) := fun k => zero_ne_one (k.2.symm.trans hx)
  have u : step B r (x,y) = (x+y,x) := by
    unfold step
    rw [ite_eq_left on,(freshStep a h).1]
    unfold selectPlan
    exact ite_eq_right (show ¬ B y r = B x r by rw [hy,hx]; exact zero_ne_one)
  refine ⟨on,off,u,?_,?_⟩
  · unfold step
    rw [ite_eq_right off]
    change (turn B x y,x) = _
    rw [hit ((Otherness.Return.symm a y x).trans h),add_comm y x]
  · rw [u]
    intro eq
    exact (edge_nonzero a h).2.2 (congrArg Prod.snd eq)

theorem noDecoder (a : B.IsAlt) {x y r : V} (h : B x y = 1)
    (hx : B x r = 1) (hy : B y r = 0) :
    ¬ recover (runs B r) (step B r) := by
  obtain ⟨on,off,u,v,_⟩ := collision a h hx hy
  rintro ⟨read,spec⟩
  have yes := (spec (x,y)).mpr on
  rw [u,←v] at yes
  exact off ((spec (y,x)).mp yes)

theorem noMore (a : B.IsAlt) {x y r : V} (h : B x y = 1)
    (hx : B x r = 1) :
    ¬ runs B r (x+y,x) ∧ step B r (x+y,x) = (y,x) := by
  have off : ¬ runs B r (x+y,x) := fun k => zero_ne_one (k.2.symm.trans hx)
  refine ⟨off,?_⟩
  unfold step
  rw [ite_eq_right off]
  change (turn B x (x+y),x) = _
  rw [hit (freshStep a h).2,add_comm x y,add_assoc,double,add_zero]

section History
variable {H S : Type} {now : H → S} {past : H → Prop}

def remembers (now : H → S) (past : H → Prop) :=
  ∃ read : S → Prop, ∀ h, read (now h) ↔ past h

theorem criterion :
    remembers now past ↔ ∀ h k, now h = now k → past h → past k := by
  constructor
  · rintro ⟨read,spec⟩ h k eq ph
    exact (spec k).mp (eq ▸ (spec h).mpr ph : read (now k))
  · intro sep
    refine ⟨fun s => ∃ h, now h = s ∧ past h, fun k => ⟨?_,fun pk => ⟨k,rfl,pk⟩⟩⟩
    rintro ⟨h,eq,ph⟩
    exact sep h k eq ph

/-- Every silent endpoint is also possible with no past simulation. -/
theorem protection {capable : S → Prop}
    (foil : ∀ s, ¬ capable s → ∃ k, now k = s ∧ ¬ past k)
    (mem : remembers now past) (h : H) (ph : past h) : capable (now h) := by
  by_contra lost
  obtain ⟨k,eq,skip⟩ := foil _ lost
  exact skip (criterion.mp mem h k eq.symm ph)

/-- A fixed total quota and exact future count suffice without a dedicated log. -/
theorem quota (old : H → ℕ) (future : S → ℕ) (n : ℕ)
    (total : ∀ h, old h + future (now h) = n) :
    ∃ read : S → ℕ, ∀ h, read (now h) = old h := by
  refine ⟨fun s => n - future s,fun h => ?_⟩
  exact Nat.sub_eq_of_eq_add (total h).symm

end History
#print axioms continuousCapacity
#print axioms effective
#print axioms collision
#print axioms noDecoder
#print axioms noMore
#print axioms criterion
#print axioms protection
#print axioms quota
end Simulation
