import Contact
namespace Substitution
open Complement
abbrev S := Bool × Bool × Bool
abbrev R := Bool × Bool
def add (s t : S) : S := (xor s.1 t.1, xor s.2.1 t.2.1, xor s.2.2 t.2.2)
def row (s : S) : R := (xor s.2.1 s.2.2, xor s.1 s.2.2)
def parity (s : S) := xor s.1 (xor s.2.1 s.2.2)
def a : S := (true,false,false)
def b : S := (false,true,false)
def c : S := (false,false,true)
def ab := add a b
def orig (s : S) := s = a ∨ s = b ∨ s = c
def test (s : S) := s.2.2
def primitive (s t : S) := orig s ∧ orig t
def legal (s t : S) := row s ≠ (false,false) ∧ row t ≠ (false,false) ∧ row s ≠ row t

-- Even a positive local composition and a positive primitive probe can coexist with refusal.
theorem refusal : primitive c c ∧ test c = true ∧ legal a b ∧
    ¬ primitive ab c ∧ ¬ primitive c ab ∧ (∀ s t, primitive s t ↔ primitive t s) := by
  refine ⟨⟨Or.inr (Or.inr rfl), Or.inr (Or.inr rfl)⟩,rfl,?_,?_,?_,fun _ _ => and_comm⟩ <;> (first | unfold legal | unfold primitive orig) <;> decide

variable {X : Type}
def Stable (l : S → X) := ∀ s t, l s = l t → ∀ i, (i = a ∨ i = b) → l (add s i) = l (add t i)

theorem shift (l : S → X) (h : Stable l) (s t : S) (e : l s = l t) (u : S) (hu : u.2.2 = false) :
    l (add s u) = l (add t u) := by
  have step (p q : S) (eq : l p = l q) (i : S) (hi : i = a ∨ i = b) (v : Bool) :
      l (add p (if v then i else (false,false,false))) =
      l (add q (if v then i else (false,false,false))) := by
    cases v
    · simpa [add] using eq
    · exact h p q eq i hi
  have k := step _ _ (step s t e a (Or.inl rfl) u.1) b (Or.inr rfl) u.2.1
  have norm : ∀ p v : S, v.2.2 = false →
      add (add p (if v.1 then a else (false,false,false)))
        (if v.2.1 then b else (false,false,false)) = add p v := by
    simp only [Prod.forall]; decide
  rw [norm s u hu,norm t u hu] at k
  exact k

theorem fork (l : S → X) (old : Decodes l row) (h : Stable l) :
    Decodes l parity ↔ l c ≠ l ab := by
  unfold Decodes at *
  rw [Obelisk.recovery_iff_constant_on_fibres] at old ⊢
  constructor
  · intro f e
    have := f c ab e
    contradiction
  intro sep s t e
  apply Classical.byContradiction; intro bad
  have law : ∀ x y : S, row x = row y → parity x ≠ parity y →
      let u : S := (xor x.1 (!x.2.2),xor x.2.1 (!x.2.2),false)
      (add x u = c ∧ add y u = ab) ∨ (add x u = ab ∧ add y u = c) := by
    simp only [Prod.forall]; decide
  have z := shift l h s t e (xor s.1 (!s.2.2),xor s.2.1 (!s.2.2),false) rfl
  rcases law s t (old _ _ e) bad with ⟨p,q⟩|⟨p,q⟩
  · rw [p,q] at z
    exact sep z
  · rw [p,q] at z
    exact sep z.symm

