import Obelisk
import Mathlib.Data.Fintype.Pigeonhole

namespace Regeneration


def Rec {X Y Z : Type} (r : X → Y) (t : X → Z) : Prop :=
  ∃ d : {v // ∃ x, r x = v} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x

/- A complete cut contains all leaves needed by the suffix, including all
   control data. Gate operations can be arbitrary functions of their inputs.
   No injectivity, inverse, scheduler, physical chart or state bound. -/
section
variable {W R B : Type} (cut : W → R)

inductive Built (cut : W → R) : {A : Type} → (W → A) → Prop where
 | source : Built cut cut
 | gate {I A : Type} {V : I → Type} (op : ((i : I) → V i) → A)
     (input : (i : I) → W → V i) (h : ∀ i, Built cut (input i)) :
     Built cut (fun x => op (fun i => input i x))

theorem forced {b : W → B} (h : Built cut b) (x y : W) (e : cut x = cut y) :
    b x = b y := by
  induction h with
  | source => exact e
  | gate op input _ ih => exact congrArg op (funext ih)

theorem cannot_regrow {b : W → B} {x y : W} (same : cut x = cut y) (d : b x ≠ b y) :
    ¬ Rec cut b ∧ ¬ Built cut b := by
  exact ⟨fun r => d ((Obelisk.recovery_iff_constant_on_fibres cut b).mp r x y same),
    fun h => d (forced cut h x y same)⟩

variable (o : W → ℕ → B)
def tail (k : ℕ) (x : W) := fun m => o x (k+m)
def eventual (x y : W) : Prop := ∃ k, ∀ n, k ≤ n → o x n = o y n
def core (x : W) := fun y => eventual o x y

theorem exact_core (x y : W) : core o x = core o y ↔ eventual o x y := by
  constructor
  · intro h
    change core o x y
    rw [h]
    exact ⟨0,fun _ _ => rfl⟩
  rintro ⟨k,h⟩
  funext z
  apply propext
  constructor
  · rintro ⟨l,g⟩
    exact ⟨max k l,fun n hn => (h n (by omega)).symm.trans (g n (by omega))⟩
  rintro ⟨l,g⟩
  exact ⟨max k l,fun n hn => (h n (by omega)).trans (g n (by omega))⟩

-- A fact recoverable however far one discards the prefix factors through core.
-- Conversely every fact of core is recoverable from every suffix.
theorem all_suffixes {T : Type} (t : W → T) :
    (∀ k, Rec (tail o k) t) ↔ Rec (core o) t := by
  constructor
  · intro r
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    obtain ⟨k,g⟩ := (exact_core o x y).mp e
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp (r k) x y
      (funext fun m => g (k+m) (by omega))
  intro r k
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp r x y
  apply (exact_core o x y).mpr
  refine ⟨k,fun n hn => ?_⟩
  have a : o x (k+(n-k)) = o y (k+(n-k)) := congrFun h (n-k)
  rwa [show k+(n-k) = n by omega] at a

theorem every_cut (k : ℕ) (c : ∀ n, k ≤ n → Built cut (fun x => o x n)) :
    Rec cut (core o) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  exact (exact_core o x y).mpr ⟨k,fun n h => forced cut (c n h) x y e⟩

theorem recurring (x y : W) :
    core o x ≠ core o y ↔ ∀ k, ∃ n, k ≤ n ∧ o x n ≠ o y n := by
  rw [ne_eq,exact_core]
  simp [eventual]

theorem erased (k : ℕ) (c : ∀ n, k ≤ n → Built cut (fun x => o x n))
    (one : ∀ x y, cut x = cut y) (x y : W) : core o x = core o y :=
  (Obelisk.recovery_iff_constant_on_fibres _ _).mp (every_cut cut o k c) x y (one x y)

-- Quoting the future is optional. Any class changing at the next step
-- was different already. The converse holds for this eventual quotient.
theorem shift (step : W → W) (law : ∀ x n, o (step x) n = o x (n+1)) (x y : W) :
    core o (step x) = core o (step y) ↔ core o x = core o y := by
  rw [exact_core,exact_core]
  constructor
  · rintro ⟨k,h⟩
    refine ⟨k+1,fun n hn => ?_⟩
    have g := h (n-1) (by omega)
    rwa [law,law,show n-1+1 = n by omega] at g
  rintro ⟨k,h⟩
  exact ⟨k,fun n hn => by rw [law,law]; exact h (n+1) (by omega)⟩
end

/- Simultaneous closed repair equations. A difference propagates backwards
   even when the supports change with the competing solutions. -/
section
variable {I A : Type} (D : I → I → Prop) (f : (i : I) → ({j // D i j} → A) → A)
def legal (x : I → A) := ∀ i, x i = f i (fun j => x j.val)
theorem parent {x y : I → A} (p : legal D f x) (q : legal D f y) (i : I) (d : x i ≠ y i) :
    ∃ j, D i j ∧ x j ≠ y j := by
  by_contra! h
  apply d
  rw [p i,q i]
  exact congrArg (f i) (funext fun j => h j j.property)

theorem chain {x y : I → A} (p : legal D f x) (q : legal D f y) (i : I) (d : x i ≠ y i) :
    ∃ path : ℕ → I, path 0 = i ∧ ∀ n, x (path n) ≠ y (path n) ∧ D (path n) (path (n+1)) := by
  let V := {j // x j ≠ y j}
  have a (v : V) : ∃ w : V, D v.val w.val := by
    obtain ⟨j,h,g⟩ := parent D f p q v.val v.property
    exact ⟨⟨j,g⟩,h⟩
  choose u hu using a
  let r : ℕ → V := Nat.rec ⟨i,d⟩ (fun _ v => u v)
  exact ⟨fun n => (r n).val,rfl,fun n => ⟨(r n).property,hu (r n)⟩⟩

theorem circuit [Fintype I] {x y : I → A} (p : legal D f x) (q : legal D f y)
    (i : I) (d : x i ≠ y i) :
    ∃ path : ℕ → I, path 0 = i ∧ (∀ n, x (path n) ≠ y (path n) ∧ D (path n) (path (n+1))) ∧
      ∃ j k, j < k ∧ k ≤ Fintype.card I ∧ path j = path k := by
  obtain ⟨r,e,h⟩ := chain D f p q i d
  let a : Fin (Fintype.card I + 1) → I := fun n => r n.val
  obtain ⟨j,k,ne,z⟩ := Fintype.exists_ne_map_eq_of_card_lt a
    (by simp : Fintype.card I < Fintype.card (Fin (Fintype.card I + 1)))
  refine ⟨r,e,h,?_⟩
  rcases lt_or_gt_of_ne ne with l|l
  · exact ⟨j.val,k.val,l,Nat.le_of_lt_succ k.isLt,z⟩
  exact ⟨k.val,j.val,l,Nat.le_of_lt_succ j.isLt,z.symm⟩
end

-- A genuine four-port handoff. All four values can be obtained from the
-- remaining three. No supplementary operation or fixed fourth point.
open Obelisk.One
theorem four_repairs {P : Type} {H : Op P} (h : Axiom H) (a b c : P)
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    ∃ d, s H a b c = d ∧ s H a b d = c ∧ s H c d a = b ∧ s H c d b = a ∧
      d ≠ a ∧ d ≠ b ∧ d ≠ c := by
  obtain ⟨da,db,dc,e,f,g,_⟩ := h.fourth a b c ab ac bc
  exact ⟨_,rfl,e,f,g,da,db,dc⟩

-- Even an unlimited discrete controller can only choose a branch.
-- It cannot manufacture the third port from two with no port constants.
inductive FromPair {P : Type} (H : Op P) (a b : P) : P → Prop where
  | first : FromPair H a b a
  | second : FromPair H a b b
  | act {x y z} : FromPair H a b x → FromPair H a b y → FromPair H a b z →
      FromPair H a b (s H x y z)

theorem two_closed {P : Type} {H : Op P} (h : Axiom H) (a b : P) {x : P}
    (g : FromPair H a b x) : x = a ∨ x = b := by
  by_cases third : ∃ c, a ≠ c ∧ b ≠ c
  · obtain ⟨c,ac,bc⟩ := third
    by_cases ab : a = b
    · subst b
      induction g with
      | first => exact .inl rfl
      | second => exact .inl rfl
      | act _ _ _ u v w =>
        rw [or_self] at u v w
        simp [u,v,w]
    have k := (axiom_iff H).mp h
    have room := of_triple ab ac bc
    have f := k.anchor room a b ab
    have e := k.anchor room b a (Ne.symm ab)
    have p : s H a b b = b := (k.sym a b b).trans e
    have q : s H b a a = a := (k.sym b a a).trans f
    induction g with
    | first => exact .inl rfl
    | second => exact .inr rfl
    | act _ _ _ u v w =>
      rcases u with rfl|rfl <;> rcases v with rfl|rfl <;> rcases w with rfl|rfl <;>
        simp [f,e,p,q]
  by_contra! ne
  exact third ⟨x,ne.1.symm,ne.2.symm⟩

#print axioms two_closed
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms forced
#print axioms cannot_regrow
#print axioms exact_core
#print axioms all_suffixes
#print axioms every_cut
#print axioms recurring
#print axioms erased
#print axioms shift
#print axioms parent
#print axioms chain
#print axioms circuit
#print axioms four_repairs

end Regeneration
