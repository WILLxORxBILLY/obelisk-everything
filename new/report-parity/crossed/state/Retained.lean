import State

/-! Two evaluations using the actual State.Can, State.Adds and State.SameState
from the framework. Only positive comparisons contribute acts. An active
product computed to supply an actor on the right is kept as well. -/
namespace Retained
open State Bit
set_option autoImplicit false
variable {V σ : Type} {add : V → V → V} {B : V → V → Bool}
  {here : σ → Prop} {act : (V → σ) → V × V → V → σ}
  (R : Rules add B) (ad : Adds here add act)

def step (B : V → V → Bool) (x y : V) : List (V × V) :=
  if B x y then [(x,y)] else []

def left (add : V → V → V) (B : V → V → Bool) (x y a : V) :=
  step B x y ++ step B (turn add B y x) a

def right (add : V → V → V) (B : V → V → Bool) (x y a : V) :=
  step B x a ++ (step B y a ++ step B (turn add B a x) (turn add B a y))

def Ready (P : V → Prop) (B : V → V → Bool) (x y a : V) :=
  P x ∧ P y ∧ P a ∧ B x y = true

def Local (P : V → Prop) (add : V → V → V) (B : V → V → Bool) :=
  ∀ x y a, Ready P B x y a → B y a = true → x ≠ a → P (add y a)

def Test (here : σ → Prop) (act : (V → σ) → V × V → V → σ)
    (add : V → V → V) (B : V → V → Bool) (s : V → σ) (guard : V → V → Prop) :=
  ∀ x y a, Ready (Seen here s) B x y a → guard y a →
    SameState here B act (go act s (left add B x y a)) (go act s (right add B x y a))

include R ad in
theorem one {s : V → σ} {x y : V} (hx : here (s x)) (_hy : here (s y)) (w : V) :
    here (go act s (step B x y) w) ↔ here (s w) ∨ w = turn add B y x := by
  unfold step turn
  rw [R.sym y x]
  cases h : B x y with
  | true => exact ad s (x,y) w
  | false =>
    change here (s w) ↔ here (s w) ∨ w = x
    exact ⟨Or.inl,fun e => e.elim id (fun eq => eq.symm ▸ hx)⟩

theorem scheduled {s : V → σ} {x y : V} (hx : here (s x)) (hy : here (s y))
    (t : List (V × V)) (later : Can here B act (go act s (step B x y)) t) :
    Can here B act s (step B x y ++ t) := by
  cases e : B x y <;> simp only [step,e] at later ⊢
  · exact later
  · exact ⟨⟨hx,hy,e⟩,later⟩

theorem app (s : V → σ) (p q : List (V × V)) :
    go act s (p ++ q) = go act (go act s p) q := List.foldl_append _ _ _ _

include R ad in
theorem valid {s : V → σ} {x y a : V} (ready : Ready (Seen here s) B x y a) :
    Can here B act s (left add B x y a) ∧ Can here B act s (right add B x y a) := by
  obtain ⟨hx,hy,ha,_⟩ := ready
  constructor
  · apply scheduled hx hy
    have m := (one R ad hx hy (turn add B y x)).mpr (.inr rfl)
    have n := (one R ad hx hy a).mpr (.inl ha)
    have e := scheduled (B := B) (act := act) m n [] (by exact trivial)
    simpa only [List.append_nil] using e
  · apply scheduled hx ha
    have h := (one R ad hx ha y).mpr (.inl hy)
    have k := (one R ad hx ha a).mpr (.inl ha)
    apply scheduled h k
    have u := (one R ad hx ha (turn add B a x)).mpr (.inr rfl)
    have m := (one R ad h k _).mpr (.inl u)
    have n := (one R ad h k (turn add B a y)).mpr (.inr rfl)
    have e := scheduled (B := B) (act := act) m n [] (by exact trivial)
    simpa only [List.append_nil] using e

include R in
theorem crossing (x y a : V) (p : B x y = true) :
    turn add B (turn add B a y) (turn add B a x) = turn add B a (turn add B y x) := by
  rw [turn_on ((turn_keeps R a y x).trans ((R.sym _ _).trans p)),
      turn_on ((R.sym y x).trans p)]
  unfold turn
  rw [R.addR]
  cases u : B a x <;> cases v : B a y <;> simp only [Bool.false_xor,Bool.xor_false,
    Bool.xor_self,if_true,if_false,Bool.false_eq_true]
  · rw [R.assoc]
  · rw [R.assoc,R.comm a y,R.assoc]
  · rw [R.assoc,R.comm a (add y a),R.back]

include R ad in
theorem iff_sets {s : V → σ} {x y a : V} (ready : Ready (Seen here s) B x y a) :
    SameState here B act (go act s (left add B x y a)) (go act s (right add B x y a)) ↔
      ∀ w, ((here (s w) ∨ w = turn add B y x) ∨ w = turn add B a (turn add B y x) ↔
        ((here (s w) ∨ w = turn add B a x) ∨ w = turn add B a y) ∨
          w = turn add B a (turn add B y x)) := by
  obtain ⟨hx,hy,ha,p⟩ := ready
  have m := (one R ad hx hy (turn add B y x)).mpr (.inr rfl)
  have n := (one R ad hx hy a).mpr (.inl ha)
  have h := (one R ad hx ha y).mpr (.inl hy)
  have k := (one R ad hx ha a).mpr (.inl ha)
  have u := (one R ad hx ha (turn add B a x)).mpr (.inr rfl)
  have i := (one R ad h k _).mpr (.inl u)
  have j := (one R ad h k (turn add B a y)).mpr (.inr rfl)
  rw [state_is_which _ _ ad,funext_iff]
  unfold Seen left right
  simp only [app,one R ad m n,one R ad i j,one R ad hx hy,one R ad h k,one R ad hx ha,
    crossing R x y a p,eq_iff_iff]

