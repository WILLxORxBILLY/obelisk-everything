import Std

namespace Excursion36

-- A current shared value determines the old value required at each touch.
-- A step has an arbitrary requested new value. Extra readers imply no change.
structure Touch (I V : Type) where
  head : I
  extra : List I
  next : V

abbrev Trace (I V : Type) := List (Touch I V)

variable {I B V : Type} [DecidableEq B] [DecidableEq V]
variable (place : I → B) (home : V)

def Touch.names (e : Touch I V) := e.head :: e.extra

def Legal (v : V) : Trace I V → Prop
  | [] => True
  | e :: w => (e.next ≠ v → e.extra = []) ∧ Legal e.next w

def write (m : B → V) (e : Touch I V) (b : B) :=
  if b = place e.head then e.next else m b

def SameRead (v : V) (m : B → V) (e : Touch I V) :=
  ∀ j ∈ e.names, m (place j) = v

def Agreement (v : V) (m : B → V) : Trace I V → Prop
  | [] => True
  | e :: w => SameRead place v m e ∧ Agreement e.next (write place m e) w

-- Empty at home, one live block away from home.
def Active (v : V) (i : I) : Option B :=
  if v = home then none else some (place i)

def Fits (a : Option B) (e : Touch I V) :=
  ∀ j ∈ e.names, ∀ b, a = some b → place j = b

def Check (a : Option B) : Trace I V → Prop
  | [] => True
  | e :: w => Fits place a e ∧ Check (Active place home e.next e.head) w

def Rep (v : V) (a : Option B) (m : B → V) : Prop :=
  match a with
  | none => v = home ∧ ∀ b, m b = home
  | some b => v ≠ home ∧ ∀ c, m c = if c = b then v else home

omit [DecidableEq V] in
theorem equivalentRead {v : V} {a : Option B} {m : B → V}
    (r : Rep home v a m) (e : Touch I V) :
    SameRead place v m e ↔ Fits place a e := by
  cases a with
  | none =>
    obtain ⟨eq,h⟩ := r
    simp [SameRead,Fits,eq,h]
  | some b =>
    obtain ⟨ne,h⟩ := r
    constructor
    · intro read j hj c eq
      have hc := Option.some.inj eq
      subst c
      have hit := read j hj
      rw [h] at hit
      by_cases t : place j = b
      · exact t
      · rw [ite_eq_right t] at hit
        exact False.elim (ne hit.symm)
    · intro ok j hj
      rw [h,ite_eq_left (ok j hj b rfl)]

theorem preserve {v : V} {a : Option B} {m : B → V} {e : Touch I V}
    (r : Rep home v a m) (ok : Fits place a e) :
    Rep home e.next (Active place home e.next e.head) (write place m e) := by
  have untouched : ∀ c, c ≠ place e.head → m c = home := by
    intro c ne
    cases a with
    | none => exact r.2 c
    | some b =>
      have h := ok e.head (by simp [Touch.names]) b rfl
      subst b
      rw [r.2,ite_eq_right ne]
  unfold Active
  by_cases h : e.next = home
  · rw [ite_eq_left h]
    refine ⟨h,?_⟩
    intro c
    unfold write
    split
    · exact h
    · exact untouched c (by assumption)
  · rw [ite_eq_right h]
    refine ⟨h,?_⟩
    intro c
    unfold write
    split
    · rfl
    · exact untouched c (by assumption)

theorem exactCheck {v : V} {a : Option B} {m : B → V}
    (r : Rep home v a m) (w : Trace I V) :
    Agreement place v m w ↔ Check place home a w := by
  induction w generalizing v a m with
  | nil => simp [Agreement,Check]
  | cons e w ih =>
    rw [Agreement,Check,equivalentRead place home r]
    constructor
    · rintro ⟨ok,yes⟩
      exact ⟨ok,(ih (preserve place home r ok)).mp yes⟩
    · rintro ⟨ok,yes⟩
      exact ⟨ok,(ih (preserve place home r ok)).mpr yes⟩

theorem launch (w : Trace I V) :
    Agreement place home (fun _ => home) w ↔ Check place home none w :=
  exactCheck place home (a := none) (v := home) (m := fun _ => home) ⟨rfl,fun _ => rfl⟩ w


-- The comparison template depends only on the shared execution.
-- No partition or actor identity is included in the edge generation.
def wires (a : Option I) (e : Touch I V) : List (I × I) :=
  match a with
  | none => []
  | some j => e.names.map (fun i => (j,i))

