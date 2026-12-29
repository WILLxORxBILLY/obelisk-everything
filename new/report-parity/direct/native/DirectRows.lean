import DirectCert

/- Ordered trees in the same order as Direct.obl. A mode is
   (keep the sign, mark x*y, mark y*x). The profile masks are 1,2,3. -/
namespace DirectRows
open Cert_Direct ObeliskDictionary SignedWord
set_option autoImplicit false

abbrev P := Fin 2 → Bool
abbrev W := SignedWord 1
abbrev Mode := Bool × Bool × Bool
abbrev S := Nat × Bool × Bool
def X : S := (1,false,true)
def Y : S := (2,false,true)
def full : Mode := (true,true,true)
def modes : List Mode := [false,true].flatMap fun s =>
  [(s,false,false),(s,true,false),(s,false,true),(s,true,true)]

def node (m : Mode) (u v : S) : S :=
  let xy := u.1 == 1 && v.1 == 2 && m.2.1
  let yx := u.1 == 2 && v.1 == 1 && m.2.2
  (6-u.1-v.1, m.1 && (u.2.1 ^^ v.2.1 ^^ (u.1 == v.1%3+1)),
    u.2.2 && v.2.2 && (xy || yx))

inductive Tree where
  | x | y | fire (p q : Tree)
open Tree
def bank : List Tree :=
  let a := fire Tree.x y
  let b := fire y Tree.x
  let d := fire Tree.x b
  let e := fire y a
  [Tree.x, y, a, fire Tree.x d, b, fire y e, e, fire y b, d, fire Tree.x a]

def eval (m : Mode) : Tree → S
  | Tree.x => X
  | y => Y
  | fire p q => node m (eval m p) (eval m q)
def valid : Tree → Bool
  | Tree.x | y => true
  | fire p q => valid p && valid q && (eval full p).1 != (eval full q).1

def leaf : Tree → Nat
  | Tree.x => 1 | y => 2 | fire _ _ => 0
def childLeaf (left : Bool) : Tree → Nat
  | Tree.x | y => 0
  | fire p q => leaf (if left then p else q)
def code (p : P) := (p 0).toNat + 2*(p 1).toNat
def profile (s : S) : P :=
  [atomProfile 0,atomProfile 1,alg_A].getD (s.1-1) alg_I
def word (s : S) : W :=
  let q := [alg_qX,alg_qY,alg_qA].getD (s.1-1) (one 1)
  if s.2.1 then mul (⟨fun _ => false,fun _ => false,2⟩ : W) q else q

theorem terms :
    bank.all valid = true ∧ bank.map leaf = case_leaf.map code ∧
    bank.map (childLeaf true) = case_leftLeaf.map code ∧
    bank.map (childLeaf false) = case_rightLeaf.map code ∧
    bank.map (fun p => (eval full p).1) = case_bank.map code ∧
    case_words.length = 10 ∧
    ((bank.zip case_words).all fun (p,q) => eqWord (word (eval full p)) q) = true :=
  by decide +kernel

def marks (m : Mode) := bank.map fun p => (eval m p).2.2.toNat
def signBits := [alg_sX,alg_sY,alg_sA,alg_sU,alg_sB,alg_sV,alg_sE,alg_sF,alg_sD,alg_sC]
theorem columns :
    modes.map marks = [read_m00,read_m10,read_m01,read_m11,
      read_m00,read_m10,read_m01,read_m11] ∧
    bank.map (fun p => (eval full p).2.1) = signBits := by decide +kernel

def tests (m : Mode) :=
  let f := node m
  (f X Y != f X (f X (f Y X)), f Y X != f Y (f Y (f X Y)))

theorem independent :
    (modes.all fun m => tests m == m.2) = true ∧
    eqWord alg_qA alg_qU = true ∧ eqWord alg_qB alg_qV = true := by decide +kernel

def states (m : Mode) := (bank.map (eval m)).eraseDups
def cells (m : Mode) := (states m).flatMap fun s =>
  ((states m).filter fun t => s.1 != t.1).map fun t => (s,t)
def checkCell (m : Mode) (s t : S) : Bool :=
  let r := node m s t
  (states m).contains r && pairD modelD (profile s) (profile t) &&
  code (turnProfile modelD (profile t) (profile s)) == r.1 &&
  (!m.1 || eqWord (word r) (mul (word s) (word t)))
theorem closure :
    (modes.all fun m => (cells m).all fun (s,t) => checkCell m s t) = true :=
  by decide +kernel

def sensitivity (m : Mode) :=
  ((cells m).filter fun (s,t) => node m s t != node m t s).length
theorem sizes :
    modes.map (fun m => (states m).length) = [5,6,6,6,8,9,9,10] ∧
    modes.map (fun m => (cells m).length) = [16,24,24,24,42,54,54,66] ∧
    modes.map sensitivity = [0,2,2,0,42,54,54,66] := by decide +kernel

def turn (m : Mode) (left : Bool) (c s : S) : S :=
  if c.1 == s.1 then s else if left then node m c s else node m s c
def preserved (m : Mode) (left : Bool) (c s t : S) :=
  let f := turn m left c
  f (node m s t) == node m (f s) (f t)
def seeds (m : Mode) (left : Bool) :=
  (cells m).all fun (s,t) => preserved m left X s t && preserved m left Y s t

theorem bothSeeds :
    (modes.all fun m => seeds m true && seeds m false) = true := by decide +kernel

#print axioms terms
#print axioms columns
#print axioms independent
#print axioms closure
#print axioms sizes
#print axioms bothSeeds
end DirectRows
