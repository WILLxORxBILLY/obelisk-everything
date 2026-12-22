import Obelisk
open ObeliskV6.Bridges.FourStates
namespace Wiring
def rails (n : Nat) : S :=
  match n with
  | 0 => isS
  | 1 => neitherS
  | 2 => isNotS
  | _ => bothS
def code (s : S) : Nat :=
  match s with
  | (true,false) => 0
  | (false,false) => 1
  | (false,true) => 2
  | (true,true) => 3
abbrev P := Nat × Nat
def m (p : P) : P :=
  let q := R (rails p.1) (rails p.2)
  (code q.1, code q.2)
open ObeliskV6.Bridges.ToricDatum (over)
open ObeliskV6.Bridges.LadderSurface (chi)
abbrev Triple := Nat × Nat × Nat
def odd : List Nat := [1,3]
def even : List Nat := [0,2]
def front (y h : Nat) : Triple := if y == 1 then (1,1,h) else (h,3,3)
def receive (y h : Nat) : Triple := (y,h,y)
def charge (p : Triple) : S := fuse (rails p.1) (fuse (rails p.2.1) (rails p.2.2))
def chiPair (p : P) : Int := chi (over p.1) (over p.2)
def pair (p : P) : S := fuse (rails p.1) (rails p.2)
def defect (p : P) : S := if chiPair p == 0 then neitherS else bothS
theorem crossing_charge : pairs4.all (fun p =>
   pair (m p) == pair p && pair (Bq p) == fuse (pair p) (defect p) &&
   pair (Bqinv p) == fuse (pair p) (defect p)) = true := by decide
def go (q : Triple) (i : Int) : Triple :=
  let f := if i > 10 then m else if i < 0 then Bqinv else Bq
  let (a,b,c) := q
  if i.natAbs % 10 == 1 then
    let p := f (a,b)
    (p.1,p.2,c)
  else
    let p := f (b,c)
    (a,p.1,p.2)
def copy (p : Triple) (y : Nat) : Bool :=
  (p.1 == y && p.2.1 == y) || (p.1 == y && p.2.2 == y) || (p.2.1 == y && p.2.2 == y)
def letters : List Int := [1,-1,2,-2,11,12]
def next (p : Triple) : Triple :=
  if p.1 == p.2.1 then go p 2 else if p.2.1 == p.2.2 then go p (-1)
  else if go p 11 == p then go p 12 else go p 11
def allT : List Triple := L4.flatMap fun a => L4.flatMap fun b => L4.map fun c => (a,b,c)
def admissible (p : Triple) : Bool :=
  odd.contains p.1 && even.contains p.2.1 && odd.contains p.2.2
def settled (p : Triple) : Bool := go p 11 == p && go p 12 == p
set_option maxHeartbeats 1800000
theorem forced_first : odd.all (fun y => even.all (fun h =>
    let p := front y h
    (letters.filter fun i => go p i != p && copy (go p i) y) ==
      [if y == 1 then (2 : Int) else -1])) = true := by decide
theorem unique_two_states : odd.all (fun y => even.all (fun h =>
    let out := allT.filter (fun p => copy p y && charge p == rails h)
    (out.filter admissible == [receive y h]) && (out.filter settled == [front y h]))) = true := by decide
theorem cycle : odd.all (fun y => even.all (fun h =>
  let p := front y h
  let q := next p
  let r := next q
  let s := next r
  q == receive y (h ^^^ 2) && r == front y (h ^^^ 2) &&
    s == receive y h && next s == p)) = true := by decide
theorem forced_collision : odd.all (fun y => even.all (fun h =>
  let p := front y h
  letters.all (fun i => go p i == p || go p i == receive y (h ^^^ 2) ||
    go p i == (1,h,3)))) = true := by decide
theorem no_shorter : odd.all (fun y => even.all (fun h =>
  let p := front y h
  let t := receive y h
  p != t && letters.all (fun i => go p i != t && letters.all (fun j => go (go p i) j != t)))) = true := by decide
theorem not_readable : ¬ (∃ f : Triple → Bool, ∀ y h : Nat, (y=1 ∨ y=3) →
   (h=0 ∨ h=2) → f (next (front y h)) = false ∧ f (receive y h) = true) := by
  rintro ⟨f,h⟩
  have a := (h 1 0 (Or.inl rfl) (Or.inl rfl)).1
  have b := (h 1 2 (Or.inl rfl) (Or.inr rfl)).2
  change f (receive 1 2) = false at a
  rw [a] at b
  contradiction
