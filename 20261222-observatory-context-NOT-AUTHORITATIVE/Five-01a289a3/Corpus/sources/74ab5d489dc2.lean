import Visibility

namespace Intermediate
open Obelisk Obelisk.One
variable {P : Type} {H : Op P}

theorem active (h : Axiom H) (room : Room P) (u b x : P) :
    s H u b x ≠ x ↔ u ≠ b ∧ u ≠ x ∧ b ≠ x := by
  by_cases ub : u = b
  · subst b
    simp [s]
  rw [ne_eq, ((axiom_iff H).mp h).fixed room u b ub x]
  grind

inductive Word where
  | port : Fin 4 → Word
  | op : Word → Word → Word → Word

abbrev Cell (P : Type) := Fin 4 → P

noncomputable def eval (H : Op P) (c : Cell P) : Word → P
  | .port i => c i
  | .op a b x => s H (eval H c a) (eval H c b) (eval H c x)

def diagram (H : Op P) (c : Cell P) (w v : Word) : Prop := eval H c w = eval H c v

theorem equivariant (h : Axiom H) (u y : P) (c : Cell P) (w : Word) :
    eval H (s H u y ∘ c) w = s H u y (eval H c w) := by
  induction w with
  | port => rfl
  | op a b x ia ib ix =>
    simp only [eval,ia,ib,ix]
    exact (((axiom_iff H).mp h).carry _ _ _ _ _).symm

theorem invariant (h : Axiom H) (u y : P) (c : Cell P) :
    diagram H (s H u y ∘ c) = diagram H c := by
  funext w v
  apply propext
  unfold diagram
  rw [equivariant h,equivariant h]
  exact (Function.LeftInverse.injective (show Function.LeftInverse (s H u y) (s H u y)
    from ((axiom_iff H).mp h).twice u y)).eq_iff

noncomputable def cell (H : Op P) (u b x : P) : Cell P :=
  ![u,b,x,s H u b x]

noncomputable def control (H : Op P) (u b y : P) (bit : Bool) :=
  if bit then s H u y b else b

noncomputable def localRead (H : Op P) (u b x : P) (bit : Bool) :=
  let y := s H u b x
  (diagram H (cell H u b x), diagram H (cell H u (control H u b y bit) y))

def returns (H : Op P) (u b x : P) (bit : Bool) : Prop :=
  let y := s H u b x
  s H u (control H u b y bit) y = x

variable {u b x : P}

theorem same (h : Axiom H) (room : Room P) (u b x : P) :
    localRead H u b x true = localRead H u b x false := by
  let y := s H u b x
  have k := (axiom_iff H).mp h
  have fu : s H u y u = u := by
    by_cases e : u = y
    · rw [← e]; simp [s]
    exact k.anchor room u y e
  have fy : s H u y y = y := by
    by_cases e : u = y
    · rw [e]; simp [s]
    exact (k.sym u y y).trans (k.anchor room y u (Ne.symm e))
  have eq : cell H u (s H u y b) y = s H u y ∘ cell H u b y := by
    funext i
    fin_cases i
    · exact fu.symm
    · rfl
    · exact fy.symm
    · change s H u (s H u y b) y = s H u y (s H u b y)
      rw [k.carry u y u b y,fu,fy]
  change (_,diagram H (cell H u (s H u y b) y)) = (_,diagram H (cell H u b y))
  rw [eq,invariant h]

theorem outcome (h : Axiom H) (room : Room P) (ub : u ≠ b) (ux : u ≠ x)
    (bx : b ≠ x) (bit : Bool) : returns H u b x bit ↔ bit = false := by
  have k := (axiom_iff H).mp h
  let y := s H u b x
  have inj : Function.Injective (s H u b) :=
    Function.LeftInverse.injective (show Function.LeftInverse (s H u b) (s H u b)
      from k.twice u b)
  have uy : u ≠ y := fun e => ux (inj ((k.anchor room u b ub).trans e))
  have by' : b ≠ y := fun e => bx (inj (((k.sym u b b).trans
    (k.anchor room b u ub.symm)).trans e))
  have cne : s H u y b ≠ b := (active h room _ _ _).mpr ⟨uy,ub,by'.symm⟩
  have uc : u ≠ s H u y b := by
    intro e
    have t := congrArg (s H u y) e
    rw [k.twice,k.anchor room u y uy] at t
    exact ub t
  cases bit with
  | false => exact iff_of_true (k.twice u b x) rfl
  | true =>
    change s H u (s H u y b) (s H u b x) = x ↔ true = false
    rw [k.contact uc ub (.inl rfl) (.inl rfl)]
    simp [cne,Ne.symm ux]

