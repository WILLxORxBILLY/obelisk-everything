import Std
set_option maxHeartbeats 4000000
set_option maxRecDepth 10000
namespace Encounter
abbrev V := BitVec 8
def odd (x : V) : Bool := x[0] ^^ x[1] ^^ x[2] ^^ x[3] ^^ x[4] ^^ x[5] ^^ x[6] ^^ x[7]
def hit (x a : V) : Bool := odd (x &&& a)
def act (a b x : V) := if hit x a then x ^^^ b else x
def panel (x : V) := x &&& 47
def torn := (26 : V) &&& 5 ||| (act 2 41 26 &&& 42)
def root : List V := [26,102,106,126,158,164,180,201,223,240]
def roster : List V := [24,72,88,96,132,144,152,205,219,242]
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
  f (hit x 4) (hit x 1) (hit x 2) (hit x 32) (hit x 8)
theorem one : hit 26 2 ∧ act 2 41 26 = 51 ∧ act 2 41 51 = 26 ∧
    torn = panel 242 ∧ (root ++ root.map (act 2 41)).all (fun x => panel x != torn) ∧
    [cheap,robust].all (fun f => eval f 26 && eval f 51 && !(eval f torn)) := by
  decide +kernel
def first := roster.map (act 8 134)
def middle := first.map (act 16 97)
def last := middle.map (act 8 134)
theorem two : last = roster.map (act 16 97) ∧
    (List.zipWith (fun x y => (x &&& 121) ||| (y &&& 134)) first last) = roster ∧
    [first,middle,last].all (fun z => !z.contains 24 && z.any (eval robust)) := by
  decide +kernel

def leak (u v i j : V) :=
  (hit u i && hit v j) ^^ (hit u j && hit v i)
def alarm (u v : V) :=
  leak u v 30 19 || leak u v 27 21 || leak u v 25 22 || leak u v 28 23
def small (u v : V) := leak u v 31 17 || leak u v 26 18
def words := (List.range 32).map (BitVec.ofNat 8)
def ok (u v : V) :=
  (u &&& v) != 0 ||
  (alarm u v == (u != 0 && v != 0) &&
    (!([5,26,18,10,4,1,24] : List V).contains (u ||| v) ||
      small u v == (u != 0 && v != 0)))
theorem guards : words.all (fun u => words.all (ok u)) = true := by decide +kernel

-- Defect in one cross pairing. The last product vanishes by alternation.
theorem pair (b iu iv ju jv : Bool) :
    (b ^^ (iu && jv) ^^ (iv && ju)) = b ↔ ((iu && jv) ^^ (iv && ju)) = false := by
  cases b <;> cases iu <;> cases iv <;> cases ju <;> cases jv <;> decide

-- A safe component permits passage from any of its vertices to any next one.
-- Reach includes every intermediate vertex restriction and allows an empty path.
variable {X Q R : Type}
def Serve (reach : X → X → Prop) (reply : Q → X → R) (want : Q → R) :
    X → List Q → Prop
  | _, [] => True
  | x, q :: qs => ∃ y, reach x y ∧ reply q y = want q ∧ Serve reach reply want y qs
theorem simulate (inside : X → Prop) (reach : X → X → Prop)
    (reply : Q → X → R) (want : Q → R)
    (join : ∀ x y, inside x → inside y → reach x y)
    (cover : ∀ q, ∃ y, inside y ∧ reply q y = want q)
    (qs : List Q) (x : X) (hx : inside x) :
    Serve reach reply want x qs := by
  induction qs generalizing x with
  | nil => exact True.intro
  | cons q qs ih =>
    obtain ⟨y, hy, same⟩ := cover q
    exact ⟨y, join x y hx hy, same, ih y hy⟩

theorem noDecision {X Y : Type} (obs : X → Y) (ok : X → Bool) (x y : X)
    (same : obs x = obs y) (diff : ok x ≠ ok y) :
    ¬ ∃ f : Y → Bool, ∀ z, f (obs z) = ok z := by
  rintro ⟨f,h⟩
  exact diff ((h x).symm.trans ((congrArg f same).trans (h y)))
#print axioms one
#print axioms two
#print axioms guards
#print axioms pair
#print axioms simulate
#print axioms noDecision
def seed : List V := [57,72,96,121,132,147,186,205,241,249]
def good := seed.map (act 32 146)
def bad := seed.map (act 64 148)
def finish := bad.map (act 32 146)
theorem join : good.map (act 64 148) = finish ∧
    (good[2]? = some 242) ∧ finish[2]? = some 102 ∧
    (panel 242 = (((96 : V) &&& 5) ||| (102 &&& 42))) ∧
    [seed,bad,finish].all (fun z => z.all (fun x => panel x != panel 242)) ∧
    [96,242,244,102].all (fun x => hit x 32 && hit x 64) := by decide +kernel

-- Individual order information cannot be erased when visited sets separate orders.
theorem storeInjective {Order Code Query : Type}
    (store : Order → Code) (visited : Order → Query → Bool)
    (separates : ∀ i j, i ≠ j → ∃ q, visited i q ≠ visited j q)
    (decode : Code → Query → Bool) (works : ∀ i q, decode (store i) q = visited i q) :
    Function.Injective store := by
  intro i j same
  by_cases e : i = j
  · exact e
  · obtain ⟨q,hq⟩ := separates i j e
    exact False.elim (hq ((works i q).symm.trans ((congrArg (fun c => decode c q) same).trans (works j q))))
#print axioms join
#print axioms storeInjective
end Encounter
