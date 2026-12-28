import Init

namespace OblPhase

structure Gaussian where
  re : Int
  im : Int
  deriving DecidableEq, Repr

def zero : Gaussian := ⟨0, 0⟩
def one : Gaussian := ⟨1, 0⟩
def iUnit : Gaussian := ⟨0, 1⟩

def add (a b : Gaussian) : Gaussian :=
  ⟨a.re + b.re, a.im + b.im⟩

def neg (a : Gaussian) : Gaussian :=
  ⟨-a.re, -a.im⟩

def mul (a b : Gaussian) : Gaussian :=
  ⟨a.re * b.re - a.im * b.im, a.re * b.im + a.im * b.re⟩

def conjugate (a : Gaussian) : Gaussian :=
  ⟨a.re, -a.im⟩

def normSq (a : Gaussian) : Nat :=
  a.re.natAbs * a.re.natAbs + a.im.natAbs * a.im.natAbs

def phase (p : Fin 4) : Gaussian :=
  match p.val with
  | 0 => one
  | 1 => iUnit
  | 2 => neg one
  | _ => neg iUnit

structure Matrix where
  a : Gaussian
  b : Gaussian
  c : Gaussian
  d : Gaussian
  deriving DecidableEq, Repr

def mm (u v : Matrix) : Matrix :=
  ⟨add (mul u.a v.a) (mul u.b v.c),
   add (mul u.a v.b) (mul u.b v.d),
   add (mul u.c v.a) (mul u.d v.c),
   add (mul u.c v.b) (mul u.d v.d)⟩

def adjoint (u : Matrix) : Matrix :=
  ⟨conjugate u.a, conjugate u.c, conjugate u.b, conjugate u.d⟩

def scale (s : Gaussian) (u : Matrix) : Matrix :=
  ⟨mul s u.a, mul s u.b, mul s u.c, mul s u.d⟩

def identity : Matrix := ⟨one, zero, zero, one⟩
def xGate : Matrix := ⟨zero, one, one, zero⟩
def zGate : Matrix := ⟨one, zero, zero, neg one⟩

structure Word where
  x : Bool
  z : Bool
  p : Fin 4
  deriving DecidableEq, Repr

def mulWord (u v : Word) : Word :=
  ⟨u.x ^^ v.x, u.z ^^ v.z, u.p + v.p + (if u.z && v.x then 2 else 0)⟩

def matrix (w : Word) : Matrix :=
  scale (phase w.p)
    (mm (if w.x then xGate else identity) (if w.z then zGate else identity))

def shiftPhase (w : Word) (p : Fin 4) : Word := { w with p := w.p + p }

def wordOne : Word := ⟨false, false, 0⟩
def wordMinusOne : Word := ⟨false, false, 2⟩
def xWord : Word := ⟨true, false, 0⟩
def zWord : Word := ⟨false, true, 0⟩
def ixWord : Word := shiftPhase xWord 1
def izWord : Word := shiftPhase zWord 1

def allWords : List Word :=
  [false, true].flatMap fun x =>
    [false, true].flatMap fun z =>
      ([0, 1, 2, 3] : List (Fin 4)).map fun p => ⟨x, z, p⟩

theorem matrixMatchesNormalForm :
    allWords.all (fun u => allWords.all fun v =>
      decide (matrix (mulWord u v) = mm (matrix u) (matrix v))) = true := by
  decide

theorem allLiftsUnitary :
    allWords.all (fun w => decide (mm (adjoint (matrix w)) (matrix w) = identity ∧
      mm (matrix w) (adjoint (matrix w)) = identity)) = true := by
  decide

def pair (u v : Word) : Bool := (u.z && v.x) ^^ (u.x && v.z)

theorem crossingSign :
    allWords.all (fun u => allWords.all fun v =>
      decide ((mulWord u v) = shiftPhase (mulWord v u) (if pair u v then 2 else 0))) =
      true := by
  decide

def lifts (a b : Word) : List Word :=
  [wordOne, wordMinusOne, a, shiftPhase a 2, b, shiftPhase b 2,
   mulWord a b, shiftPhase (mulWord a b) 2]

def dihedral : List Word := lifts xWord zWord
def quaternion : List Word := lifts ixWord izWord

