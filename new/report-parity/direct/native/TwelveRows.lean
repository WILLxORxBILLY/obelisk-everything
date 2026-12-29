import TwelveCert

/- Masks 1,2,3 stand for X,Y,Z. The last two fields of a reading
   are computed from an ordered tree after the meaning test. -/
namespace TwelveRows
open Cert_Twelve ObeliskDictionary SignedWord
set_option autoImplicit false

abbrev S := Nat × Bool × Bool
def X : S := (1,false,false)
def Y : S := (2,true,false)
def node (p q : S) : S :=
  let h := p.2.1 ^^ q.2.1
  (6-p.1-q.1,h ^^ (p.1 == q.1%3+1),p.2.2 ^^ q.2.2 ^^ h)
def turn (p q : S) := if p.1 == q.1 then p else node p q
def long (p q : S) := node p (node p (node q p))
def fails (p q : S) := node p q != long p q

def code (p : Fin 2 → Bool) := (p 0).toNat + 2*(p 1).toNat
def profile (s : S) := [atomProfile 0,atomProfile 1,alg_A].getD (s.1-1) alg_I
def signed (s : S) : SignedWord 1 :=
  let q := [alg_qX,alg_qY,alg_qZ].getD (s.1-1) (one 1)
  if s.2.1 ^^ (s.1 != 1) then mul (⟨fun _ => false,fun _ => false,2⟩ : SignedWord 1) q else q

def bs := [false,true]
def rows : List (S × S) := bs.flatMap fun u => bs.flatMap fun v =>
  let p : S := (1,u,false)
  let q : S := (2,v,false)
  [(p,q),(q,p)]
def matchesBits (f : S → S → S) (u a : List Nat) :=
  rows.map (fun (p,q) => ((f p q).2.1.toNat,(f p q).2.2.toNat)) = u.zip a

theorem nativeRows :
    rows.map (fun (p,_) => p.2.1.toNat) = read_p ∧
    rows.map (fun (_,q) => q.2.1.toNat) = read_q ∧
    matchesBits node read_directU read_directA ∧
    matchesBits (fun p q => node q p) read_innerU read_innerA ∧
    matchesBits (fun p q => node p (node q p)) read_middleU read_middleA ∧
    matchesBits long read_finalU read_finalA ∧
    rows.map (fun (p,q) => (fails p q).toNat) = read_delta ∧
    read_delta = [1,0,1,1,0,0,0,1] := by
  unfold matchesBits
  decide +kernel

theorem chosen :
    [node X Y,node Y X,long X Y,long Y X] =
      [(3,true,true),(3,false,true),(3,true,false),(3,false,false)] ∧
    [node X Y,node Y X].map Prod.fst = case_direct.map code ∧
    [long X Y,long Y X].map Prod.fst = case_longer.map code ∧
    eqWord alg_qU alg_qZ = true ∧ eqWord alg_qV alg_qB = true ∧
    eqWord (signed X) alg_qX = true ∧ eqWord (signed Y) alg_qY = true :=
  by decide +kernel

def states : List S := [1,2,3].flatMap fun i =>
  bs.flatMap fun u => bs.map fun a => (i,u,a)
def cells := states.flatMap fun s => (states.filter fun t => s.1 != t.1).map fun t => (s,t)
def generated :=
  let z11 := turn X Y
  let z01 := turn Y X
  let y00 := turn X z11
  let y11 := turn X z01
  let x01 := turn Y z11
  let x10 := turn Y z01
  let x11 := turn z11 Y
  let y01 := turn z01 X
  let z00 := turn X y00
  let z10 := turn X y11
  [X,x01,x10,x11,y00,y01,Y,y11,z00,z01,z10,z11]

theorem reached : generated = states ∧ generated.Nodup ∧ generated.length = 12 ∧
    cells.length = 96 := by decide +kernel

def grow (l : List S) :=
  (l.flatMap fun s => l.map (turn s)).eraseDups
theorem anyPair :
    (cells.all fun (p,q) => (grow (grow [p,q,node p q,node q p])).length == 12) = true :=
  by decide +kernel

def mate (s : S) : S := (s.1,!s.2.1,s.2.2)
def checkCell (s t : S) :=
  let r := node s t
  states.contains r && pairD modelD (profile s) (profile t) &&
  code (turnProfile modelD (profile t) (profile s)) == r.1 &&
  eqWord (signed r) (mul (signed s) (signed t)) &&
  node t s == mate r && mate r != r

theorem projection :
    (cells.all fun (s,t) => checkCell s t) = true := by decide +kernel

def four (f : S → S) (s : S) :=
  let d := f (f s)
  d != s && f (f d) == s
theorem periods :
    (cells.all fun (s,t) => four (node t) s && four (fun p => node p t) s) = true :=
  by decide +kernel

-- With either argument known, distinct active partners give distinct answers.
def partners (s : S) := states.filter fun t => s.1 != t.1
theorem makers :
    (states.all fun s =>
      ((partners s).map (node s)).eraseDups.length == 8 &&
      ((partners s).map (fun t => node t s)).eraseDups.length == 8) = true :=
  by decide +kernel

-- Three rotations with or without reflection. Last-bit shifts have even parity.
abbrev Sym := Nat × Bool × Bool × Bool
def syms : List Sym := [0,1,2].flatMap fun n => bs.flatMap fun o =>
  bs.flatMap fun a => bs.map fun b => (n,o,a,b)
def act (g : Sym) (s : S) : S :=
  let (n,o,a,b) := g
  let j := if o then 4-s.1 else s.1-1
  let w := if s.1 == 1 then a else if s.1 == 2 then b else a ^^ b
  (1+(n+j)%3,s.2.1 ^^ o,s.2.2 ^^ w)
def preserves (g : Sym) :=
  let f := act g
  (states.map f).eraseDups.length == 12 && states.all (fun s => states.contains (f s)) &&
  cells.all fun (s,t) => (f s).1 != (f t).1 && node (f s) (f t) == f (node s t)

theorem symmetry :
    syms.all preserves = true ∧
    (syms.map (fun g => (act g X,act g Y))).eraseDups.length = 24 ∧
    (syms.map (fun g => ((act g X).1,(act g Y).1))).eraseDups.length = 6 ∧
    (syms.map (fun g => act g X)).eraseDups.length = 12 := by decide +kernel

def patterns (f g : Bool) :=
  cells.filter fun (s,t) => fails s t == f && fails t s == g
theorem balance :
    (rows.map fun (s,t) => (patterns (fails s t) (fails t s)).length) =
    [24,24,24,24,24,24,24,24] := by decide +kernel

#print axioms nativeRows
#print axioms chosen
#print axioms reached
#print axioms anyPair
#print axioms projection
#print axioms periods
#print axioms makers
#print axioms symmetry
#print axioms balance
end TwelveRows
