import Obelisk.Recovery
namespace Panel
set_option maxHeartbeats 18000000
set_option maxRecDepth 16000

-- A transition from a non-K mode to a K mode, in the central sign basis.
-- j is true for J, otherwise the neutral label is A or B according to i.
-- h,k are antisymmetric-mode flags. The two lifts cancel neutral
-- transitions when b is true. Equal-charge transitions never contribute.
abbrev Edge := Bool × Bool × Bool × Bool
def s (b : Bool) : Int := if b then -1 else 1
def coeff (a b z : Bool) (e : Edge) : Int :=
  let j := e.1
  let i := e.2.1
  let h := e.2.2.1
  let k := e.2.2.2
  if b && !j then 0 else
  s (((if j then !b else a ^^ i) && h) ^^ (!b && k) ^^ (!j && z))
def phase (t l a b z : Bool) (e : Edge) : Bool :=
  let j := e.1
  let i := e.2.1
  let h := e.2.2.1
  let k := e.2.2.2
  let m := z ^^ (l && b)
  let x := (j && m) ^^ (h && ((if j then b else a) ^^ (j || i)))
  let y := m ^^ t ^^ (k && !b)
  x ^^ y
theorem twirl : ∀ a b z j i h k : Bool,
    let e : Edge := (j,i,h,k)
    (s (phase false false a b z e) + s (phase false true a b z e)) -
      (s (phase true false a b z e) + s (phase true true a b z e)) =
    4 * coeff a b z e := by decide +kernel
theorem type_one : ∀ a z j i h k : Bool,
    coeff a true z (j,i,h,k) = coeff false true false (j,i,h,k) := by decide +kernel
theorem relation : ∀ j i h k : Bool,
    let e : Edge := (j,i,h,k)
    coeff false false false e + coeff false false true e =
    coeff true false false e + coeff true false true e := by decide +kernel

-- The read is any linear combination of edge coefficients. Only
-- additivity at zero and cancellation are needed, including real weights.
variable {R : Type}
def Plus (x y : Edge → Int) := fun e => x e + y e
theorem four (L : (Edge → Int) → R) (zero : R)
    (cancel : ∀ x y, L x = zero → (L (Plus x y) = zero ↔ L y = zero))
    (h0 : L (coeff false false false) = zero)
    (h1 : L (coeff false false true) = zero)
    (h2 : L (coeff true false false) = zero)
    (h4 : L (coeff false true false) = zero) :
    ∀ a b z, L (coeff a b z) = zero := by
  have r : Plus (coeff false false false) (coeff false false true) =
      Plus (coeff true false false) (coeff true false true) := by
    funext e; exact relation e.1 e.2.1 e.2.2.1 e.2.2.2
  have g := (cancel _ _ h0).mpr h1
  rw [r] at g
  have h3 := (cancel _ _ h2).mp g
  intro a b z
  cases b
  · cases a <;> cases z
    · exact h0
    · exact h1
    · exact h2
    · exact h3
  · have k : coeff a true z = coeff false true false := by
      funext e; exact type_one a z e.1 e.2.1 e.2.2.1 e.2.2.2
    rw [k,h4]

-- Edges J+ K+, J+ K-, A+ K+, A- K+ respectively.
abbrev W := Int × Int × Int × Int
def val (w : W) (a b z : Bool) : Int :=
  w.1 * coeff a b z (true,false,false,false) +
  w.2.1 * coeff a b z (true,false,false,true) +
  w.2.2.1 * coeff a b z (false,false,false,false) +
  w.2.2.2 * coeff a b z (false,false,true,false)
def read (w : W) (n : Fin 5) :=
  match n.val with
  | 0 => val w false false false
  | 1 => val w false false true
  | 2 => val w true false false
  | 3 => val w true false true
  | _ => val w false true false
def witnesses : List W :=
  [(1,1,0,0),(1,-1,2,0),(1,-1,-2,0),(1,-1,0,2),(1,-1,0,-2),
   (0,0,1,1),(0,0,1,-1)]
def defeats (i j k : Fin 5) (w : W) :=
  read w i == 0 && read w j == 0 && read w k == 0 &&
    ([0,1,2,3,4] : List (Fin 5)).any (fun t => read w t != 0)
theorem no_three : ∀ i j k : Fin 5, witnesses.any (defeats i j k) = true := by decide +kernel
theorem admissible : witnesses.all (fun w =>
    w.1.natAbs + w.2.1.natAbs + w.2.2.1.natAbs + w.2.2.2.natAbs < 8) = true := by decide +kernel
end Panel
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Panel.twirl
#print axioms Panel.type_one
#print axioms Panel.relation
#print axioms Panel.four
#print axioms Panel.no_three
#print axioms Panel.admissible
