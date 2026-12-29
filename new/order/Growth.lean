import Determine
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Ledger
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {a b u v : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)
variable {U V N : P n → P n} {x y z : P n}
local notation "W" => Space D
local notation "K" => Fixed D

def After (U : P n → P n) (a : P n) (V : P n → P n) :=
  Same D V (fun x => T a (U x))
def Extends (U V : P n → P n) := sub D U V ∧ Agree D U V
def Neighbor (U V : P n → P n) := ∃ a, After D U a V

theorem change (s : After D U a V) (x) :
    Row D (delta V x) (delta U x) ∨ Row D (delta V x) (delta U x +ₒ a) := by
  cases g : B a (U x) with
  | false =>
    left; intro r
    rw [delta,delta,Routing.addR,Routing.addR,s x r]
    simp [turnProfile,g]
  | true =>
    right; intro r
    rw [delta,Routing.addR,s x r]
    simp only [turnProfile,ite_eq_left g,Routing.addR,delta,Bool.xor_assoc]

include sym
theorem small (k : Keeps D U) (s : After D U a V) (i : W U a) : sub D V U := by
  rintro _ ⟨x,h⟩
  rcases change D s x with f|f
  · exact transfer D (fun r => ((h r).trans (f r)).symm) (mem D U x)
  · exact transfer D (fun r => ((h r).trans (f r)).symm) (closed D sym k (mem D U x) i)

theorem extend_one (k : Keeps D U) (s : After D U a V) (miss : ¬ W U a) :
    sub D U V ∧ W V a := by
  obtain ⟨z,f,h⟩ := (dual D sym k).mp miss
  have hit : B a (U z) = true := (f a).trans h
  have wa : W V a := by
    refine ⟨z,fun r => ?_⟩
    rw [delta,Routing.addR,s z r]
    simp only [turnProfile,ite_eq_left hit,Routing.addR,f r]
    cases B r z <;> cases B r a <;> rfl
  refine ⟨?_,wa⟩
  rintro _ ⟨x,e⟩
  cases i : B a (U x) with
  | false =>
    refine ⟨x,fun r => ?_⟩
    rw [e,delta,delta,Routing.addR,Routing.addR,s x r]
    simp [turnProfile,i]
  | true =>
    have j : B a (U (x +ₒ z)) = false := by rw [linear D sym k,Routing.addR,i,hit];rfl
    refine ⟨x +ₒ z,fun r => ?_⟩
    rw [e,delta,delta,Routing.addR,Routing.addR,s _ r]
    simp only [turnProfile,j,Bool.false_eq_true,↓reduceIte,linear D sym k x z r,Routing.addR,f r]
    cases B r x <;> cases B r z <;> cases B r (U x) <;> rfl

theorem old_lift (k : Keeps D U) (s : After D U a V) (miss : ¬ W U a)
    (h : W U (delta V x)) : Row D (delta V x) (delta U x) := by
  rcases change D s x with r|r
  · exact r
  · have bad := closed D sym k (mem D U x) (transfer D r h)
    rw [Activity.cancel] at bad
    contradiction

theorem grow (k : Keeps D U) (s : After D U a V) (miss : ¬ W U a) :
    Extends D U V := by
  refine ⟨(extend_one D sym k s miss).1,?_⟩
  intro w i j a1 _ e _
  have m := transfer D e (mem D U i)
  have f := old_lift D sym k s miss m
  exact stable D sym k a1 (fun r => (e r).trans (f r))

theorem span_one (k : Keeps D U) (s : After D U a V) (m : W V v) (miss : ¬ W U v) :
    ∀ w, W V w → W U w ∨ W U (v +ₒ w) := by
  have outside {r} (p : W V r) (q : ¬ W U r) : W U (a +ₒ r) := by
    obtain ⟨x,e⟩ := p
    rcases change D s x with f|f
    · exact False.elim (q ⟨x,fun t => (e t).trans (f t)⟩)
    · refine ⟨x,fun t => ?_⟩
      rw [Routing.addR,e,f,Routing.addR]; cases B t a <;> cases B t (delta U x) <;> rfl
  intro w p
  by_cases l : W U w
  · exact .inl l
  · have t := closed D sym k (outside m miss) (outside p l)
    rw [mix] at t
    exact .inr t

include diag
theorem reverse (s : After D U a V) : After D V a U := by
  intro x r
  have z : T a (T a (U x)) = U x := Consequences.cancellation D sym diag a _
  exact ((Oriented.congrTurn D sym (a:=a) (b:=a) (fun _ => rfl) (s x) r).trans (congrArg (B r) z)).symm

theorem kept (k : Keeps D U) (s : After D U a V) : Keeps D V := by
  apply Selection.same_keeps D sym s
  intro x y
  exact (Turns.invariant D sym diag a _ _).trans (k x y)

theorem fixed_after (k : Keeps D U) (s : After D U a V) (miss : ¬ W U a) (x) :
    K V x ↔ K U x ∧ B a x = false := by
  obtain ⟨i,j⟩ := extend_one D sym k s miss
  constructor
  · intro h
    have f := (kernel D sym (kept D sym diag k s)).mp h
    exact ⟨(kernel D sym k).mpr (fun w m => f w (i w m)), f a j⟩
  · rintro ⟨f,g⟩ r
    have t : B a (U x) = false := (f a).trans g
    exact (s x r).trans (by simpa [turnProfile,t] using f r)

-- Stronger than mere recoverability, all currently defined positive
-- entries must remain natively readable with their old values.
theorem preserve (k : Keeps D U) (s : After D U a V) (r : Rich D U) :
    Extends D U V ↔ Same D U V ∨ ¬ W U a := by
  constructor
  · rintro ⟨i,g⟩
    by_cases p : W U a
    · have j := small D sym k s p
      exact .inl ((determine D sym k (kept D sym diag k s)
        (fun x => ⟨i x,j x⟩) r).mp g)
    · exact .inr p
  · rintro (e|m)
    · exact ⟨fun x => (same_space D e x).mp,agreeSame D sym k e⟩
    · exact grow D sym k s m

-- A single changed contact on the recorded displacement space already
-- obstructs extension. The selected actor is itself a displacement.
theorem no_internal (k : Keeps D U) (s : After D U a V) (r : Rich D U)
    (h : W U a) (hit : B a x = true) : ¬ Extends D U V := by
  intro e
  have g := ((preserve D sym diag k s r).mp e).resolve_right (fun miss => miss h)
  obtain ⟨y,u⟩ := onto D k x
  have p := (u a).symm.trans hit
  have f := (g y x).trans (s y x)
  change B x (U y) = B x (T a (U y)) at f
  rw [turnProfile,ite_eq_left p,Routing.addR,pairD_symm D sym x a,hit] at f
  cases z : B x (U y) <;> simp [z] at f
end Ledger
#print axioms Ledger.change
#print axioms Ledger.small
#print axioms Ledger.extend_one
#print axioms Ledger.old_lift
#print axioms Ledger.grow
#print axioms Ledger.span_one
#print axioms Ledger.reverse
#print axioms Ledger.kept
#print axioms Ledger.fixed_after
#print axioms Ledger.preserve
#print axioms Ledger.no_internal
