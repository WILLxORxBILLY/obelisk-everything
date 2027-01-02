import Std
set_option autoImplicit false
set_option maxHeartbeats 4000000
namespace MasterIII

-- Accumulated coefficients of the unknown source, alpha and beta added to y.
structure Row where
  s : Bool
  a : Bool
  b : Bool
  deriving DecidableEq
def step (p r u v w : Bool) (z : Row) (i : Nat) : Row :=
  let x := u ^^ (p && z.a) ^^ (r && z.b)
  let a := v ^^ (p && z.s) ^^ z.b
  let b := w ^^ (r && z.s) ^^ z.a
  match i with
  | 0 => {z with s := z.s ^^ x}
  | 1 => {z with b := z.b ^^ b}
  | 2 => {z with a := z.a ^^ a}
  | _ => ⟨z.s, z.a ^^ (a ^^ b), z.b ^^ (a ^^ b)⟩

def eval (p r u v w : Bool) (xs : List Nat) : Row :=
  xs.foldl (step p r u v w) ⟨false,false,false⟩

theorem rotation (p r u v w : Bool) :
    eval p r u v w [0,2,0,2,1,0,2,0,2,3,0,2,0,3] =
    eval p r u v w (if p then (if r then [1,2] else [2,1]) else []) := by
  cases p <;> cases r <;> cases u <;> cases v <;> cases w <;> decide +kernel

-- If two computed words are involutions their commutator is a controlled AND.
theorem combine {X : Type} (r s : X → X) (hr : ∀ v, r (r v) = v)
    (hs : ∀ v, s (s v) = v) (a b : Bool) (x : X) :
    let u := if a then r else id
    let v := if b then s else id
    v (u (v (u x))) = if a && b then s (r (s (r x))) else x := by
  cases a <;> cases b <;> simp [hr x,hs x]

-- Abstract reversible meter when the hit survives its own turn.
theorem meter {X : Type} (f : X → X) (h : X → Bool) (stable : ∀ x, h (f x) = h x)
    (x : X) (m : Bool) : ((m ^^ h x) ^^ h (f x)) = m := by
  rw [stable]
  cases m <;> cases h x <;> decide

-- x0 and x1 track changes along the independent grade directions 1,7.
structure State where
  a : Bool
  c : Bool
  f : Bool
  r : Bool
  t : Bool
  e : Bool
  x0 : Bool
  x1 : Bool
  deriving DecidableEq

def a (z : State) : State :=
  {z with x0 := z.x0 ^^ z.a, f := z.f ^^ z.a, r := z.r ^^ z.a,
          t := z.t ^^ (!(z.a || z.c)), e := z.e ^^ z.f ^^ (z.a && z.r)}
def c (z : State) : State :=
  {z with x1 := z.x1 ^^ z.c, f := z.f ^^ z.c, e := z.e ^^ z.t ^^ ((!z.c) && z.f)}
def record (z : State) : State := {z with e := z.e ^^ (z.a && z.c)}
def back (z : State) : State :=
  {z with x0 := z.x0 ^^ (z.a && z.e), x1 := z.x1 ^^ (z.c && z.e),
          f := z.f ^^ ((z.a ^^ z.c) && z.e), r := z.r ^^ (z.a && z.e)}
def k (z : State) : State :=
  let q := back (record (back (record z)))
  {q with e := q.e ^^ (q.a && q.c && (!(q.f ^^ q.r)))}

theorem feedback (z : State) (legal : z.t = true → (z.a || z.c) = false) :
    k z = (if z.a && z.c then c (a z) else z) ∧ k (k z) = record z := by
  rcases z with ⟨i,j,f,r,t,e,x,y⟩
  cases i <;> cases j <;> cases t <;> cases e <;>
    simp_all [k,back,record,c,a] <;> cases f <;> cases r <;> simp_all

#print axioms rotation
#print axioms combine
#print axioms meter
#print axioms feedback
end MasterIII

namespace MasterIII
theorem quartet (i j k l : Bool) (dep : l = (i ^^ j ^^ k))
    (self : i = true) (others : j = false ∧ k = false ∧ l = false) : False := by
  simp_all
#print axioms quartet
end MasterIII

namespace MasterIII
-- Pairing a correction with the sum of the four augmented actors.
theorem reference (i j k l u v w z f : Bool)
    (rows : l = (i ^^ j ^^ k))
    (dual : ((i ^^ (u && f)) ^^ (j ^^ (v && f)) ^^ (k ^^ (w && f)) ^^ (l ^^ (z && f))) = true) :
    f = true ∧ (u ^^ v ^^ w ^^ z) = true := by
  cases f
  · cases i <;> cases j <;> cases k <;> simp_all
  · cases i <;> cases j <;> cases k <;> cases u <;> cases v <;> cases w <;> cases z <;> simp_all
#print axioms reference
end MasterIII
