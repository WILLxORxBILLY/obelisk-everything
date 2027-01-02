import Obelisk
namespace OrderAudit
set_option maxRecDepth 10000
set_option maxHeartbeats 8000000

abbrev Triple := Nat × Nat × Nat
def initial := [1,2,4,8,16,32,64,128]
def xs : List Nat :=
  [1,3,7,15,79,95,94,89,121,118,246,245,171,210,141,251,180,237,70,203,62,197,51,225,
   167,153,116,177,5,206,105,29,252,77,126,231,142,114,188,241,244,233,103,219,60,205,
   179,193,166,154,115,190,74,145,55,68,133,59,136,18,37,160,49,10,64,4,33,16,2,8,128,32]
def ys := xs.take 3 ++ ((xs.drop 39).take 19) ++ ((xs.drop 22).take 17) ++
  ((xs.drop 3).take 19) ++ xs.drop 58
def deck (w : List Nat) : List Triple :=
  (w.zip (w.drop 1 ++ w.take 1)).map fun (x,z) => (x,x ^^^ z,z)

-- An overapproximation: no consumption, no order or positivity restriction.
inductive Obtain (d : List Triple) : Nat → Prop
  | start (a) : a ∈ initial → Obtain d a
  | left {a b c} : (a,b,c) ∈ d → Obtain d b → Obtain d c → Obtain d a
  | mid {a b c} : (a,b,c) ∈ d → Obtain d a → Obtain d c → Obtain d b
  | right {a b c} : (a,b,c) ∈ d → Obtain d a → Obtain d b → Obtain d c

def test (u : Nat → Bool) (e : Triple) :=
  let a := u e.1
  let b := u e.2.1
  let c := u e.2.2
  (!a || !b || c) && (!a || !c || b) && (!b || !c || a)

theorem closed {d : List Triple} {u : Nat → Bool}
    (h : initial.all u = true) (c : d.all (test u) = true)
    {x} (hx : Obtain d x) : u x = true := by
  induction hx with
  | start a ha => exact List.all_eq_true.mp h a ha
  | left he _ _ hi hj | mid he _ _ hi hj | right he _ _ hi hj =>
    have t := List.all_eq_true.mp c _ he
    simp [test,hi,hj] at t
    exact t

def allowed (n : Nat) :=
  (201437820593152559863636141348701898605288457157727239645420674629656446398 : Nat).testBit n

theorem certificate : initial.all allowed = true ∧ (deck ys).all (test allowed) = true := by
  decide +kernel

theorem barrier {a} (h : Obtain (deck ys) a) : allowed a = true :=
  closed certificate.1 certificate.2 h

def Ready (d : List Triple) (a b c : Nat) :=
  (Obtain d a ∧ Obtain d b) ∨ (Obtain d a ∧ Obtain d c) ∨ (Obtain d b ∧ Obtain d c)
theorem noOrder : ¬ (∀ a b c, (a,b,c) ∈ deck ys → Ready (deck ys) a b c) := by
  intro h
  have w := h 15 64 79 (by decide +kernel)
  have no15 : ¬ Obtain (deck ys) 15 := fun e =>
    Bool.noConfusion ((barrier e).symm.trans (by decide +kernel : allowed 15 = false))
  have no79 : ¬ Obtain (deck ys) 79 := fun e =>
    Bool.noConfusion ((barrier e).symm.trans (by decide +kernel : allowed 79 = false))
  rcases w with h|h|h
  · exact no15 h.1
  · exact no15 h.1
  · exact no79 h.2

-- Readiness for all future additions of probes on the currently derivable charges.
open ObeliskSearch
theorem sameTests (d e : List Triple) :
    SameFuture (fun i x : Nat => i = x) (Obtain d) (Obtain e) ↔
    ∀ i, Obtain d i ↔ Obtain e i := by
  have h : Irredundant (fun i x : Nat => i = x) := by
    intro i j ne
    exact ⟨j,rfl,ne⟩
  rw [memory_iff h]
  simp [Hit]

-- Replay the original positions from scratch and compare the full charge triples.
abbrev Edge := Nat × Nat
def lap : List Edge := [(0,1),(1,2),(2,3),(3,6),(6,4),(4,0),(0,2),(2,5),
 (5,3),(3,7),(7,1),(1,0),(0,5),(5,4),(4,3),(3,6),(6,2),(2,0),
 (0,4),(4,1),(1,3),(3,7),(7,5),(5,0)]
def positive (a b : Nat) : Bool :=
  let rows := [102,121,193,130,34,211,167,108]
  let v := (List.range 8).foldl (fun m i =>
    if a.testBit i then m ^^^ rows.getD i 0 else m) 0
  (List.range 8).foldl (fun c i => c != (v.testBit i && b.testBit i)) false

def run : List Nat → List Edge → List Triple → Bool
  | v, [], [] => v == initial
  | v, (i,j)::w, e::es =>
    let a := v.getD i 0
    let b := v.getD j 0
    let c := a ^^^ b
    i < 8 && j < 8 && i != j && (a,b,c) == e && positive a b &&
      run (v.set j c) w es
  | _, _, _ => false

theorem original : run initial (lap ++ lap ++ lap) (deck xs) = true := by
  decide +kernel

-- On the two candidate decks the common inventory is the same observation.
def chosen (b : Bool) := if b then deck xs else deck ys
def sameInput (_ : Bool) := initial
theorem ambiguity : ¬ (∃ f : {y // ∃ x, sameInput x = y} → List Triple,
    ∀ x, f ⟨sameInput x,x,rfl⟩ = chosen x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have t := congrArg (fun l : List Triple => l.getD 2 (0,0,0)) (h true false rfl)
  exact (by decide +kernel : (chosen true).getD 2 (0,0,0) ≠
     (chosen false).getD 2 (0,0,0)) t

def supplies15 (b : Bool) : Prop := Obtain (chosen b) 15
theorem separates : supplies15 true ∧ ¬ supplies15 false := by
  constructor
  · have a : Obtain (deck xs) 1 := .start 1 (by decide)
    have b : Obtain (deck xs) 2 := .start 2 (by decide)
    have c : Obtain (deck xs) 3 := .right (by decide +kernel) a b
    have d : Obtain (deck xs) 7 := .right (by decide +kernel) c (.start 4 (by decide))
    exact Obtain.right (by decide +kernel) d (.start 8 (by decide))
  · intro h
    exact Bool.noConfusion ((barrier h).symm.trans (by decide +kernel : allowed 15 = false))

theorem repair {R : Type} (r : Bool → R) :
    (∃ f : {y // ∃ x, r x = y} → List Triple,
      ∀ x, f ⟨r x,x,rfl⟩ = chosen x) ↔ r true ≠ r false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have he := h true false e
    have hp : Obtain (chosen true) 15 := separates.1
    rw [he] at hp
    exact separates.2 hp
  · intro h x y e
    cases x <;> cases y <;> simp_all

theorem attain : ∃ f : {y // ∃ x, supplies15 x = y} → List Triple,
    ∀ x, f ⟨supplies15 x,x,rfl⟩ = chosen x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have a := separates.1
  have b := separates.2
  cases x <;> cases y <;> simp_all

#print axioms original
#print axioms ambiguity
#print axioms separates
#print axioms repair
#print axioms attain
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms closed
#print axioms certificate
#print axioms barrier
#print axioms noOrder
#print axioms sameTests
end OrderAudit