def links (a : Option I) : Trace I V → List (I × I)
  | [] => []
  | e :: w => wires a e ++ links (if e.next = home then none else some e.head) w

def EqualOn (E : List (I × I)) := ∀ p ∈ E, place p.1 = place p.2

omit [DecidableEq B] [DecidableEq V] in
theorem wiresOK (a : Option I) (e : Touch I V) :
    EqualOn place (wires a e) ↔ Fits place (a.map place) e := by
  cases a with
  | none => simp [wires,EqualOn,Fits]
  | some i =>
    simp [wires,EqualOn,Fits]
    exact ⟨fun h j hj => (h j hj).symm, fun h j hj => (h j hj).symm⟩

omit [DecidableEq B] [DecidableEq V] in
theorem equalAppend (E F : List (I × I)) :
    EqualOn place (E ++ F) ↔ EqualOn place E ∧ EqualOn place F := by
  constructor
  · intro h
    exact ⟨fun _ hp => h _ (List.mem_append_left _ hp),
      fun _ hp => h _ (List.mem_append_right _ hp)⟩
  · rintro ⟨he,hf⟩ p hp
    rcases List.mem_append.mp hp with g|g
    · exact he _ g
    · exact hf _ g

omit [DecidableEq B] in
theorem compile (a : Option I) (w : Trace I V) :
    Check place home (a.map place) w ↔ EqualOn place (links home a w) := by
  induction w generalizing a with
  | nil => simp [Check,links,EqualOn]
  | cons e w ih =>
    rw [Check,links,equalAppend,wiresOK,← ih]
    by_cases h : e.next = home <;> simp [h,Active]

theorem characterize (w : Trace I V) :
    Agreement place home (fun _ => home) w ↔ EqualOn place (links home none w) := by
  rw [launch]
  exact compile place home none w

-- One segment starting *after* the departure. Every step has old value
-- different from home, while the last step may return.
def Interior : Trace I V → Prop
  | [] => True
  | e :: w => (w ≠ [] → e.next ≠ home) ∧ Interior w

def AllAt (b : B) (w : Trace I V) := ∀ e ∈ w, ∀ j ∈ e.names, place j = b

omit [DecidableEq B] [DecidableEq V] in
theorem allCons (b : B) (e : Touch I V) (w : Trace I V) :
    AllAt place b (e::w) ↔ Fits place (some b) e ∧ AllAt place b w := by
  constructor
  · intro h
    refine ⟨?_,fun t ht => h t (List.mem_cons_of_mem _ ht)⟩
    intro j hj c eq
    have a := Option.some.inj eq
    subst c
    exact h e (by simp) j hj
  · rintro ⟨hf,hw⟩ t ht
    rcases List.mem_cons.mp ht with rfl|ht
    · exact fun j hj => hf j hj b rfl
    · exact hw t ht

omit [DecidableEq B] in
theorem away (b : B) (w : Trace I V) (h : Interior home w) :
    Check place home (some b) w ↔ AllAt place b w := by
  induction w with
  | nil => simp [Check,AllAt]
  | cons e w ih =>
    rw [Check,allCons]
    obtain ⟨ne,tail⟩ := h
    by_cases z : w = []
    · subst w
      simp [Check,AllAt]
    · have diff := ne z
      constructor
      · rintro ⟨fit,go⟩
        have eq := fit e.head (by simp [Touch.names]) b rfl
        rw [Active,ite_eq_right diff,eq] at go
        exact ⟨fit,(ih tail).mp go⟩
      · rintro ⟨fit,yes⟩
        have eq := fit e.head (by simp [Touch.names]) b rfl
        rw [Active,ite_eq_right diff,eq]
        exact ⟨fit,(ih tail).mpr yes⟩

theorem excursion (e : Touch I V) (w : Trace I V)
    (legal : Legal home (e::w)) (departs : e.next ≠ home) (h : Interior home w) :
    Agreement place home (fun _ => home) (e::w) ↔
      AllAt place (place e.head) (e::w) := by
  have noExtra := legal.1 departs
  rw [launch,Check,Active,ite_eq_right departs,away place home _ w h,allCons]
  simp [Fits,Touch.names,noExtra]

#print axioms equivalentRead
#print axioms preserve
#print axioms exactCheck
#print axioms launch
#print axioms compile
#print axioms characterize
#print axioms away
#print axioms excursion

end Excursion36
