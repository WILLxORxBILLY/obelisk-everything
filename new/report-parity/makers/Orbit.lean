import Triad

/-!
Words of right turns on the six states. The first list entry acts first.
Words are mathematical possibilities. No mechanism for choosing one is used.
-/
namespace Triad.Orbit
open M
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

local instance forallProd {α β : Type} {p : α × β → Prop}
    [Decidable (∀ a b, p (a,b))] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h ⟨a,b⟩ => h a b, fun h a b => h (a,b)⟩

def run (t : Table) : List V → V → V
  | [], x => x
  | c :: cs, x => run t cs (R t c x)
abbrev Global (t : Table) (w : List V) := ∀ x, run t w x = flip x

theorem acts_first (t : Table) (u v : List V) (x : V) :
    run t (u ++ v) x = run t v (run t u x) := by
  induction u generalizing x with
  | nil => rfl
  | cons c cs ih => exact ih (R t c x)

theorem reversible (t : Table) (w : List V) :
    Function.Injective (run t w) ∧ ∀ y, ∃ x, run t w x = y := by
  induction w with
  | nil => exact ⟨fun _ _ h => h,fun y => ⟨y,rfl⟩⟩
  | cons c w ih =>
    constructor
    · intro x y h
      have eq : R t c x = R t c y := ih.1 h
      rw [← (turns_reversible t c x).1,eq,(turns_reversible t c y).1]
    · intro y
      obtain ⟨x,h⟩ := ih.2 y
      exact ⟨undoR t c x,by rw [run,(turns_reversible t c x).2.1,h]⟩

theorem run_flip (t : Table) (w : List V) (x : V) : run t w (flip x) = flip (run t w x) := by
  induction w generalizing x with
  | nil => rfl
  | cons c cs ih =>
    rw [run, (show ∀ u a b, R u a (flip b) = flip (R u a b) by decide +kernel) t c x,ih,run]

theorem run_active (t : Table) (w : List V) (x y : V) :
    Active (run t w x) (run t w y) ↔ Active x y := by
  induction w generalizing x y with
  | nil => rfl
  | cons c cs ih => exact (ih _ _).trans (preserves_activity t c x y)

theorem run_transport {t : Table} (u : Uniform t) (w : List V) (x y : V) (a : Active x y) :
    run t w (mul t x y) = mul t (run t w x) (run t w y) := by
  induction w generalizing x y with
  | nil => rfl
  | cons c cs ih =>
    rw [run,(uniform_iff_transports t).mp u c x y a]
    exact ih _ _ ((preserves_activity t c x y).mpr a)

theorem flip_fails : ∀ t, flip (mul t x0 y0) ≠ mul t (flip x0) (flip y0) := by decide +kernel

theorem no_global {t : Table} (u : Uniform t) (w : List V) : ¬ Global t w := by
  intro h
  have e := run_transport u w x0 y0 (by decide)
  rw [h,h,h] at e
  exact flip_fails t e

/-- One explicit four-letter word for each nonuniform row. -/
def witness : Table → List V
  | (false,false,true) | (true,false,false) => [x0,y0,flip x0,flip z0]
  | (false,true,true) | (true,false,true) => [x0,y0,z0,flip y0]
  | (true,true,false) => [x0,y0,flip x0,z0]
  | (false,true,false) => [x0,y0,flip z0,flip y0]
  | _ => []

theorem word_works : ∀ t, ¬ Uniform t → (witness t).length = 4 ∧ Global t (witness t) :=
  by unfold Global; decide +kernel

theorem reachable_iff (t : Table) : (∃ w, Global t w) ↔ ¬ Uniform t := by
  constructor
  · rintro ⟨w,h⟩ u
    exact no_global u w h
  · intro n
    exact ⟨_,(word_works t n).2⟩

theorem shortest (t : Table) (w : List V) (h : Global t w) : 4 ≤ w.length := by
  match w with
  | [] => exact False.elim ((show ∀ r, ¬ Global r [] by unfold Global; decide +kernel) t h)
  | [a] => exact False.elim ((show ∀ r i, ¬ Global r [i] by unfold Global; decide +kernel) t a h)
  | [a,b] => exact False.elim ((show ∀ r i j, ¬ Global r [i,j] by unfold Global; decide +kernel) t a b h)
  | [a,b,c] => exact False.elim ((show ∀ r i j k, ¬ Global r [i,j,k] by unfold Global; decide +kernel) t a b c h)
  | _::_::_::_::_ => simp