def closed (ws : List Word) : Bool :=
  ws.all (fun a => ws.all fun b => decide (mulWord a b ∈ ws))

def squareIdentityCount (ws : List Word) : Nat :=
  (ws.filter fun w => decide (mulWord w w = wordOne)).length

theorem twoGroupsAndSquareObstruction :
    dihedral.Nodup ∧ quaternion.Nodup ∧
    closed dihedral = true ∧ closed quaternion = true ∧
    squareIdentityCount dihedral = 6 ∧ squareIdentityCount quaternion = 2 := by
  decide

theorem signsOfAllNonzeroLabels :
    ([xWord, zWord, mulWord xWord zWord].map fun a => (mulWord a a).p.val)
       = [0, 0, 2] ∧
    ([ixWord, izWord, mulWord ixWord izWord].map fun a => (mulWord a a).p.val)
       = [2, 2, 2] ∧
    allWords.all (fun w => decide (mulWord (shiftPhase w 2) (shiftPhase w 2) = mulWord w w))
       = true := by
  decide

def matrixUnits : List Matrix :=
  [⟨one, zero, zero, zero⟩, ⟨zero, one, zero, zero⟩,
   ⟨zero, zero, one, zero⟩, ⟨zero, zero, zero, one⟩]

def channel (w : Word) (rho : Matrix) : Matrix :=
  mm (mm (matrix w) rho) (adjoint (matrix w))

-- Checking the four matrix units suffices for every input by complex linearity.
set_option maxHeartbeats 6000000 in
theorem channelDoesNotObserveFourthRootPhase :
    allWords.all (fun w =>
      ([0, 1, 2, 3] : List (Fin 4)).all fun p =>
        matrixUnits.all fun e => decide (channel (shiftPhase w p) e = channel w e))
      = true := by
  decide

abbrev Amplitudes := Gaussian × Gaussian

def applyMatrix (u : Matrix) (v : Amplitudes) : Amplitudes :=
  (add (mul u.a v.1) (mul u.b v.2), add (mul u.c v.1) (mul u.d v.2))

def addVector (u v : Amplitudes) : Amplitudes := (add u.1 v.1, add u.2 v.2)

def negVector (u : Amplitudes) : Amplitudes := (neg u.1, neg u.2)

def normVector (v : Amplitudes) : Nat := normSq v.1 + normSq v.2

structure Branches where
  onlyLeft : Amplitudes
  onlyRight : Amplitudes
  deriving DecidableEq, Repr

def filterArm (left right : Word) (seed : Amplitudes) : Branches :=
  ⟨applyMatrix (matrix left) seed, applyMatrix (matrix right) seed⟩

structure Distribution where
  weight0 : Nat
  weight1 : Nat
  denominator : Nat
  deriving DecidableEq, Repr

-- The prepared branch amplitudes have a common sqrt(2) normalization. The
-- recombination has another sqrt(2), so its squared-norm denominator is 4.
def observeX (v : Branches) : Distribution :=
  ⟨normVector (addVector v.onlyLeft v.onlyRight),
   normVector (addVector v.onlyLeft (negVector v.onlyRight)), 4⟩

def observeZ (v : Branches) : Distribution :=
  ⟨normVector v.onlyLeft, normVector v.onlyRight, 2⟩

def observeXAfterDephasing (v : Branches) : Distribution :=
  let w := normVector v.onlyLeft + normVector v.onlyRight
  ⟨w, w, 4⟩

def basisZero : Amplitudes := (one, zero)
def basisOne : Amplitudes := (zero, one)

def squareExperiment (generator : Word) (seed : Amplitudes) : Branches :=
  filterArm wordOne (mulWord generator generator) seed

-- In each lift the two chronological orders arrive as opposite amplitudes.
def orderExperiment (a b : Word) (seed : Amplitudes) : Branches :=
  filterArm (mulWord b a) (mulWord a b) seed

theorem referenceSeparatesSquares :
    observeX (squareExperiment xWord basisZero) = ⟨4, 0, 4⟩ ∧
    observeX (squareExperiment ixWord basisZero) = ⟨0, 4, 4⟩ ∧
    observeX (squareExperiment xWord basisOne) = ⟨4, 0, 4⟩ ∧
    observeX (squareExperiment ixWord basisOne) = ⟨0, 4, 4⟩ := by
  decide

