import Presence
set_option autoImplicit false
open Recursive Recursive.Term Presence
namespace Probe
variable {A : Type} (D : A → A → Bool)

def add (u : A → Bool) : A ⊕ Unit → A ⊕ Unit → Bool
  | .inl a, .inl b => D a b
  | .inl a, .inr _ => u a
  | .inr _, .inl b => u b
  | .inr _, .inr _ => false

theorem valid (sy : Sym D) (di : Diag D) (u : A → Bool) :
    Sym (add D u) ∧ Diag (add D u) ∧ ∀ a b, add D u (.inl a) (.inl b) = D a b := by
  refine ⟨?_,?_,fun _ _ => rfl⟩
  · intro x y; cases x <;> cases y <;> first | rfl | exact sy _ _
  · intro x; cases x <;> first | rfl | exact di _

theorem prior (s : Term A) (u : A → Bool) (a : A) :
    pair (add D u) (old s) (atom (.inl a)) = pair D s (atom a) := by
  induction s with
  | atom => rfl
  | diff s t hs ht => rw [old,left,hs,ht,left]

theorem fresh (s : Term A) (u : A → Bool) :
    pair (add D u) (old s) (atom (.inr ())) = Recursive.read u s := by
  induction s with
  | atom => rfl
  | diff s t hs ht => rw [old,left,hs,ht,Recursive.read]

/-- If there was a representative, a new object cannot rescue a failed match. -/
theorem survives (di : Diag D) (s : Term A) (has : present D s) (u : A → Bool) :
    present (add D u) (old s) ↔ ∃ a, Same D s (atom a) ∧ Recursive.read u s = u a := by
  constructor
  · rintro ⟨x,h⟩
    have p := h (.inr ())
    rw [fresh] at p
    cases x with
    | inl a =>
      refine ⟨a,fun b => ?_,p⟩
      exact (prior D s u b).symm.trans (h (.inl b))
    | inr j =>
      obtain ⟨a,ha⟩ := has
      have eq : pair D s (atom a) = u a := (prior D s u a).symm.trans (h (.inl a))
      have z : pair D s (atom a) = false := (ha a).trans (di a)
      exact ⟨a,ha,(show Recursive.read u s = false from p).trans (z.symm.trans eq)⟩
  · rintro ⟨a,h,hu⟩
    refine ⟨.inl a,?_⟩
    rintro (b|⟨⟩)
    · exact (prior D s u b).trans (h b)
    · exact (fresh D s u).trans hu

def Separated := ∀ a b, (∀ t, D a t = D b t) → a = b

theorem frontier (di : Diag D) (sep : Separated D) (s : Term A) {a : A}
    (ha : Same D s (atom a)) (u : A → Bool) :
    present (add D u) (old s) ↔ Recursive.read u s = u a := by
  rw [survives D di s ⟨a,ha⟩ u]
  constructor
  · rintro ⟨b,hb,e⟩
    have h := sep b a (fun t => (hb t).symm.trans (ha t))
    rw [← h]; exact e
  · exact fun e => ⟨a,ha,e⟩

theorem exactTest (di : Diag D) (sep : Separated D) (s : Term A) :
    (present D s ∧ ∀ u, present (add D u) (old s)) ↔ ∃ a, ∀ u, Recursive.read u s = u a := by
  constructor
  · rintro ⟨⟨a,h⟩,all⟩
    exact ⟨a,fun u => (frontier D di sep s h u).mp (all u)⟩
  · rintro ⟨a,h⟩
    have ha : Same D s (atom a) := fun t => h (fun b => D b t)
    exact ⟨⟨a,ha⟩,fun u => (frontier D di sep s ha u).mpr (h u)⟩

theorem translate (s : Term A) (u v : A → Bool) :
    Recursive.read (fun i => xor (u i) (v i)) s = xor (Recursive.read u s) (Recursive.read v s) := by
  induction s with
  | atom => rfl
  | diff s t hs ht =>
    simp only [Recursive.read,hs,ht]
    cases Recursive.read u s <;> cases Recursive.read u t <;> cases Recursive.read v s <;> cases Recursive.read v t <;> rfl

theorem reversal (di : Diag D) (sep : Separated D) (s : Term A) {a : A}
    (ha : Same D s (atom a)) {v : A → Bool} (bad : Recursive.read v s ≠ v a) :
    let swap := fun u i => xor (u i) (v i)
    (∀ u : A → Bool, swap (swap u) = u) ∧
    ∀ u, present (add D (swap u)) (old s) ↔ ¬ present (add D u) (old s) := by
  intro swap
  constructor
  · intro u; funext i; unfold swap; cases u i <;> cases v i <;> rfl
  intro u
  rw [frontier D di sep s ha,frontier D di sep s ha]
  unfold swap
  rw [translate]
  revert bad
  cases Recursive.read u s <;> cases Recursive.read v s <;> cases u a <;> cases v a <;> decide

/-- The positive edge case requires no separation and no previous representative. -/
theorem edge (di : Diag D) (sy : Sym D) {a b : A} (hit : D a b = true)
    (u : A → Bool) (single : ∀ t, u t = true ↔ t = a) :
    ¬ present (add D u) (old (diff (atom a) (atom b))) := by
  have ua := (single a).mpr rfl
  have ub : u b = false := by
    apply Bool.eq_false_iff.mpr
    intro h
    have e := (single b).mp h
    rw [e,di] at hit
    contradiction
  rintro ⟨x,h⟩
  have p := h (.inr ())
  rw [fresh,Recursive.read,Recursive.read,Recursive.read,ua,ub] at p
  cases x with
  | inr j => exact Bool.false_ne_true p.symm
  | inl c =>
    have eq := (single c).mp p.symm
    subst c
    have w := h (.inl a)
    rw [prior,left,base,base,base,di,sy b a,hit] at w
    change xor false true = D a a at w
    rw [di] at w
    exact Bool.false_ne_true w.symm

end Probe
#print axioms Probe.valid
#print axioms Probe.survives
#print axioms Probe.exactTest
#print axioms Probe.reversal
#print axioms Probe.edge