open Obelisk.ExteriorField Obelisk.SharedPorts
theorem shared_square (y r w : Port Rat) :
    cross ⟨y,y⟩ ⟨y,r⟩ w = 2 * bracket y r * (bracket y w * bracket y w) :=
  cross_shared y y r w
theorem unique_port (y r w : Port Rat) :
    Wired ⟨y,y⟩ w ∧ Wired ⟨y,r⟩ w ↔ Coincide y w := by
  rw [wired_iff, wired_iff]
  exact ⟨fun h => h.1.elim id id, fun h => ⟨Or.inl h,Or.inl h⟩⟩
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms crossing_charge
#print axioms forced_first
#print axioms unique_two_states
#print axioms cycle
#print axioms forced_collision
#print axioms no_shorter
#print axioms not_readable
#print axioms shared_square
#print axioms unique_port
end Wiring
namespace Wiring
def yy (b : Bool) := if b then 3 else 1
def hh (b : Bool) := if b then 2 else 0
def o (b t : Bool) := front (yy b) (hh t)
def d (b t : Bool) := receive (yy b) (hh t)
def r (b t : Bool) : Triple := let (x,e,z) := o b t; (z,e,x)
def states (b : Bool) := [o b false,o b true,d b false,d b true,r b false,r b true]
def arrow (b : Bool) (u v : Triple) : Bool :=
  (states b).contains u && (states b).contains v && u != v &&
    letters.any (fun i => go u i == v)
theorem forced_out (b t : Bool) (v : Triple) (ok : arrow b (o b t) v = true) :
    v = d b (!t) := by
  have mem : (states b).contains v = true := by
    simp only [arrow,Bool.and_eq_true] at ok
    exact ok.1.1.2
  simp [states] at mem
  rcases mem with h|h|h|h|h|h <;> subst v <;> cases b <;> cases t <;>
    first | rfl | exact False.elim ((by decide : ¬ _ ) ok)
theorem forced_in (b t : Bool) (v : Triple) (ok : arrow b v (o b t) = true) :
    v = d b t ∨ v = d b (!t) := by
  have mem : (states b).contains v = true := by
    simp only [arrow,Bool.and_eq_true] at ok
    exact ok.1.1.1
  simp [states] at mem
  rcases mem with h|h|h|h|h|h <;> subst v <;> cases b <;> cases t <;>
    first | left; rfl | right; rfl | exact False.elim ((by decide : ¬ _) ok)
theorem forced_reuse (F : Triple → Triple) (b : Bool)
    (outward : ∀ t, arrow b (o b t) (F (o b t)) = true)
    (formed : ∀ t, ∃ p, arrow b p (o b t) = true ∧ F p = o b t)
    (noUndo : ∀ t, F (F (o b t)) ≠ o b t) :
    ∀ t, F (o b t) = d b (!t) ∧ F (d b t) = o b t := by
  intro t
  have firstStep := forced_out b t _ (outward t)
  refine ⟨firstStep, ?_⟩
  obtain ⟨p,allowed,eq⟩ := formed t
  rcases forced_in b t p allowed with a|a
  · exact a ▸ eq
  · exact False.elim (noUndo t (by rw [firstStep, ← a, eq]))
#print axioms forced_out
#print axioms forced_in
#print axioms forced_reuse
end Wiring
namespace Wiring
open Obelisk.ExteriorField Obelisk.SharedPorts Obelisk.Distinctions
def line (n : Nat) : Port Int :=
  match n with
  | 0 => is
  | 1 => neither
  | 2 => isNot
  | _ => both
def resp (p v : Port Int) : Port Int :=
  let a := bracket v (quarter p)
  let b := bracket p v
  ⟨a*p.u-b*(quarter p).u,a*p.v-b*(quarter p).v⟩
theorem reflected : pairs4.all (fun p =>
    let t := resp (line p.1) (line p.2)
    (t.u != 0 || t.v != 0) && bracket t (line (Bq p).1) == 0) = true := by decide
theorem forced_sign : odd.all (fun y => even.all (fun h =>
    bracket (quarter (line h)) (line (h ^^^ 2)) == 0 &&
    (Obelisk.ExteriorField.norm ⟨line y,line h⟩ == -1) &&
    (Obelisk.ExteriorField.norm ⟨line y,line y⟩ == 0))) = true := by decide
def adjCross (p : Triple) (v : Port Int) :=
  cross ⟨line p.1,line p.2.1⟩ ⟨line p.2.1,line p.2.2⟩ v
