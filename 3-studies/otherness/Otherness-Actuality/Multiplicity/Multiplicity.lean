import Fusion
import Obelisk.Recovery
set_option autoImplicit false
noncomputable section
namespace Otherness.Multiplicity
open Otherness.Arity
abbrev Recover {Y : Type} (read : Bool → Y) :=
  ∃ d : {y // ∃ b, read b = y} → Bool, ∀ b, d ⟨read b,b,rfl⟩ = b

/-- Atoms can inspect any properties of the values at the assigned positions.
The quantifier ranges over positions. There is no equality test on positions. -/
inductive Formula (V : Type) where
  | atom (p : (Nat → V) → Prop)
  | neg (q : Formula V)
  | both (q r : Formula V)
  | someAt (i : Nat) (q : Formula V)

variable {V I : Type}
def eval (x : I → V) (e : Nat → I) : Formula V → Prop
  | .atom a => a (x ∘ e)
  | .neg q => ¬ eval x e q
  | .both q r => eval x e q ∧ eval x e r
  | .someAt i q => ∃ u, eval x (Function.update e i u) q

def twice (x : I → V) (u : Bool × I) := x u.2

theorem eraseCopies (x : I → V) (e : Nat → Bool × I) (q : Formula V) :
    eval (twice x) e q ↔ eval x (Prod.snd ∘ e) q := by
  induction q generalizing e with
  | atom a => rfl
  | neg q ih => exact not_congr (ih e)
  | both q r h k => exact and_congr (h e) (k e)
  | someAt i q ih =>
    have update (u : Bool × I) :
        Prod.snd ∘ Function.update e i u = Function.update (Prod.snd ∘ e) i u.2 := by
      funext j
      by_cases eq : j = i
      · subst j; simp
      · simp [eq]
    simp only [eval,ih,update]
    exact ⟨by rintro ⟨u,h⟩; exact ⟨u.2,h⟩,
      by rintro ⟨v,h⟩; exact ⟨(false,v),h⟩⟩

def answers (x : I → V) (b : Bool) : Formula V → Prop :=
  if b then fun q => ∃ e, eval (twice x) e q else fun q => ∃ e, eval x e q

theorem sameAnswers (x : I → V) : answers x false = answers x true := by
  funext q
  apply propext
  change (∃ e, eval x e q) ↔ ∃ e, eval (twice x) e q
  constructor
  · rintro ⟨e,h⟩
    exact ⟨fun i => (false,e i),(eraseCopies _ _ _).mpr h⟩
  · rintro ⟨e,h⟩
    exact ⟨_,(eraseCopies _ _ _).mp h⟩

theorem noCount (x : I → V) : ¬ Recover (answers x) := by
  rw [Recover, Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => Bool.false_ne_true (h false true (sameAnswers x))

theorem repair (x : I → V) {Y : Type} (r : Bool → Y) :
    Recover (fun b => (answers x b,r b)) ↔ r false ≠ r true := by
  rw [Recover, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.false_ne_true (h false true (Prod.ext (sameAnswers x) e))
  · intro k a b e
    have t := congrArg Prod.snd e
    change r a = r b at t
    cases a <;> cases b <;> first | rfl | exact (k t).elim | exact (k t.symm).elim

/-- A single reusable bit with a two-sided neutral value. -/
theorem foldLaw (f : Bool → Bool → Bool)
    (l : ∀ b, f false b = b) (r : ∀ b, f b false = b) :
    f = Bool.or ∨ f = Bool.xor := by
  cases e : f true true
  · right; funext a b; cases a <;> cases b <;> first | exact l _ | exact r _ | exact e
  · left; funext a b; cases a <;> cases b <;> first | exact l _ | exact r _ | exact e

theorem foldDetects (f : Bool → Bool → Bool)
    (l : ∀ b, f false b = b) (r : ∀ b, f b false = b) (v : Bool) :
    Recover (fun b => if b then f v v else v) ↔ v = true ∧ f = Bool.xor := by
  rw [Recover, Obelisk.recovery_iff_constant_on_fibres]
  rcases foldLaw f l r with h|h <;> subst f <;> cases v <;>
    simp [Bool.forall_bool,show Bool.or ≠ Bool.xor from fun e =>
      Bool.false_ne_true (congrFun (congrFun e true) true).symm]

variable [AddCommGroup V] [Fintype I]
theorem erasedTotal (x : I → V) (bin : ∀ v : V, v + v = 0) :
    ∑ i, twice x i = 0 := by
  rw [Fintype.sum_prod_type,Fintype.sum_bool]
  exact bin _

theorem neutralStable (x : I → V) (G : Family V) (T : V → V) (h : coherent G T)
    (bin : ∀ v : V, v + v = 0) (z : ∑ i, x i = 0) :
    G (Bool × I) (twice x) = twice (G I x) := by
  funext i
  change G _ (twice x) i = G I x i.2
  rw [projection G T h,projection G T h,erasedTotal x bin,z]
  rfl

theorem neutralCollision (x : I → V) (G : Family V) (T : V → V) (h : coherent G T)
    (bin : ∀ v : V, v + v = 0) (z : ∑ i, x i = 0) :
    ¬ Recover (fun b => if b then answers (G (Bool × I) (twice x)) false
                       else answers (G I x) false) := by
  rw [Recover,Obelisk.recovery_iff_constant_on_fibres]
  intro k
  apply Bool.false_ne_true
  apply k false true
  rw [neutralStable x G T h bin z]
  exact sameAnswers (G I x)

def lit {W : Type} [AddCommGroup W] (B : V → V →+ W) (x : I → V) : Prop :=
  ∃ i, B (x i) (∑ j, x j) ≠ 0

theorem internalTest {W : Type} [AddCommGroup W] (B : V → V →+ W) (x : I → V)
    (bin : ∀ v : V, v + v = 0) :
    Recover (fun b => if b then lit B (twice x) else lit B x) ↔
      ∃ i, ∑ j, B (x i) (x j) ≠ 0 := by
  rw [Recover,Obelisk.recovery_iff_constant_on_fibres]
  have off : ¬ lit B (twice x) := by simp [lit,erasedTotal x bin]
  have on : lit B x ↔ ∃ i, ∑ j, B (x i) (x j) ≠ 0 := by simp [lit,map_sum]
  simp [Bool.forall_bool,off,← on]

/-- An internal expression is an XOR of leaves, including a possible
aggregate. Its comparison with another expression sums the cross entries. -/
inductive Term (J : Type) where
  | leaf (i : J)
  | add (l r : Term J)

variable {W : Type} [AddCommGroup W]
def termValue {J : Type} (p : J → V) : Term J → V
  | .leaf i => p i
  | .add l r => termValue p l + termValue p r

theorem extendTable {J : Type} (B : V →+ V →+ W) (p r : J → V)
    (h : ∀ i j, B (p i) (p j) = B (r i) (r j)) (t u : Term J) :
    B (termValue p t) (termValue p u) = B (termValue r t) (termValue r u) := by
  induction t with
  | leaf i =>
    induction u with
    | leaf j => exact h i j
    | add a b ha hb => simp only [termValue,map_add] at *; rw [ha,hb]
  | add a b ha hb =>
    simp only [termValue,map_add,AddMonoidHom.add_apply] at *
    rw [ha,hb]

def withTotal (x : I → V) (b : Bool) : Option I → V
  | .some i => x i
  | .none => if b then ∑ j, twice x j else ∑ j, x j

def table (B : V →+ V →+ W) (x : I → V) (b : Bool)
    (t u : Term (Option I)) := B (termValue (withTotal x b) t) (termValue (withTotal x b) u)

theorem allInternal (B : V →+ V →+ W) (sym : ∀ u v, B u v = B v u)
    (alt : ∀ u, B u u = 0) (x : I → V) (bin : ∀ v : V, v + v = 0) :
    Recover (table B x) ↔ ∃ i, (∑ j, B (x i) (x j)) ≠ 0 := by
  rw [Recover,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    by_contra! no
    have silent (i : I) : B (x i) (∑ j, x j) = 0 := by rw [map_sum,no]
    apply Bool.false_ne_true
    apply h false true
    funext t u
    apply extendTable
    intro i j
    cases i with
    | none =>
      cases j with
      | none => exact (alt _).trans (alt _).symm
      | some j =>
        rw [sym,sym (withTotal x true none)]
        simp [withTotal,erasedTotal x bin,silent]
    | some i =>
      cases j with
      | none => simp [withTotal,erasedTotal x bin,silent]
      | some j => rfl
  · rintro ⟨i,hi⟩
    have k : table B x false ≠ table B x true := by
      intro eq
      have e := congrFun (congrFun eq (.leaf (some i))) (.leaf none)
      simp [table,termValue,withTotal,erasedTotal x bin,map_sum] at e
      exact hi e
    intro a b h
    cases a <;> cases b <;> first | rfl | exact (k h).elim | exact (k h.symm).elim

end Otherness.Multiplicity
