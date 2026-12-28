import Signs

/-!
Represent the symmetric correction on each unordered active pair by a
separate bit in a Nat. A mask denotes the parity of its selected bits.
Compare the two multisets of nonzero linear forms, with multiplicity.
-/
namespace Signature
open Turns Signs Paths
set_option autoImplicit false
set_option maxHeartbeats 120000000
set_option maxRecDepth 100000

def coeff (x y : G) : Nat :=
  if B x y then 1 <<< (15 * min x.val y.val + max x.val y.val) else 0

def row (x y a : G) : Nat :=
  if B x y then
    coeff x y ^^^ coeff (T y x) a ^^^ coeff x a ^^^ coeff y a ^^^ coeff (T a x) (T a y)
  else 0

def direct : List Nat :=
  let gaps := List.finRange 15
  (gaps.flatMap fun x => gaps.flatMap fun y => gaps.map (row x y)).filter (· != 0)

def corner (j k l : Site) := coeff (edge j k) (edge j l)

def triangle (i j k : Site) : List Nat :=
  let a := corner i j k
  let b := corner j i k
  let c := corner k i j
  [a ^^^ b,a ^^^ b,a ^^^ c,a ^^^ c,b ^^^ c,b ^^^ c]

def pair (i j u v : Site) : List Nat :=
  let t := corner j u v ^^^ corner i u v
  let a := corner i j v
  let b := corner j i v
  let c := corner i j u
  let d := corner j i u
  List.replicate 2 (t ^^^ a ^^^ c) ++ List.replicate 2 (t ^^^ b ^^^ d) ++
  List.replicate 4 (t ^^^ a ^^^ d) ++ List.replicate 4 (t ^^^ b ^^^ c)

def tetra (i j k l : Site) : List Nat :=
  pair i j k l ++ pair i k j l ++ pair i l j k ++
  pair j k i l ++ pair j l i k ++ pair k l i j

def predicted : List Nat :=
  let sites := List.finRange 6
  sites.flatMap fun i => sites.flatMap fun j => sites.flatMap fun k =>
    if i < j ∧ j < k then triangle i j k ++
      (sites.flatMap fun l => if k < l then tetra i j k l else [])
    else []

-- The extra natural argument makes all recursive calls structural.
def merge : Nat → List Nat → List Nat → List Nat
  | 0,xs,ys => xs ++ ys
  | _+1,[],ys => ys
  | _+1,xs,[] => xs
  | n+1,x::xs,y::ys =>
    if x ≤ y then x :: merge n xs (y::ys) else y :: merge n (x::xs) ys

def arrange : Nat → List Nat → List Nat
  | 0,xs => xs
  | n+1,xs =>
    let k := xs.length / 2
    merge xs.length (arrange n (xs.take k)) (arrange n (xs.drop k))

theorem merge_perm (n : Nat) (xs ys : List Nat) : (merge n xs ys).Perm (xs ++ ys) := by
  induction n generalizing xs ys with
  | zero => exact .refl _
  | succ n ih =>
    match xs,ys with
    | [],ys => exact .refl _
    | x::xs,[] => simp [merge]
    | x::xs,y::ys =>
      rw [merge]
      split
      · exact (ih xs (y::ys)).cons x
      · exact ((ih (x::xs) ys).cons y).trans List.perm_middle.symm

theorem arrange_perm (n : Nat) (xs : List Nat) : (arrange n xs).Perm xs := by
  induction n generalizing xs with
  | zero => exact .refl _
  | succ n ih =>
    rw [arrange]
    exact (merge_perm _ _ _).trans (((ih _).append (ih _)).trans (by rw [List.take_append_drop]))

theorem census : direct.length = 1200 ∧ direct.Perm predicted := by
  have h : direct.length = 1200 ∧ arrange 11 direct = arrange 11 predicted := by decide +kernel
  refine ⟨h.1,(arrange_perm 11 direct).symm.trans ?_⟩
  rw [h.2]
  exact arrange_perm _ _

#print axioms merge_perm
#print axioms arrange_perm
#print axioms census
end Signature
