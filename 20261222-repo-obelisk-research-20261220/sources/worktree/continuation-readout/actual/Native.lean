import Obelisk.Recovery
namespace Native
set_option autoImplicit false

abbrev Rec {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

abbrev V := Fin 3
abbrev G := V → V → Bool
abbrev Move := V × V
def vs : List V := [0,1,2]
def triangle (a b : V) := a != b
def path (c a b : V) := (a != b) && (a == c || b == c)
def turn (g : G) (p : Move) (x y : V) :=
  if x = y then false else if x = p.2 then g x y ^^ g p.1 y
  else if y = p.2 then g x y ^^ g p.1 x else g x y
def legal (g : G) (p : Move) := g p.1 p.2
def menu (g : G) := (vs.flatMap fun x => vs.map fun y => (x,y)).filter (legal g)
def full (g : G) := vs.all fun i => vs.all fun j => g i j == triangle i j
def summary (g : G) :=
  let a := (menu g).map fun p => full (turn g p)
  (a.count true,a.count false)
theorem shapeRules :
    (∀ a b : V, a ≠ b → ∀ x y, turn triangle (a,b) x y = path a x y) ∧
    (∀ c a b : V, path c a b = true → ∀ x y,
        turn (path c) (a,b) x y = if a = c then triangle x y else path c x y) := by
  decide +kernel
theorem counts : summary triangle = (0,6) ∧ ∀ c, summary (path c) = (2,2) := by
  decide +kernel

-- Same rooted possibility language, two possible actual first moves.
-- A center acting closes the triangle. A leaf acting leaves the table unchanged.
def words (g : G) : List Move → Bool
  | [] => true
  | p::w => legal g p && words (turn g p) w
def choice (b : Bool) : Move := if b then (0,1) else (1,0)
def after (b : Bool) := turn (path 0) (choice b)
theorem legalBoth : ∀ b, legal (path 0) (choice b) = true ∧ full (after b) = b := by
  decide +kernel

-- The reading can use the entire language of arbitrary-length continuations.
-- At each step even the function applied next can depend on its previous result.
def compute {S : Type} (start : G → S)
    (step : Nat → (List Move → Bool) → S → S) (g : G) : Nat → S
  | 0 => start g
  | n+1 => step n (words g) (compute start step g n)

theorem gap {S Z : Type} (start : G → S)
    (step : Nat → (List Move → Bool) → S → S) (extract : (Nat → S) → Z) :
    let read := fun _ : Bool => extract (compute start step (path 0))
    let target := fun b => full (after b)
    (¬ Rec read target) ∧ ∀ (T : Type) (mark : Bool → T),
      Rec (fun b => (read b,mark b)) target ↔ mark false ≠ mark true := by
  intro read target
  have ne : target false ≠ target true := by decide +kernel
  constructor
  · intro h
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true rfl)
  intro T mark
  constructor
  · intro h k
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true (Prod.ext rfl k))
  · intro k
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    have m : mark x = mark y := (Prod.mk.inj e).2
    cases x <;> cases y
    · rfl
    · exact (k m).elim
    · exact (k m.symm).elim
    · rfl

-- Actualizing an exhaustive Boolean question, when consistent with
-- distinguishing an answer from its opposite, requires a point on a finite set.
variable {A : Type}
def hit [DecidableEq A] (x y : A) := decide (y = x)
def join (p q : A → Bool) := fun x => p x || q x
def unionQ [DecidableEq A] : List A → A → Bool
  | [] => fun _ => false
  | x::xs => join (hit x) (unionQ xs)

theorem point [DecidableEq A] (l : List A) (all : ∀ x, x ∈ l)
    (answer : (A → Bool) → Bool)
    (empty : answer (fun _ => false) = false)
    (total : answer (fun _ => true) = true)
    (un : ∀ p q, answer (join p q) = (answer p || answer q))
    (neg : ∀ p, answer (fun x => !(p x)) = !(answer p)) :
    ∃ a, (∀ p, answer p = p a) ∧ ∀ b, (∀ p, answer p = p b) → b = a := by
  have mem (xs : List A) (x : A) : unionQ xs x = true ↔ x ∈ xs := by
    induction xs with
    | nil => simp [unionQ]
    | cons y ys ih => simp [unionQ,join,hit,ih]
  have eq : unionQ l = fun _ => true := funext fun x => (mem l x).mpr (all x)
  have someHit (xs : List A) (ok : answer (unionQ xs) = true) :
      ∃ a, answer (hit a) = true := by
    induction xs with
    | nil => rw [unionQ,empty] at ok; contradiction
    | cons x xs ih =>
      rw [unionQ,un,Bool.or_eq_true] at ok
      exact ok.elim (fun h => ⟨x,h⟩) ih
  obtain ⟨a,h⟩ := someHit l (eq.symm ▸ total)
  have yes (p : A → Bool) (e : p a = true) : answer p = true := by
    have same : join p (hit a) = p := by
      funext y
      by_cases k : y = a
      · subst y; simp [join,hit,e]
      · simp [join,hit,k]
    have u := un p (hit a)
    rwa [same,h,Bool.or_true] at u
  refine ⟨a,?_,?_⟩
  · intro p
    cases e : p a with
    | true => exact yes p e
    | false =>
      have f := yes (fun y => !(p y)) (by simp [e])
      simpa [neg] using f
  · intro b k
    have w := k (hit a)
    simpa [h,hit] using w.symm

-- Possibility reports correspond to sets of alternatives.
theorem support [DecidableEq A] (l : List A) (all : ∀ x, x ∈ l)
    (answer : (A → Bool) → Bool) (empty : answer (fun _ => false) = false)
    (un : ∀ p q, answer (join p q) = (answer p || answer q)) (p : A → Bool) :
    answer p = true ↔ ∃ a, answer (hit a) = true ∧ p a = true := by
  have mem (xs : List A) (x : A) : unionQ xs x = true ↔ x ∈ xs := by
    induction xs with
    | nil => simp [unionQ]
    | cons y ys ih => simp [unionQ,join,hit,ih]
  have eq : unionQ (l.filter p) = p := by
    funext x
    apply Bool.eq_iff_iff.mpr
    simp [mem,all]
  have aux (xs : List A) : answer (unionQ xs) = true ↔ ∃ x ∈ xs, answer (hit x) = true := by
    induction xs with
    | nil => simp [unionQ,empty]
    | cons y ys ih => simp [unionQ,un,ih]
  have u := aux (l.filter p)
  rw [eq] at u
  simpa only [List.mem_filter,all,true_and,and_comm] using u

-- The unpointed report for two live outcomes accepts both singleton tests.
-- Swapping the alternatives cannot preserve a settled report.
theorem noFixed (answer : (Bool → Bool) → Bool)
    (neg : ∀ p, answer (fun x => !(p x)) = !(answer p)) :
    ¬ (∀ p, answer (fun x => p (!x)) = answer p) := by
  intro fixed
  have w : (!(answer id)) = answer id := (neg id).symm.trans (fixed id)
  cases h : answer id <;> simp [h] at w

#print axioms support
#print axioms noFixed
#print axioms shapeRules
#print axioms counts
#print axioms point
#print axioms gap
end Native