-- Three images determine the entire permutation because the action commutes with flip.
abbrev Code := V × V × V
def code (t : Table) (w : List V) : Code := (run t w x0,run t w y0,run t w z0)

theorem same_action (t : Table) (u v : List V) :
    code t u = code t v ↔ ∀ x, run t u x = run t v x := by
  constructor
  · intro h
    obtain ⟨hx,h'⟩ := Prod.mk.inj h
    obtain ⟨hy,hz⟩ := Prod.mk.inj h'
    intro x
    have all : ∀ y : V, y = x0 ∨ y = y0 ∨ y = z0 ∨ y = flip x0 ∨ y = flip y0 ∨ y = flip z0 := by decide
    rcases all x with rfl|rfl|rfl|rfl|rfl|rfl
    · exact hx
    · exact hy
    · exact hz
    · rw [run_flip,run_flip,hx]
    · rw [run_flip,run_flip,hy]
    · rw [run_flip,run_flip,hz]
  · intro h
    simp only [code,h]

abbrev Allowed (t : Table) (a b c : V) := Active a b ∧ Active a c ∧ Active b c ∧
    (Uniform t → mul t a b = if t.1 then flip c else c)

theorem allowed (t : Table) (w : List V) :
    Allowed t (run t w x0) (run t w y0) (run t w z0) := by
  refine ⟨(run_active _ _ _ _).mpr (by decide),(run_active _ _ _ _).mpr (by decide),
    (run_active _ _ _ _).mpr (by decide),?_⟩
  intro u
  rw [← run_transport u w x0 y0 (by decide),
    (show ∀ r : Table, mul r x0 y0 = if r.1 then flip z0 else z0 by decide) t]
  cases t.1 <;> simp [run_flip]

-- Representatives for the six permutations of meanings, the four even
-- sign changes, and (only when available) the common flip.
def labels : List (List V) := [[],[x0],[y0],[z0],[x0,y0],[y0,x0]]
def pair (t : Table) (m : M) : List V := [(false,m),(!axisBit t m,m)]
def evenWords (t : Table) := [[],pair t X,pair t Y,pair t Z]
def reps (t : Table) : List (List V) :=
  let half := labels.flatMap fun u => (evenWords t).map fun v => u ++ v
  if Uniform t then half else half ++ half.map fun w => w ++ witness t
def codes (t : Table) : List Code := (reps t).map (code t)

theorem pair_action : ∀ t m x, run t (pair t m) x = if x.2 = m then x else flip x := by decide +kernel

theorem cardinality : ∀ t, (codes t).Nodup ∧ (codes t).length = if Uniform t then 24 else 48 :=
  by decide +kernel

theorem exhaust : ∀ t a b c, Allowed t a b c → (a,b,c) ∈ codes t := by decide +kernel

theorem exact_list (t : Table) (c : Code) : c ∈ codes t ↔ ∃ w, code t w = c := by
  constructor
  · intro h
    obtain ⟨w,_,eq⟩ := List.mem_map.mp h
    exact ⟨w,eq⟩
  · rintro ⟨w,rfl⟩
    exact exhaust _ _ _ _ (allowed t w)

end Triad.Orbit
#print axioms Triad.Orbit.acts_first
#print axioms Triad.Orbit.reversible
#print axioms Triad.Orbit.run_flip
#print axioms Triad.Orbit.run_active
#print axioms Triad.Orbit.run_transport
#print axioms Triad.Orbit.flip_fails
#print axioms Triad.Orbit.no_global
#print axioms Triad.Orbit.word_works
#print axioms Triad.Orbit.reachable_iff
#print axioms Triad.Orbit.shortest
#print axioms Triad.Orbit.same_action
#print axioms Triad.Orbit.allowed
#print axioms Triad.Orbit.pair_action
#print axioms Triad.Orbit.cardinality
#print axioms Triad.Orbit.exhaust
#print axioms Triad.Orbit.exact_list