-- A partial question only needs correctness on its domain.
def window (s : S) := orig s ∨ s = ab
theorem one_extra (l : S → X) (old : Decodes l row) (h : Stable l) :
    Decodes (fun s : {s // window s} => l s.val) (fun s => test s.val) ↔ Decodes l parity := by
  rw [fork l old h]
  unfold Decodes at *
  rw [Obelisk.recovery_iff_constant_on_fibres] at old ⊢
  constructor
  · intro f e
    have := f ⟨c,Or.inl (Or.inr (Or.inr rfl))⟩ ⟨ab,Or.inr rfl⟩ e
    contradiction
  rintro sep ⟨s,hs⟩ ⟨t,ht⟩ e
  have law : ∀ x y, window x → window y → row x = row y → test x ≠ test y →
      (x = c ∧ y = ab) ∨ (x = ab ∧ y = c) := by
    intro x y hx hy
    rcases hx with ((rfl|rfl|rfl)|rfl) <;> rcases hy with ((rfl|rfl|rfl)|rfl) <;> decide
  change test s = test t
  apply Classical.byContradiction; intro bad
  rcases law s t hs ht (old s t e) bad with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact sep e
  · exact sep (Eq.symm e)

theorem loss : ¬ Decodes row parity := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro f
  have := f c ab rfl
  contradiction

theorem repair : ∀ target : S → Bool, Decodes (fun s => (row s,parity s)) target := by
  intro target
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have inj : ∀ x y, (row x,parity x) = (row y,parity y) → x = y := by simp only [Prod.forall]; decide
  exact fun x y e => congrArg target (inj x y e)

-- Extend any primitive matrix by a lookup on the two local rows.
def rep (r : R) : S := if r = (true,true) then c else (r.2,r.1,false)
def lookup (M : S → S → Bool) (s t : S) := M (rep (row s)) (rep (row t))
theorem total_lookup (M : S → S → Bool) :
    (∀ s t, orig s → orig t → lookup M s t = M s t) ∧
    Decodes (fun p : S × S => (row p.1,row p.2)) (fun p => lookup M p.1 p.2) ∧
    Stable row ∧ ¬ Decodes row parity := by
  refine ⟨?_,?_,?_,loss⟩
  · intro s t hs ht
    rcases hs with rfl|rfl|rfl <;> rcases ht with rfl|rfl|rfl <;> rfl
  · unfold Decodes
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro p q e
    exact congrArg (fun r : R × R => M (rep r.1) (rep r.2)) e
  · unfold Stable
    simp only [Prod.forall]; decide

def partialRow (s : S) := (row s, decide (s = c))
theorem unstable : Decodes (fun s : {s // window s} => partialRow s.val)
    (fun s => test s.val) ∧ ¬ Decodes partialRow parity := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨s,hs⟩ ⟨t,ht⟩
    rcases hs with ((rfl|rfl|rfl)|rfl) <;> rcases ht with ((rfl|rfl|rfl)|rfl) <;> decide
  · intro h
    have := h a (add b c) rfl
    contradiction

#print axioms refusal
#print axioms fork
#print axioms one_extra
#print axioms repair
#print axioms total_lookup
#print axioms unstable

open Recursive Recursive.Term UnitTest
def mask : Term (Fin 3) → S
  | atom i => (i == 0,i == 1,i == 2)
  | diff x y => add (mask x) (mask y)

theorem bridge (t : Term (Fin 3)) :
    (row (mask t),parity (mask t),test (mask t)) =
    ((pair K t (atom 0),pair K t (atom 1)),grade t,Recursive.read (fun i => i == 2) t) := by
  induction t with
  | atom i =>
    have h : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2 := by decide
    rcases h i with rfl|rfl|rfl <;> rfl
  | diff x y hx hy =>
    have law : ∀ p q : S, (row (add p q),parity (add p q),test (add p q)) =
        ((xor (row p).1 (row q).1,xor (row p).2 (row q).2),
          xor (parity p) (parity q),xor (test p) (test q)) := by
      simp only [Prod.forall]; decide
    simp only [Prod.mk.injEq] at hx hy
    rw [mask,law,left,left,Recursive.read,hx.1,hy.1,hx.2.1,hy.2.1,hx.2.2,hy.2.2]
    rfl
#print axioms bridge
end Substitution
