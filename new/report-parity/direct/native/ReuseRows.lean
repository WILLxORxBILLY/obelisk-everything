import DirectRows

/- Finite counterparts of Reuse.erase and one_use, on the eight
   generated tables attached to the verified Direct.obl columns. -/
namespace ReuseRows
open DirectRows
set_option autoImplicit false

def erase (m : Mode) (s : S) : S :=
  let f := turn m false X
  if s.1 == 3 then f (f (f (f s))) else s

def exceptional (s : S) := s.1 == 3 && s.2.2

def projectionTest (m : Mode) (s : S) :=
  let r := erase m s
  (states m).contains r && r == (s.1,s.2.1,s.2.2 && s.1 != 3) &&
  erase m r == r && ((r != s) == exceptional s)

theorem projection :
    (modes.all fun m => (states m).all (projectionTest m)) = true ∧
    modes.map (fun m => ((states m).filter exceptional).length) = [0,1,1,1,0,1,1,2] ∧
    modes.map (fun m => ((states m).map (erase m)).eraseDups.length) = [5,5,5,5,8,8,8,8] :=
  by decide +kernel

-- Row order in the native bank is X,Y,A,U,B,V,E,F,D,C.
theorem direct :
    (modes.all fun m =>
      let rows := bank.map (eval m)
      erase m (rows.getD 2 X) == rows.getD 3 Y &&
      erase m (rows.getD 4 X) == rows.getD 5 Y) = true := by decide +kernel

def alike (m : Mode) (s t : S) :=
  s.1 == t.1 && (states m).all fun u =>
    u.1 == s.1 ||
    (node m s u == node m t u && node m u s == node m u t)

theorem laterUse :
    (modes.all fun m => (states m).all fun s => alike m s (erase m s)) = true :=
  by decide +kernel

def overZ (m : Mode) := (states m).filter (fun s => s.1 == 3)
def oneTest (m : Mode) (s t : S) :=
  let same := node m s X == node m t X
  (same == alike m s t) && (same == (erase m s == erase m t))

theorem oneUse :
    (modes.all fun m => (overZ m).all fun s => (overZ m).all (oneTest m s)) = true :=
  by decide +kernel

def carriesTest (m : Mode) (c s t : S) :=
  let f := turn m false c
  let p := node m s t
  let lhs := f p
  let rhs := node m (f s) (f t)
  (f s).1 != (f t).1 && rhs == erase m lhs &&
    ((lhs != rhs) == (c.1 == 3 && p.2.2))

theorem discrepancy :
    (modes.all fun m => (states m).all fun c =>
      (cells m).all fun (s,t) => carriesTest m c s t) = true := by decide +kernel

def separates (m : Mode) :=
  ((overZ m).map (fun s => node m s X)).eraseDups.length == (overZ m).length
def carries (m : Mode) :=
  (states m).all fun c => (cells m).all fun (s,t) => preserved m false c s t

theorem criteria :
    modes.map separates = [true,false,false,false,true,false,false,false] ∧
    (modes.all fun m => (carries m == separates m) &&
      (carries m == (states m).all fun s => erase m s == s)) = true :=
  by decide +kernel

#print axioms projection
#print axioms direct
#print axioms laterUse
#print axioms oneUse
#print axioms discrepancy
#print axioms criteria
end ReuseRows