include R ad in
theorem necessary {s : V → σ}
    (h : Test here act add B s (fun y a => B y a = true)) : Local (Seen here s) add B := by
  intro x y a r v ne
  have test := (iff_sets R ad r).mp (h x y a r v) (turn add B a y)
  have p := (R.sym y x).trans r.2.2.2
  have nc : turn add B a y ≠ turn add B a (turn add B y x) := by
    intro e
    have e' := congrArg (turn add B a) e
    rw [turn_twice R,turn_twice R] at e'
    have q := congrArg (B y) e'
    rw [R.silent,turn_on p,R.addR,p,R.silent] at q
    contradiction
  have nm : turn add B a y ≠ turn add B y x := by
    intro e
    rw [turn_on ((R.sym a y).trans v),R.comm y a,← turn_on (add := add) v] at e
    apply ne
    rw [← turn_twice R y x,← e,turn_twice R]
  have got := ((test.mpr (.inl (.inr rfl))).resolve_right nc).resolve_right nm
  rw [turn_on ((R.sym a y).trans v)] at got
  exact got

include R ad in
theorem sufficient {s : V → σ} (h : Local (Seen here s) add B) :
    Test here act add B s (fun _ _ => True) := by
  intro x y a r _
  apply (iff_sets R ad r).mpr
  obtain ⟨hx,hy,ha,p⟩ := r
  have py := (R.sym y x).trans p
  unfold Seen at hx hy ha
  intro w
  by_cases ax : a = x
  · subst a
    rw [turn_off (R.silent x),turn_on py,turn_on p,R.comm y x]
    have inc : w = x → here (s w) := fun e => e.symm ▸ hx
    exact ⟨fun a => a.imp (fun b => b.imp_left Or.inl) id,
      fun a => a.imp (fun b => b.imp_left (fun c => c.elim id inc)) id⟩
  by_cases ay : a = y
  · subst a
    rw [turn_off (R.silent y)]
    have inc : w = y → here (s w) := fun e => e.symm ▸ hy
    exact ⟨fun a => a.imp Or.inl id,
      fun a => a.imp (fun b => b.elim id (fun c => Or.inl (inc c))) id⟩
  have rx : here (s (turn add B a x)) := by
    cases e : B x a with
    | false => rw [turn_off ((R.sym a x).trans e)]; exact hx
    | true =>
      rw [turn_on ((R.sym a x).trans e)]
      exact h y x a ⟨hy,hx,ha,py⟩ e (Ne.symm ay)
  have ry : here (s (turn add B a y)) := by
    cases e : B y a with
    | false => rw [turn_off ((R.sym a y).trans e)]; exact hy
    | true =>
      rw [turn_on ((R.sym a y).trans e)]
      exact h x y a ⟨hx,hy,ha,p⟩ e (Ne.symm ax)
  have mid : here (s (turn add B y x)) ∨ turn add B y x = turn add B a (turn add B y x) := by
    cases e : B a x with
    | true =>
      rw [turn_on py]
      exact .inl (h a x y ⟨ha,hx,hy,e⟩ p ay)
    | false =>
      cases f : B a y with
      | true =>
        rw [turn_on py,R.comm x y]
        exact .inl (h a y x ⟨ha,hy,hx,f⟩ py ax)
      | false =>
        exact .inr (turn_off (add := add) (by rw [turn_on py,R.addR,e,f]; rfl)).symm
  constructor
  · rintro ((old|eq)|last)
    · exact .inl (.inl (.inl old))
    · subst w
      exact mid.imp (fun b => .inl (.inl b)) id
    · exact .inr last
  · rintro (((old|eq)|eq)|last)
    · exact .inl (.inl old)
    · subst w; exact .inl (.inl rx)
    · subst w; exact .inl (.inl ry)
    · exact .inr last

include R ad in
theorem exact_test (s : V → σ) :
    (Test here act add B s (fun _ _ => True) ↔ Local (Seen here s) add B) ∧
    (Test here act add B s (fun y a => B y a = true) ↔ Local (Seen here s) add B) := by
  have all_to_active : Test here act add B s (fun _ _ => True) →
      Test here act add B s (fun y a => B y a = true) :=
    fun t x y a h _ => t x y a h trivial
  exact ⟨⟨fun t => necessary R ad (all_to_active t),sufficient R ad⟩,
    ⟨necessary R ad,fun l => all_to_active (sufficient R ad l)⟩⟩

#print axioms one
#print axioms scheduled
#print axioms valid
#print axioms crossing
#print axioms iff_sets
#print axioms necessary
#print axioms sufficient
#print axioms exact_test
end Retained
