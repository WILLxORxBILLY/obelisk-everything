import Quotient
namespace Blueprint18.Readout
open Blueprint18
set_option autoImplicit false

variable {V I J : Type} {plus : V → V → V} {g : V → V → Bool} {c : V}
  (F : Chart I plus g c) (G : Chart J plus g c)

/-- Addition expression. Every atom is public. -/
inductive Input (m : Nat)
  | split
  | unit
  | axis (i : Fin m)
  | sum (l r : Input m)

variable {m : Nat}

def value (add : V → V → V) (x u : V) (b : Nat → V) : Input m → V
  | .split => x
  | .unit => u
  | .axis i => b i.val
  | .sum l r => add (value add x u b l) (value add x u b r)

theorem express (x : V) (b : Nat → V) (y : V) (hy : Span plus x c b m y) :
    ∃ a : Input m, value plus x c b a = y := by
  induction hy with
  | first => exact ⟨.split,rfl⟩
  | second => exact ⟨.unit,rfl⟩
  | axis j hj => exact ⟨.axis ⟨j,hj⟩,rfl⟩
  | sum _ _ hu hv =>
    obtain ⟨l,rfl⟩ := hu
    obtain ⟨r,rfl⟩ := hv
    exact ⟨.sum l r,rfl⟩

/-- Coefficient read from the strict upper triangle, reflected as needed. -/
def lookupBit (t : Nat → Nat → Bool) (i j : Fin m) : Bool :=
  if i.val < j.val then t i.val j.val else
    if j.val < i.val then t j.val i.val else false

/-- A row evaluated against a sum of column directions. -/
def row (t : Nat → Nat → Bool) (i : Fin m) : Input m → Bool
  | .axis j => lookupBit t i j
  | .sum l r => row t i l ^^ row t i r
  | _ => false

/-- Public evaluation from measured triangle t only. -/
def evaluate (t : Nat → Nat → Bool) (w : Input m) : Input m → Bool
  | .axis i => row t i w
  | .sum l r => evaluate t w l ^^ evaluate t w r
  | _ => false

variable (x : V) (b : Nat → V) (t : Nat → Nat → Bool)
  (meas : ∀ i j, i < j → j < m → t i j = delta F G x (b i) (b j))

include meas in
theorem decodeRow (i : Fin m) (w : Input m) :
    row t i w = delta F G x (b i.val) (value plus x c b w) := by
  induction w with
  | split =>
    rw [value,swap]
    exact (bothRadicals F G x _).1.symm
  | unit =>
    rw [value,swap]
    exact (bothRadicals F G x _).2.symm
  | axis j =>
    simp only [row,value,lookupBit]
    split
    · exact meas _ _ ‹_› j.isLt
    · split
      · rw [swap]
        exact meas _ _ ‹_› i.isLt
      · have h : i.val = j.val := by omega
        rw [h,alternating]
  | sum l r hl hr =>
    rw [row,hl,hr,value,swap F G x (b i.val) (plus _ _),additive,
      swap F G x (b i.val),swap F G x (b i.val)]

include meas in
theorem decode (a w : Input m) :
    evaluate t w a = delta F G x (value plus x c b a) (value plus x c b w) := by
  induction a with
  | split => exact (bothRadicals F G x _).1.symm
  | unit => exact (bothRadicals F G x _).2.symm
  | axis i => exact decodeRow F G x b t meas i w
  | sum l r hl hr =>
    rw [evaluate,hl,hr,value,additive]

/- Correction by the reference cubic, computed entirely in public data. -/
include meas in
theorem recover (a w : Input m) :
    (evaluate t w a ^^ cubic G x (value plus x c b a) (value plus x c b w)) =
      cubic F x (value plus x c b a) (value plus x c b w) := by
  rw [decode F G x b t meas]
  simp [delta]

/-- Conversely, one observation with coded directions evaluates a whole
    pair of parity checks, in particular one coded row symbol. -/
def synth (add : V → V → V) (zero : V) (b : Nat → V) (s : List Nat) :=
  s.foldr (fun i acc => add (b i) acc) zero

theorem grid (zero : V) (hz : plus zero zero = zero) (r s : List Nat) :
    delta F G x (synth plus zero b r) (synth plus zero b s) =
      tally r (fun i => tally s (fun j => delta F G x (b i) (b j))) := by
  have vanishes (w : V) : delta F G x zero w = false := by
    have h := additive F G x zero zero w
    simpa [hz] using h
  have one (i : Nat) (q : List Nat) :
      delta F G x (synth plus zero b q) (b i) =
       tally q (fun j => delta F G x (b i) (b j)) := by
    induction q with
    | nil => exact vanishes _
    | cons j q ih =>
      change delta F G x (plus (b j) (synth plus zero b q)) _ = (_ ^^ _)
      rw [additive,ih,swap F G x (b j)]
      rfl
  induction r with
  | nil => exact vanishes _
  | cons i r ih =>
    change delta F G x (plus (b i) (synth plus zero b r)) _ = (_ ^^ _)
    rw [additive,ih,swap F G x (b i),one]
    rfl

#print axioms express
#print axioms decodeRow
#print axioms decode
#print axioms recover
#print axioms grid
end Blueprint18.Readout
