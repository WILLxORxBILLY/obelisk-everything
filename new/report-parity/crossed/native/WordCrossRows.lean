import WordCrossCert
import GroupCross

/- Connect the displayed native word terms to the theorem's exact branches.
   The exporter materializes some inline list readings as literal bits. -/
namespace WordCrossRows
open ObeliskDictionary SignedWord Cert_WordCross
set_option autoImplicit false
abbrev W := SignedWord 1

def targets : List W := List.replicate 4 alg_aZp ++ List.replicate 8 alg_aXp
def atRow (w : List W) (k : Nat) := w.getD k (one 1)

def tests (a x y l r q : W) : Bool :=
  GroupCross.B x a && GroupCross.B x y && GroupCross.B y a &&
  !(GroupCross.B (mul x y) a) &&
  GroupCross.B (mul x a) (mul y a) &&
  eqWord y (mul x a) &&
  eqWord l (GroupCross.lhs a x y) &&
  eqWord r (GroupCross.rhs a x y) &&
  eqWord q (mul a a) &&
  eqWord l a && eqWord r (GroupCross.shift (!(signBit q)) a)

theorem rows :
    [case_actors,targets,case_prepared,case_left,case_right,case_squares].map List.length =
      [12,12,12,12,12,12] ∧
    ((List.range 12).all fun k =>
      tests (atRow case_actors k) (atRow targets k) (atRow case_prepared k)
        (atRow case_left k) (atRow case_right k) (atRow case_squares k)) = true := by
  decide +kernel

theorem bits :
    (case_left.zip case_right).map (fun (l,r) => signBit l ^^ signBit r) =
      fq_7_list ∧ case_squares.map signBit = fq_7_list.map Bool.not := by decide +kernel

theorem cell :
    eqWord alg_yXp alg_aJm = true ∧
    eqWord alg_lXp alg_aXp = true ∧ eqWord alg_rXp alg_aXm = true ∧
    eqWord alg_leftPlus (GroupCross.lhs alg_aXp alg_aZp alg_aJp) = true ∧
    eqWord alg_rightPlus (GroupCross.rhs alg_aXp alg_aZp alg_aJp) = true ∧
    eqWord alg_leftPlus alg_aXm = true ∧ eqWord alg_rightPlus alg_aXp = true := by
  decide +kernel

theorem changeActor :
    eqWord alg_lXp (GroupCross.lhs alg_aXi alg_aZp alg_yXp) = true ∧
    eqWord alg_fixedR (GroupCross.rhs alg_aXi alg_aZp alg_yXp) = true ∧
    eqWord alg_fixedR alg_aXp = true ∧
    eqWord alg_conjX alg_aZm = true ∧ eqWord alg_conjIX alg_aZm = true := by decide +kernel

def swapped (a x y l r : W) :=
  eqWord l (GroupCross.lhs a y x) && eqWord r (GroupCross.rhs a y x)

theorem bothOrders :
    swapped alg_aXp alg_aZp alg_yXp alg_swapLX alg_swapRX &&
    swapped alg_aZp alg_aXp alg_yZp alg_swapLZ alg_swapRZ &&
    swapped alg_aJp alg_aXp alg_yJp alg_swapLJ alg_swapRJ := by decide +kernel

#print axioms bothOrders
#print axioms rows
#print axioms bits
#print axioms cell
#print axioms changeActor
end WordCrossRows
