import TagsCert

/- The representative order is X,Y,a,...,l. X,Y,Z have masks 1,2,3.
   The first original leaf is false for X, true for Y. -/
namespace TagsRows
open Cert_Tags ObeliskDictionary SignedWord
set_option autoImplicit false

abbrev P := Fin 2 → Bool
abbrev W := SignedWord 1
abbrev Tag := Nat × Bool × Bool × Bool
def X : Tag := (1,false,false,false)
def Y : Tag := (2,false,true,false)
def node (s t : Tag) : Tag :=
  (6-s.1-t.1, s.2.1 ^^ t.2.1 ^^ (s.1 == t.1%3+1), s.2.2.1, true)
def turn (left : Bool) (c x : Tag) :=
  if x.1 == c.1 then x else if left then node c x else node x c

def rows :=
  let a := node X Y
  let b := node Y X
  let c := node X a
  let f := node Y b
  [X,Y,a,b,c,node X b,node Y a,f,node a Y,node b X,node X c,node Y f,node a c,node b f]
def signs := [alg_sX,alg_sY,alg_sa,alg_sb,alg_sc,alg_sd,alg_se,
  alg_sf,alg_sg,alg_sh,alg_si,alg_sj,alg_sk,alg_sl]
def code (p : P) := (p 0).toNat + 2*(p 1).toNat
def profile (t : Tag) : P :=
  [atomProfile 0, atomProfile 1, alg_a].getD (t.1-1) alg_a
def signed (t : Tag) : W :=
  let q := [alg_qX,alg_qY,alg_qa].getD (t.1-1) (one 1)
  if t.2.1 then mul (⟨fun _ => false,fun _ => false,2⟩ : W) q else q
def matchWords (ts : List Tag) (raw : List W) :=
  ts.length == raw.length && (ts.zip raw).all fun (t,w) => eqWord (signed t) w

theorem representatives :
    rows.length = 14 ∧ rows.Nodup ∧
    rows.map Prod.fst = case_rows.map code ∧
    rows.map (fun t => t.2.1) = signs ∧
    rows.map (fun t => t.2.2.1.toNat) = read_first ∧
    rows.map (fun t => t.2.2.2.toNat) = read_made ∧
    matchWords rows case_raw = true := by decide +kernel

def pairs := rows.flatMap fun u => (rows.filter fun v => u.1 != v.1).map fun v => (u,v)
theorem dictionary :
    pairs.length = 130 ∧
    (pairs.all fun (s,t) =>
      let u := node s t
      rows.contains u && pairD modelD (profile s) (profile t) &&
      code (turnProfile modelD (profile t) (profile s)) == u.1 &&
      eqWord (signed u) (mul (signed s) (signed t))) = true := by decide +kernel

def trial :=
  let c := node Y X
  let acted (l : Bool) := node (turn l c X) (turn l c Y)
  [turn false c (node X Y), acted false, acted true]

theorem witness :
    trial = [(3,false,false,true),(3,false,false,true),(3,false,true,true)] ∧
    trial.map Prod.fst = case_targets.map code ∧
    trial.map (fun t => t.2.1) = [alg_sa,alg_sr,alg_st] ∧
    trial.map (fun t => t.2.2.1.toNat) = read_routeFirst ∧
    trial.map (fun t => t.2.2.2) = [alg_ab,alg_df,alg_hm] ∧
    matchWords trial [alg_qa,alg_qr,alg_qt] = true := by decide +kernel

def fails (left : Bool) (c u v : Tag) :=
  turn left c (node u v) != node (turn left c u) (turn left c v)
def discrepancy (c u v : Tag) := c.1 != v.1 && c.2.2.1 != u.2.2.1

theorem carry : (rows.all fun c => pairs.all fun (u,v) =>
    !(fails false c u v) && fails true c u v == discrepancy c u v) = true := by
  decide +kernel

theorem count :
    (rows.map fun c => (pairs.filter fun (u,v) => discrepancy c u v).length).sum = 600 :=
  by decide +kernel

#print axioms representatives
#print axioms dictionary
#print axioms witness
#print axioms carry
#print axioms count
end TagsRows