theorem collision (h : Axiom H) (room : Room P) (ub : u ≠ b) (ux : u ≠ x)
    (bx : b ≠ x) : ¬ Visibility.Rec (localRead H u b x) (returns H u b x) := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro f
  have e := f true false (same h room u b x)
  have t := (outcome h room ub ux bx true).mp
    (e.symm ▸ (outcome h room ub ux bx false).mpr rfl)
  contradiction

theorem minimum {R : Type} (h : Axiom H) (room : Room P) (ub : u ≠ b) (ux : u ≠ x)
    (bx : b ≠ x) (repair : Bool → R) :
    Visibility.Rec (fun i => (localRead H u b x i, repair i)) (returns H u b x) ↔
    repair true ≠ repair false := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f e
    have bad := f true false (Prod.ext (same h room u b x) e)
    have t := (outcome h room ub ux bx true).mp
      (bad.symm ▸ (outcome h room ub ux bx false).mpr rfl)
    contradiction
  · intro ne i j eq
    have r : repair i = repair j := congrArg Prod.snd eq
    cases i <;> cases j <;> grind

def bridge (H : Op P) (u b x : P) (i : Bool) : Prop :=
  control H u b (s H u b x) i = b

theorem repaired (h : Axiom H) (ub : u ≠ b) (ux : u ≠ x)
    (iAway : ∀ i, u ≠ control H u b (s H u b x) i) :
    Visibility.Rec (fun i => (localRead H u b x i, bridge H u b x i))
      (returns H u b x) := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  have test (i : Bool) : returns H u b x i = bridge H u b x i :=
    propext (Contact.returns h (iAway i) ub ux)
  intro i j e
  rw [test,test]
  exact congrArg Prod.snd e

#print axioms repaired
#print axioms active
#print axioms same
#print axioms outcome
#print axioms collision
#print axioms minimum
end Intermediate

namespace Intermediate
open Obelisk

/-- n freely signed steps after a fixed first step. -/
abbrev Path (n : Nat) := {w : List Bool // w.length = n}
def plus {n : Nat} (p : Path n) := p.val.count true
def sample (n : Nat) (k : Fin (n+1)) : Path n :=
  ⟨List.replicate k.val true ++ List.replicate (n-k.val) false, by
    simp only [List.length_append,List.length_replicate]
    omega⟩
theorem sampleCount (n : Nat) (k : Fin (n+1)) :
    plus (sample n k) = k.val := by
  simp [plus,sample,List.count_replicate]

/-- The local read may be arbitrarily large, but is constant on this family. -/
theorem pathLower {n : Nat} {Y R : Type} (read : Path n → Y)
    (uniform : ∀ p q, read p = read q) (repair : Path n → R)
    (ok : Visibility.Rec (fun p => (read p,repair p)) plus) :
    Function.Injective (fun k => repair (sample n k)) := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres] at ok
  intro i j eq
  have e := ok (sample n i) (sample n j) (Prod.ext (uniform _ _) eq)
  rw [sampleCount,sampleCount] at e
  exact Fin.ext e

def counter {n : Nat} (p : Path n) : Fin (n+1) :=
  ⟨plus p, by
    have e := List.count_le_length (a := true) (l := p.val)
    unfold plus
    have t := p.property
    omega⟩

theorem pathUpper {n : Nat} {Y : Type} (read : Path n → Y) :
    Visibility.Rec (fun p => (read p,counter p)) plus := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro i j eq
  exact congrArg (fun t : Y × Fin (n+1) => t.2.val) eq

#print axioms pathLower
#print axioms pathUpper
end Intermediate
