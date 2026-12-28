import Coherence

/-! Construct a four-input response from differences of execution order.
The schedule and its access to marked comparison outputs are explicit.
The actual bulk of the device is never queried by the response circuit. -/
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionClass (x y c3)
namespace TwistStudy.Circuit
set_option maxHeartbeats 12000000
set_option maxRecDepth 8000

-- A return test uses only multiplication, inversion by cubing and z readout.
def invG (p : G) := gmul (gmul p p) p
def ratio (p q : G) := gmul p (invG q)
def test (p q : G) := ratio (gmul p q) (gmul q p)
def mark (p : G) : V := if p = z then 1 else 0
def first (p : G) := mark (test p b)
def second (p : G) := mark (test p a)

-- Remove the visible part with the marked lifts. U compares the residual
-- with itself. The two marked lifts each contributed one event.
def representative (p : G) :=
  gmul (if first p = 1 then a else 0) (if second p = 1 then b else 0)
def remainder (p : G) := ratio p (representative p)
def exchangeSign (p : G) := ratio (U (remainder p)) (remainder p)
def event (p : G) := xor (xor (mark (exchangeSign p)) (first p)) (second p)

theorem extracted : ∀ p : G,
    gmul p (invG p) = 0 ∧ gmul (invG p) p = 0 ∧
    (test p b = 0 ∨ test p b = z) ∧ (test p a = 0 ∨ test p a = z) ∧
    (∀ q, gmul (remainder p) q = gmul q (remainder p)) ∧
    (exchangeSign p = 0 ∨ exchangeSign p = z) ∧
    (first p).val = x (pq p) ∧ (second p).val = y (pq p) ∧ (event p).val = aa p := by
  decide +kernel

-- Read-only first operand on field L, the next three on field R.
-- Field L also supplies two borrowed wires and the destination.
abbrev Scratch := V × V × V
inductive Write where
  | intoU | intoV | intoD
open Write
def write (p q r s : V) (w : Scratch) (op : Write) : Scratch :=
  let (u,v,d) := w
  match op with
  | intoU => (xor u (F p q), v, d)
  | intoV => (u, xor v (F u r), d)
  | intoD => (u, v, xor d (F v s))

-- A B A B compares AB to BA. Its action is involutive, so use
-- that whole comparison as one side of the next comparison.
def inner : List Write := [intoU,intoV,intoU,intoV]
def outer : List Write := inner ++ [intoD] ++ inner ++ [intoD]
def execute (p q r s : V) (w : Scratch) (ops : List Write) :=
  ops.foldl (write p q r s) w

theorem first_order : ∀ p q r u v : V,
    execute p q r 0 (u,v,0) inner = (u,xor v (F (F p q) r),0) := by decide +kernel

theorem inner_action (p q r s u v d : V) :
    execute p q r s (u,v,d) inner = (u,xor v (F (F p q) r),d) := by
  have h := congrArg (fun t : Scratch => (t.1,t.2.1)) (first_order p q r u v)
  change (xor (xor u (F p q)) (F p q),
      xor (xor v (F (xor u (F p q)) r)) (F (xor (xor u (F p q)) (F p q)) r)) =
      (u,xor v (F (F p q) r)) at h
  exact congrArg (fun t : V × V => (t.1,t.2,d)) h

theorem nested (p q r s u v d : V) :
    execute p q r s (u,v,d) outer = (u,v,xor d (F (F (F p q) r) s)) := by
  have aux : ∀ v d t s : V, xor (xor v t) t = v ∧
      xor (xor d (F (xor v t) s)) (F (xor (xor v t) t) s) = xor d (F t s) := by decide +kernel
  have e : execute p q r s (u,v,d) outer =
      write p q r s (execute p q r s (write p q r s
        (execute p q r s (u,v,d) inner) intoD) inner) intoD := by
    simp only [outer, execute, List.foldl_append, List.foldl_cons, List.foldl_nil]
  rw [e, inner_action]
  simp only [write, inner_action]
  rw [(aux v d (F (F p q) r) s).2, (aux v d (F (F p q) r) s).1]

-- On a single active subline F is Boolean multiplication.
def signal (p q r s : G) := F (F (F (first p) (first q)) (second r)) (event s)
def measured : Bulk := fun p q r s => ((signal p q r s).val : Rat) / 2
theorem bitF : ∀ u v : V, u.val ≤ 1 → v.val ≤ 1 →
    (F u v).val = u.val * v.val ∧ (F u v).val ≤ 1 := by decide +kernel

theorem signal_eq (p q r s : G) : (signal p q r s).val = om p q r s := by
  have lim : ∀ g : G, (first g).val ≤ 1 ∧ (second g).val ≤ 1 ∧ (event g).val ≤ 1 := by
    decide +kernel
  have ex (g : G) := (extracted g).2.2.2.2.2.2
  have h₁ := bitF _ _ (lim p).1 (lim q).1
  have h₂ := bitF _ _ h₁.2 (lim r).2.1
  have h₃ := bitF _ _ h₂.2 (lim s).2.2
  rw [signal, h₃.1, h₂.1, h₁.1, (ex p).1, (ex q).1, (ex r).2.1, (ex s).2.2]
  rfl

theorem response_eq : measured = twist := by
  funext p q r s
  simp only [measured, signal_eq, twist, half4]

-- An antisymmetric target on the two levels is an eigenvector. The sign
-- is the action on amplitudes, with a reference route needed to read it.
def amp (d : V) : Int := if d = 0 then 1 else if d = 1 then -1 else 0
theorem sign_action (p q r s : G) (u v d : V) :
    let out := execute (first p) (first q) (second r) (event s) (u,v,d) outer
    out.1 = u ∧ out.2.1 = v ∧ amp out.2.2 = (-1 : Int) ^ om p q r s * amp d := by
  have law : ∀ w d : V, w.val ≤ 1 → amp (xor d w) = (-1 : Int) ^ w.val * amp d := by
    decide +kernel
  have bound : ∀ g : G, x (pq g) ≤ 1 ∧ y (pq g) ≤ 1 := by decide
  have h : (signal p q r s).val ≤ 1 := by
    rw [signal_eq, om, c3]
    rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (bound p).1 with e|e <;>
      rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (bound q).1 with f|f <;>
      rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (bound r).2 with g|g <;>
      simp [e,f,g,aa_le]
  simp only [nested]
  exact ⟨trivial,trivial,by rw [← signal_eq]; exact law _ _ h⟩

-- A genuine nonzero response function even on a device with trivial bulk.
theorem separation (i : Fin 4) :
    Blind measured ∧ ¬ TrivialOn gmul univ measured ∧
    Glue measured tt i beta ∧ TrivialOn gmul univ untwisted.bulk ∧
    ¬ Glue untwisted.bulk tt i beta ∧
    ∀ R : Reassociate, measured ≠ difference R := by
  rw [response_eq]
  refine ⟨controls.2.1, controls.2.2, (doubling i).2.2.1, flat _, (doubling i).1, ?_⟩
  intro R h
  exact controls.2.2 (h.symm ▸ path_flat R univ)

#print axioms extracted
#print axioms nested
#print axioms response_eq
#print axioms sign_action
#print axioms separation
end TwistStudy.Circuit