theorem cross_pattern : odd.all (fun y => even.all (fun h =>
   L4.all (fun u => ((adjCross (front y h) (line u) == 0) == (u == y)) &&
      adjCross (receive y h) (line u) == 0))) = true := by decide
def leftLink (p : Triple) := chiPair (p.1,p.2.1)
def rightLink (p : Triple) := chiPair (p.2.1,p.2.2)
theorem link_pattern : odd.all (fun y => even.all (fun h =>
    leftLink (front y h) == (if y == 1 then 0 else 1) &&
    rightLink (front y h) == (if y == 1 then 1 else 0) &&
    leftLink (receive y h) == 1 && rightLink (receive y h) == 1)) = true := by decide
#print axioms reflected
#print axioms forced_sign
#print axioms cross_pattern
#print axioms link_pattern
end Wiring
namespace Wiring
def power {α : Type} (F : α → α) (x : α) : Nat → α
  | 0 => x
  | n+1 => F (power F x n)
def returns {α : Type} (F : α → α) (x : α) := ∃ n, power F x (n+1) = x
theorem power_add {α : Type} (F : α → α) (x : α) (m n : Nat) :
    power F x (m+n) = power F (power F x m) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [← Nat.add_assoc, power, ih, power]
theorem cycle_injective {α : Type} (F : α → α) (u v : α)
    (hu : returns F u) (hv : returns F v) (eq : F u = F v) : u = v := by
  obtain ⟨m, pm⟩ := hu
  obtain ⟨n, pn⟩ := hv
  have same (k : Nat) : power F u (k+1) = power F v (k+1) := by
    induction k with
    | zero => exact eq
    | succ k ih => exact congrArg F ih
  have a := same m
  have b := same n
  rw [pm] at a
  rw [pn] at b
  have h := same ((m+1)+n)
  rw [Nat.add_assoc, power_add, pm, Nat.add_comm (m+1), power_add F v, pn, b, ← a] at h
  exact h.symm
theorem reaches_returns {α : Type} (F : α → α) (x : α) (k : Nat)
    (h : returns F x) : returns F (power F x k) := by
  obtain ⟨n,e⟩ := h
  exact ⟨n, by rw [← power_add, Nat.add_comm, power_add, e]⟩
def skipped (p : Triple) (i : Int) : Triple :=
  let r := go (p.1,p.2.2,p.2.1) i
  (r.1,r.2.2,r.2.1)
def bypass (b : Bool) (p : Triple) : List Triple :=
  let a : List Int := if b then [2,-2,12] else [1,-1,11]
  (a.map (go p)) ++ ([1,-1,11].map (skipped p))
def validDetour (b : Bool) (u v : Triple) : Bool :=
  v != u && (states b).contains v && (bypass b u).contains v
theorem confined (b t c : Bool) (v : Triple)
    (ok : validDetour b (if c then o b t else d b t) v = true) :
    v = r b false ∨ v = r b true := by
  have mem : (states b).contains v = true := by
    simp only [validDetour,Bool.and_eq_true] at ok
    exact ok.1.2
  simp [states] at mem
  rcases mem with h|h|h|h|h|h <;> subst v <;> cases b <;> cases t <;> cases c <;>
    first | left; rfl | right; rfl | exact False.elim ((by decide : ¬ _) ok)
theorem need_edge (F : Triple → Triple) (b t : Bool)
    (recur : ∀ i, returns F (o b i))
    (reached : ∃ i k, power F (o b i) k = d b t)
    (miss : ∀ i c, let u := if c = true then o b i else d b i
                   validDetour b u (F u) = true) : False := by
  obtain ⟨i,k,h⟩ := reached
  have hd := reaches_returns F _ k (recur i)
  rw [h] at hd
  have neq : o b false ≠ o b true := by cases b <;> decide
  have da : o b false ≠ d b t := by cases b <;> cases t <;> decide
  have db : o b true ≠ d b t := by cases b <;> cases t <;> decide
  have ab := mt (cycle_injective F _ _ (recur false) (recur true)) neq
  have ac := mt (cycle_injective F _ _ (recur false) hd) da
  have bc := mt (cycle_injective F _ _ (recur true) hd) db
  have x := confined b false true (F (o b false)) (miss false true)
  have y := confined b true true (F (o b true)) (miss true true)
  have z := confined b t false (F (d b t)) (miss t false)
  grind
#print axioms power_add
#print axioms cycle_injective
#print axioms reaches_returns
#print axioms confined
#print axioms need_edge
end Wiring
