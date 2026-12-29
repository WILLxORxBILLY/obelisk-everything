import Retained

/-!
Use exactly the retained programs, including preparation of the second
input on the right, even when the last comparison is silent. There is
no initial restriction on the comparison of x with y.
-/
namespace Silent
open State Bit Retained
set_option autoImplicit false

variable {V σ : Type} {add : V → V → V} {B : V → V → Bool}
  {here : σ → Prop} {act : (V → σ) → V × V → V → σ}
  (R : Rules add B) (ad : Adds here add act)

def AtMostTwo (P : V → Prop) :=
  ∀ x y a, P x → P y → P a → y ≠ a → x = y ∨ x = a

def Triples (here : σ → Prop) (act : (V → σ) → V × V → V → σ)
    (add : V → V → V) (B : V → V → Bool) (s : V → σ) (guard : V → V → Prop) :=
  ∀ x y a, here (s x) → here (s y) → here (s a) → guard y a →
    SameState here B act (go act s (left add B x y a)) (go act s (right add B x y a))

include R in
theorem programs {x y : V} (p : B x y = false) (a : V) :
    left add B x y a = step B x a ∧
    right add B x y a = step B x a ++ step B y a := by
  have xy : step B x y = [] := by simp [step,p]
  have last : step B (turn add B a x) (turn add B a y) = [] := by
    simp [step,turn_keeps R,p]
  simp [left,right,xy,last,turn_off ((R.sym y x).trans p)]

include R ad in
theorem valid {s : V → σ} {x y a : V} (hx : here (s x)) (hy : here (s y)) (ha : here (s a)) :
    Can here B act s (left add B x y a) ∧ Can here B act s (right add B x y a) := by
  cases p : B x y with
  | true => exact Retained.valid R ad ⟨hx,hy,ha,p⟩
  | false =>
    rw [(programs R p a).1,(programs R p a).2]
    have h := (one R ad hx ha y).mpr (.inl hy)
    have k := (one R ad hx ha a).mpr (.inl ha)
    have first := scheduled (B := B) (act := act) hx ha [] (by exact trivial)
    have second := scheduled (B := B) (act := act) h k [] (by exact trivial)
    simp only [List.append_nil] at first second
    exact ⟨first,scheduled hx ha _ second⟩

include R ad in
/-- The prepared actor is the only possible extra meaning.
It coincides with the first result exactly when x and y coincide. -/
theorem iff_silent {s : V → σ} {x y a : V} (hx : here (s x)) (hy : here (s y))
    (ha : here (s a)) (p : B x y = false) :
    SameState here B act (go act s (left add B x y a)) (go act s (right add B x y a)) ↔
      here (s (turn add B a y)) ∨ x = y := by
  have h := (one R ad hx ha y).mpr (.inl hy)
  have k := (one R ad hx ha a).mpr (.inl ha)
  rw [(programs R p a).1,(programs R p a).2,app,state_is_which _ _ ad,funext_iff]
  unfold Seen
  simp only [eq_iff_iff,one R ad h k,one R ad hx ha]
  constructor
  · intro eq
    rcases (eq _).mpr (.inr rfl) with old | same
    · exact .inl old
    · right
      have back := congrArg (turn add B a) same
      rw [turn_twice R,turn_twice R] at back
      exact back.symm
  · intro keep w
    refine ⟨Or.inl, ?_⟩
    rintro (old | same)
    · exact old
    · subst w
      rcases keep with got | eq
      · exact .inl got
      · subst y; exact .inr rfl

include R ad in
theorem necessary {s : V → σ} (ok : Triples here act add B s (fun y a => B y a = true)) :
    Closed add B (Seen here s) ∨ AtMostTwo (Seen here s) := by
  by_cases small : AtMostTwo (Seen here s)
  · exact .inr small
  left
  intro y a hy ha v
  have third : ∃ x, here (s x) ∧ x ≠ y ∧ x ≠ a := by
    apply Classical.byContradiction
    intro none
    apply small
    have pair (x : V) (hx : here (s x)) : x = y ∨ x = a := by
      by_cases xy : x = y
      · exact .inl xy
      by_cases xa : x = a
      · exact .inr xa
      exact (none ⟨x,hx,xy,xa⟩).elim
    intro u i j hu hi hj ne
    rcases pair i hi with rfl | rfl <;> rcases pair j hj with rfl | rfl
    · exact (ne rfl).elim
    · exact pair u hu
    · exact (pair u hu).symm
    · exact (ne rfl).elim
  obtain ⟨x,hx,xy,xa⟩ := third
  cases p : B x y with
  | true =>
    have test : Test here act add B s (fun y a => B y a = true) :=
      fun i j k r g => ok i j k r.1 r.2.1 r.2.2.1 g
    exact Retained.necessary R ad test x y a ⟨hx,hy,ha,p⟩ v xa
  | false =>
    have got := ((iff_silent R ad hx hy ha p).mp (ok x y a hx hy ha v)).resolve_right xy
    rw [turn_on ((R.sym a y).trans v)] at got
    exact got

include R ad in
theorem sufficient {s : V → σ}
    (h : Closed add B (Seen here s) ∨ AtMostTwo (Seen here s)) :
    Triples here act add B s (fun _ _ => True) := by
  have localTest : Local (Seen here s) add B := by
    intro x y a r v ne
    rcases h with closed | small
    · exact closed _ _ r.2.1 r.2.2.1 v
    obtain ⟨hx,hy,ha,p⟩ := r
    have ya : y ≠ a := by
      rintro rfl
      rw [R.silent] at v
      contradiction
    have xy := (small x y a hx hy ha ya).resolve_right ne
    subst x
    rw [R.silent] at p
    contradiction
  intro x y a hx hy ha _
  cases p : B x y with
  | true => exact Retained.sufficient R ad localTest x y a ⟨hx,hy,ha,p⟩ trivial
  | false =>
    apply (iff_silent R ad hx hy ha p).mpr
    rcases h with closed | small
    · exact .inl (turn_stays closed R ha hy)
    cases v : B a y with
    | false => rw [turn_off v]; exact .inl hy
    | true =>
      have ya : y ≠ a := by
        rintro rfl
        rw [R.silent] at v
        contradiction
      have xa : x ≠ a := by
        rintro rfl
        rw [p] at v
        contradiction
      exact .inr ((small x y a hx hy ha ya).resolve_right xa)

include R ad in
theorem exact_test (s : V → σ) :
    (Triples here act add B s (fun _ _ => True) ↔
      Closed add B (Seen here s) ∨ AtMostTwo (Seen here s)) ∧
    (Triples here act add B s (fun y a => B y a = true) ↔
      Closed add B (Seen here s) ∨ AtMostTwo (Seen here s)) := by
  have restrict : Triples here act add B s (fun _ _ => True) →
      Triples here act add B s (fun y a => B y a = true) :=
    fun t x y a hx hy ha _ => t x y a hx hy ha trivial
  exact ⟨⟨fun t => necessary R ad (restrict t),sufficient R ad⟩,
    ⟨necessary R ad,fun h => restrict (sufficient R ad h)⟩⟩

#print axioms programs
#print axioms valid
#print axioms iff_silent
#print axioms necessary
#print axioms sufficient
#print axioms exact_test
end Silent
