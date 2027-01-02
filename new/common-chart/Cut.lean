import Std
set_option maxHeartbeats 3000000

namespace Cut
abbrev V := BitVec 8
def odd (x : V) : Bool := x[0] ^^ x[1] ^^ x[2] ^^ x[3] ^^ x[4] ^^ x[5] ^^ x[6] ^^ x[7]
def read (x a : V) : Bool := odd (x &&& a)
def cheap (a b c d e : Bool) :=
  (((a && b) ^^ a ^^ e) && ((c && (b ^^ d)) ^^ b ^^ c ^^ d ^^ e)) ^^ b ^^ e
def robust (a b c d e : Bool) :=
  let g := a && (b ^^ d)
  let h := c && d
  let q := b ^^ c ^^ g ^^ h
  let u := a ^^ b ^^ d ^^ g
  let v := c ^^ d ^^ h
  let w := u ^^ v ^^ (u && v)
  q ^^ ((e ^^ b) && (q ^^ w))
def eval (f : Bool → Bool → Bool → Bool → Bool → Bool) (x : V) :=
  f (read x 4) (read x 1) (read x 2) (read x 32) (read x 8)
def target : List V := [24,72,88,96,132,144,152,205,219,242]
def other : List V := [20,40,56,75,93,96,98,120,144,248]
def view (x : V) := [read x 4,read x 1,read x 2,read x 32]
def sub (s t : List V) := (s.map view).all (fun p => (t.map view).contains p)
def step (a b : V) (x : V) := if read x a then x ^^^ b else x

theorem hidden : sub target other && sub other target := by decide +kernel
theorem two_answers : target.all (fun x => !(eval cheap x)) = true ∧
    other.any (eval cheap) = true := by decide +kernel
theorem accept_set : ∀ a b c d e : Bool,
    (!robust a b c d e) = ([0,1,8,12,16,19,22] : List Nat).contains
      (a.toNat + 2*b.toNat + 4*c.toNat + 8*d.toNat + 16*e.toNat) := by
  decide +kernel

def first : List V := [24,72,88,96,236,248,165,240,179,154]
def middle := first.map (step 42 61)
def last := middle.map (step 128 104)
def picked := first.take 4 ++ (last.drop 4).take 2 ++
              (middle.drop 6).take 2 ++ last.drop 8

theorem shifted : picked = target ∧
   [first,middle,last].all (fun t => t.any (eval robust)) = true := by
  decide +kernel
theorem back : (last.map (step 128 104)).map (step 42 61) = first := by
  decide +kernel

theorem blind {X Y : Type} (obs : X → Y) (ok : X → Bool) (s t : X)
  (agree : obs s = obs t) (diff : ok s ≠ ok t) :
  ¬ ∃ f : Y → Bool, ∀ x, f (obs x) = ok x := by
  rintro ⟨f,h⟩
  exact diff ((h s).symm.trans ((congrArg f agree).trans (h t)))

#print axioms hidden
#print axioms two_answers
#print axioms accept_set
#print axioms shifted
#print axioms back
#print axioms blind
end Cut
