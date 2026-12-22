import Glue
import Compact

set_option autoImplicit false
namespace Observation
variable {X Y : Type}

/-- Each leaf is a local question, with arbitrary internal computation. -/
abbrev Question (X Y : Type) := Recursive.Term ((X → Bool) ⊕ (Y → Bool))
def answer (t : Question X Y) (x : X) (y : Y) :=
  Recursive.read (fun a => Sum.elim (fun f => f x) (fun g => g y) a) t

def mixed (F : X → Y → Bool) (x u : X) (y v : Y) :=
  (F x y ^^ F u y) ^^ (F x v ^^ F u v)

theorem term_flat (t : Question X Y) (x u : X) (y v : Y) :
    mixed (answer t) x u y v = false := by
  induction t with
  | atom a =>
    cases a <;> simp [mixed,answer,Recursive.read]
  | diff a b ha hb =>
    have bit (p q r s h i j k : Bool) :
        (((p ^^ h) ^^ (q ^^ i)) ^^ ((r ^^ j) ^^ (s ^^ k))) =
        (((p ^^ q) ^^ (r ^^ s)) ^^ ((h ^^ i) ^^ (j ^^ k))) := by
      revert p q r s h i j k
      decide +kernel
    change (((answer a x y ^^ answer b x y) ^^ (answer a u y ^^ answer b u y)) ^^
      ((answer a x v ^^ answer b x v) ^^ (answer a u v ^^ answer b u v))) = false
    unfold mixed at ha hb
    rw [bit,ha,hb]
    rfl

theorem flat_iff (F : X → Y → Bool) (a : X) (b : Y) :
    (∀ x u y v, mixed F x u y v = false) ↔
    ∃ t : Question X Y, ∀ x y, answer t x y = F x y := by
  constructor
  · intro h
    refine ⟨.diff (.atom (.inl (fun x => F x b))) (.atom (.inr (fun y => F a b ^^ F a y))),?_⟩
    intro x y
    change (F x b ^^ (F a b ^^ F a y)) = F x y
    have e := h x a b y
    unfold mixed at e
    revert e
    generalize F x b = p
    generalize F a b = q
    generalize F a y = r
    generalize F x y = s
    revert p q r s
    decide +kernel
  · rintro ⟨t,h⟩ x u y v
    simpa only [mixed,h] using term_flat t x u y v

/-- Equal records before and after a single update require an interaction
on this very rectangle whenever the sign is detected. -/
theorem carry (F : X → Y → Bool) (x u j : X) (y v : Y)
    (same : F u y = F x v) (next : F j y = F u v) :
    mixed F x u y v = (F x y ^^ F j y) := by
  unfold mixed
  rw [← same,← next]
  generalize F x y = a
  generalize F u y = b
  generalize F j y = c
  revert a b c
  decide +kernel

theorem locate (t : Question X Y) (x u j : X) (y v : Y)
    (sign : answer t x y ≠ answer t j y) :
    answer t u y ≠ answer t x v ∨ answer t j y ≠ answer t u v := by
  by_cases h : answer t u y = answer t x v
  · right
    intro next
    have e := (carry (answer t) x u j y v h next).symm.trans (term_flat t x u y v)
    exact sign (by cases p : answer t x y <;> cases q : answer t j y <;>
      first | rfl | simp [p,q] at e)
  · exact .inl h

/-- One fixed probe per comparison. Flatness and the two comparisons with
an unchanged spectator determine even the off-slice entries. -/
theorem xor_forced (C : X → Y → X → Y → Bool) (B : X → X → Bool) (D : Y → Y → Bool)
    (diag : ∀ x, B x x = false)
    (left : ∀ x p q, C x q p q = B x p)
    (right : ∀ y p q, C p y p q = D y q)
    (flat : ∀ x p y q, mixed (fun a b => C a b p q) x p y q = false)
    (x p : X) (y q : Y) : C x y p q = (B x p ^^ D y q) := by
  have e := flat x p y q
  simp only [mixed] at e
  rw [left x,left p,diag,right] at e
  revert e
  generalize C x y p q = a
  generalize B x p = b
  generalize D y q = c
  revert a b c
  decide +kernel

/-- Only two exact local edge readings. No formula for the joint comparison. -/
theorem edge (C : X → Y → X → Y → Bool) (x u j : X) (y v : Y) (b : Bool)
    (first : C x v u v = b) (second : C u y j y = !b)
    (act : (∀ p q, C u y p q = C x v p q) → ∀ p q, C p q j y = C p q u v) :
    ¬ ∀ p q, C u y p q = C x v p q := by
  intro h
  have bad := second.symm.trans ((act h u y).trans ((h u v).trans first))
  cases b <;> contradiction

open Response
theorem witness_edge {W : Type} (B : Algebra W) {d : W}
    (I : B.Witnesses d → B.Witnesses d) (sq : ∀ t, I (I t) = B.partner d t)
    (C : B.Witnesses d → Y → B.Witnesses d → Y → Bool)
    (x : B.Witnesses d) (y v : Y)
    (first : C x v (I x) v = B.test x.val (I x).val)
    (second : C (I x) y (I (I x)) y = B.test (I x).val (I (I x)).val)
    (act : (∀ p q, C (I x) y p q = C x v p q) →
      ∀ p q, C p q (I (I x)) y = C p q (I x) v) :
    ¬ ∀ p q, C (I x) y p q = C x v p q :=
  edge C x (I x) (I (I x)) y v _ first (second.trans (B.root_contrast I sq x)) act

open Frontier Frontier.Registers
variable {n : Nat} {T : Test (Register n)}

/-- A single local-leaf question need only be constant on the stored
classes and separate one sign. It blocks parity loss at every length. -/
theorem preserve (g : HasGates T) (t : Question (Register n) (Register n))
    (read : ∀ a b c d, T.eqv [a,b] [c,d] → answer t a b = answer t c d)
    (sign : answer t origin origin ≠ answer t (I (I origin)) origin)
    (l r : List (Register n)) (len : l.length = r.length) (h : T.eqv l r) :
    signCode l = signCode r := by
  by_cases eq : signCode l = signCode r
  · exact eq
  have all := g.compact_iff.mp ⟨l,r,len,h,eq⟩
  rcases locate t origin (I origin) (I (I origin)) origin (I origin) sign with one|two
  · exact (one (read _ _ _ _ ((all [I origin,origin] [origin,I origin] rfl).mpr rfl))).elim
  · exact (two (read _ _ _ _ ((all [I (I origin),origin] [I origin,I origin] rfl).mpr rfl))).elim

end Observation
#print axioms Observation.term_flat
#print axioms Observation.flat_iff
#print axioms Observation.carry
#print axioms Observation.locate
#print axioms Observation.xor_forced
#print axioms Observation.witness_edge
#print axioms Observation.preserve
