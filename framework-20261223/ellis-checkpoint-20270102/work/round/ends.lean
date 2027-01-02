/- On step 234: a row of three items gives twelve ways. They are the arrows i -> j between four points (x = 0 -> 1, y = 1 -> 2, z = 2 -> 3, and all that turns make). -w is the arrow turned round. Two ways are other when they share just one point, and a turn by i -> j changes i and j over.
   A place holds each arrow or not: 4,096 states. The act: a thing w that is there without -w may turn its others if each meaning other to it is there with both arrows or not at all. "All of it": every w that may, does, at one beat.
   Is there just one end for each state? Is it its own way back? Are the number and the sum of arrows kept? What else is kept? -/
def arrows : List (Nat × Nat) := (List.range 4).flatMap fun i => (List.range 4).filterMap fun j => if i != j then some (i, j) else none
def idx (i j : Nat) : Nat := (arrows.findIdx? (· == (i, j))).getD 0
def has (s i j : Nat) : Bool := (s >>> idx i j) % 2 == 1
/-- may the pair i, j turn? -/
def may (s i j : Nat) : Bool := has s i j != has s j i && (List.range 4).all fun k => k == i || k == j || (has s i k == has s k i && has s j k == has s k j)
def swap (i j v : Nat) : Nat := if v == i then j else if v == j then i else v
/-- turn by i, j: all others change i and j over; the arrows between i and j stay -/
def turn (s i j : Nat) : Nat := arrows.foldl (fun t (a, b) => if has s a b then t ||| (1 <<< (if (a == i && b == j) || (a == j && b == i) then idx a b else idx (swap i j a) (swap i j b))) else t) 0
def pairs : List (Nat × Nat) := [(0,1), (0,2), (0,3), (1,2), (1,3), (2,3)]
def all (s : Nat) : Nat := (pairs.filter fun (i, j) => may s i j).foldl (fun t (i, j) => turn t i j) s
def allBack (s : Nat) : Nat := (pairs.reverse.filter fun (i, j) => may s i j).foldl (fun t (i, j) => turn t i j) s
def number (s : Nat) : Nat := (arrows.filter fun (a, b) => has s a b).length
def total (s : Nat) : List Int := (List.range 4).map fun v => arrows.foldl (fun t (a, b) => if has s a b then t + (if b == v then 1 else 0) - (if a == v then 1 else 0) else t) 0
def rank (rows : List (List Int)) : Nat := Id.run do   -- by a large prime
  let p : Int := 1000003; let mut m := rows.map fun r => r.map (· % p); let mut k := 0
  let inv := fun (a : Int) => (List.range 20).reverse.foldl (fun r k => let r := r * r % p; if (1000001 >>> k) % 2 == 1 then r * a % p else r) (1 : Int)
  for c in [0:12] do
    match m.find? fun r => r.getD c 0 != 0 with
    | none => pure ()
    | some r => let q := inv (r.getD c 0); let r := r.map (· * q % p); k := k + 1
                m := (m.map fun u => let f := u.getD c 0; List.zipWith (fun a b => (a - f * b) % p) u r).filter fun u => u.any (· != 0)
  return k
def main : IO Unit := do
  let mut moved := 0; let mut order := 0; let mut back := 0; let mut num := 0; let mut sum := 0; let mut many := 0; let mut diff : List (List Int) := []; let mut two := 0
  for s in [0:4096] do
    let t := all s
    if t != s then moved := moved + 1; let d := (List.range 12).map fun k => Int.ofNat ((t >>> k) % 2) - Int.ofNat ((s >>> k) % 2); if !diff.contains d then diff := d :: diff
    if allBack s == t then order := order + 1
    if all t == s then back := back + 1
    if number t == number s then num := num + 1
    if total t == total s then sum := sum + 1
    let ok := pairs.filter fun (i, j) => may s i j; if ok.length > 1 then many := many + 1
    if ok.length > 1 && t != s then two := two + 1
  IO.println s!"4096 states: {moved} change; same end in either order {order}; its own way back {back}; number kept {num}; sum of arrows kept {sum}; more than one may turn in {many}, and {two} of these change"
  IO.println s!"amounts kept by all changes: {12 - rank diff}"
