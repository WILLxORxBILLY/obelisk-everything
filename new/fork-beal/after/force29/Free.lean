import Std

/-! Local all-input identities for the free-coordinate proof.
See Free.md for the degree, rank and counting arguments. -/
namespace Free29

theorem privateMask (t u tail : Bool) :
    (((!u) ^^ (t && u) ^^ t) && tail) = ((!t) && (!u) && tail) := by
  revert t u tail
  decide

theorem shiftedProduct (p q a b : Bool) :
    (((p ^^ a) && (q ^^ b)) ^^ (p && q)) =
    ((a && q) ^^ (b && p) ^^ (a && b)) := by
  revert p q a b
  decide

theorem smallerClass (r s larger : Bool)
    (h : s = true) (g : (r ^^ (s && larger)) = true) :
    (r ^^ (s && (!larger))) = false := by
  revert r s larger
  decide

def mask (x y : Bool) := (!x) && (!y)

def receipt (u v p q z : Bool) :=
  let t := mask p q
  let f := mask u v
  let x := (t ^^ f) && z
  let y := (t ^^ f) && (u ^^ p ^^ t)
  let w := (y ^^ t) && (v ^^ q ^^ z)
  (t,f,x,y,w)

def decode (t f x y w : Bool) :=
  if t = f then
    if t then some (false,false,false,false,w) else none
  else
    let first := y ^^ t
    let second := if first then w ^^ x else true
    if t then some (first,second,false,false,x)
    else some (false,false,first,second,x)

theorem exact (u v p q z : Bool) :
    (let (t,f,x,y,w) := receipt u v p q z
     decode t f x y w) =
    if mask u v || mask p q then some (u,v,p,q,z) else none := by
  revert u v p q z
  decide

end Free29
#print axioms Free29.privateMask
#print axioms Free29.shiftedProduct
#print axioms Free29.smallerClass
#print axioms Free29.exact
