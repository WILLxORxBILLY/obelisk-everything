import RoundCert

/- X,Y,Z in this file have coordinate masks 1,2,3. Every target step
   evaluates the archived turnProfile. The residue only reads its tree. -/
namespace RoundRows
open Cert_Round ObeliskDictionary SignedWord
set_option autoImplicit false
abbrev P := Fin 2 → Bool
abbrev W := SignedWord 1
abbrev S := P × Nat
abbrev T := turnProfile modelD
abbrev B := pairD modelD
def x : P := atomProfile 0
def y : P := atomProfile 1
def code (p : P) := (p 0).toNat + 2*(p 1).toNat
def pack (s : S) := (code s.1,s.2)
def reverseBit (a b : P) := B (T x (T y a)) b
def readNode (m : Nat) (u v : S) : S :=
  let r := (reverseBit u.1 v.1).toNat
  let bonus := if m = 3 then 1+r else r
  let tag := (2*m + bonus - u.2 - v.2) % m
  (T v.1 u.1, if B u.1 v.1 then tag else u.2)

def nodes (m : Nat) :=
  let f := readNode m
  let a := (x,0)
  let b := (y,0)
  let ab := f a b
  let c := f b a
  let ac := f a c
  let bc := f b c
  [ab,c,ac,bc,f ab c,f ac bc,f b ab]

def profiles := [alg_Z,alg_C,alg_XC,alg_YC,alg_L,alg_R,alg_back]
def threes := [alg_uv3,alg_c3,alg_xc3,alg_yc3,alg_uv3,alg_r3,alg_back3]
def fours := [alg_uv4,alg_c4,alg_xc4,alg_yc4,alg_uv4,alg_r4,alg_back4]
def three (p : P) := code p - 1
def four (w : W) := w.phase.val

theorem witness :
    (nodes 3).map pack = profiles.zipWith (fun p t => (code p,three t)) threes ∧
    (nodes 4).map pack = profiles.zipWith (fun p t => (code p,four t)) fours ∧
    threes.map three = [1,2,0,2,1,0,0] ∧ fours.map four = [0,1,0,3,0,2,0] ∧
    profiles.map code = [3,3,2,1,3,3,1] := by decide +kernel

def steps (m : Nat) (u v : S) : Nat → S
  | 0 => u
  | n+1 => readNode m (steps m u v n) v
def trace (m : Nat) :=
  (List.range (2*m+1)).map fun n => pack (steps m (x,0) (y,0) n)

theorem nativePeriods :
    trace 3 = (case_sites3 ++ [alg_p6]).zipWith (fun p t => (code p,three t))
      (case_tags3 ++ [alg_t6]) ∧
    trace 4 = (case_sites4 ++ [alg_p8]).zipWith (fun p t => (code p,four t))
      (case_tags4 ++ [alg_f8]) := by decide +kernel

def base := [x,y,alg_Z]
def readings (m : Nat) := base.flatMap fun p => (List.range m).map fun i => (p,i)
def pairs (m : Nat) := (readings m).flatMap fun u =>
  ((readings m).filter (fun v => B u.1 v.1)).map fun v => (u,v)
def checkPair (m : Nat) (u v : S) :=
  let f := readNode m
  let a := f u v
  pack a != pack (f v u) && pack (f v a) == pack u &&
  ((List.range (2*m)).all fun n =>
    (pack (steps m u v (n+1)) == pack u) == (n+1 == 2*m))

theorem allThree : (pairs 3).length = 54 ∧
    ((pairs 3).all fun (u,v) => checkPair 3 u v) = true := by decide +kernel
theorem allFour : (pairs 4).length = 96 ∧
    ((pairs 4).all fun (u,v) => checkPair 4 u v) = true := by decide +kernel

def signed (s : S) : W :=
  let q := [alg_qX,alg_qY,alg_qZ].getD (code s.1 - 1) (one 1)
  if s.2 % 2 == 1 then mul (⟨fun _ => false,fun _ => false,2⟩ : W) q else q

theorem signProjection :
    ((pairs 4).all fun (u,v) =>
      eqWord (signed (readNode 4 u v)) (mul (signed u) (signed v))) = true :=
  by decide +kernel

def covered (m : Nat) :=
  let other := (List.range (2*m)).map fun n => pack (steps m (y,0) (x,0) n)
  (readings m).all fun s => (trace m ++ other).contains (pack s)

theorem reached : covered 3 = true ∧ covered 4 = true := by decide +kernel

theorem signFibres : ((readings 4).all fun u =>
    ((readings 4).filter fun v => eqWord (signed u) (signed v)).length == 2) = true :=
  by decide +kernel

#print axioms reached
#print axioms signFibres
#print axioms witness
#print axioms nativePeriods
#print axioms allThree
#print axioms allFour
#print axioms signProjection
end RoundRows