theorem orderSignalDoesNotSelectTheLift :
    observeX (orderExperiment xWord zWord basisZero) = ⟨0, 4, 4⟩ ∧
    observeX (orderExperiment ixWord izWord basisZero) = ⟨0, 4, 4⟩ := by
  decide

theorem removingCoherenceOrChangingTheReadout :
    observeZ (squareExperiment xWord basisZero) = ⟨1, 1, 2⟩ ∧
    observeZ (squareExperiment ixWord basisZero) = ⟨1, 1, 2⟩ ∧
    observeXAfterDephasing (squareExperiment xWord basisZero) = ⟨2, 2, 4⟩ ∧
    observeXAfterDephasing (squareExperiment ixWord basisZero) = ⟨2, 2, 4⟩ := by
  decide

-- An independent calculation of the literal H, CX, S backend recipes.
-- H is evaluated as its integer numerator. With two H gates, divide
-- the final amplitude by 2 and the output weights by 4.
inductive Gate where
  | hControl
  | sControl
  | cx

def applyGate (g : Gate) (v : Branches) : Branches :=
  match g with
  | .hControl =>
      ⟨addVector v.onlyLeft v.onlyRight,
       addVector v.onlyLeft (negVector v.onlyRight)⟩
  | .sControl =>
      ⟨v.onlyLeft, (mul iUnit v.onlyRight.1, mul iUnit v.onlyRight.2)⟩
  | .cx =>
      ⟨v.onlyLeft, (v.onlyRight.2, v.onlyRight.1)⟩

def emptyArm : Amplitudes := (zero, zero)

def runCircuit (gates : List Gate) (v : Branches) : Branches :=
  gates.foldl (fun state gate => applyGate gate state) v

def dihedralCircuit : List Gate :=
  [.hControl, .cx, .cx, .hControl]

def quaternionCircuit : List Gate :=
  [.hControl, .sControl, .cx, .sControl, .cx, .hControl]

def circuitReadout (gates : List Gate) (seed : Amplitudes) : Distribution :=
  let v := runCircuit gates ⟨seed, emptyArm⟩
  ⟨normVector v.onlyLeft, normVector v.onlyRight, 4⟩

theorem literalBackendAgrees :
    circuitReadout dihedralCircuit basisZero =
      observeX (squareExperiment xWord basisZero) ∧
    circuitReadout quaternionCircuit basisZero =
      observeX (squareExperiment ixWord basisZero) ∧
    circuitReadout dihedralCircuit basisOne =
      observeX (squareExperiment xWord basisOne) ∧
    circuitReadout quaternionCircuit basisOne =
      observeX (squareExperiment ixWord basisOne) := by
  decide

structure Direction where
  x : Int
  y : Int
  deriving DecidableEq

def shear (a : Direction) : Direction := ⟨a.x + a.y, a.y⟩
def bracket (a b : Direction) : Int := a.x * b.y - a.y * b.x
def dot (a b : Direction) : Int := a.x * b.x + a.y * b.y
def e : Direction := ⟨1, 0⟩
def f : Direction := ⟨0, 1⟩
def g : Direction := ⟨1, 1⟩

theorem bracketTableDoesNotDetermineAngles :
    ([e, f, g].flatMap fun a => [e, f, g].map fun b => bracket a b) =
      ([e, f, g].flatMap fun a => [e, f, g].map fun b => bracket (shear a) (shear b)) ∧
    dot e f = 0 ∧ dot (shear e) (shear f) = 1 ∧
    dot f f = 1 ∧ dot (shear f) (shear f) = 2 := by
  decide

#print axioms matrixMatchesNormalForm
#print axioms allLiftsUnitary
#print axioms crossingSign
#print axioms twoGroupsAndSquareObstruction
#print axioms signsOfAllNonzeroLabels
#print axioms channelDoesNotObserveFourthRootPhase
#print axioms referenceSeparatesSquares
#print axioms orderSignalDoesNotSelectTheLift
#print axioms removingCoherenceOrChangingTheReadout
#print axioms literalBackendAgrees
#print axioms bracketTableDoesNotDetermineAngles

end OblPhase
