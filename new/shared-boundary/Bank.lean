import SingleStar
import Window
import Stuck
open ObeliskUnified ObeliskDictionary Preservation Routing
namespace Bank
open SingleStar Cert_Star
def bits (v : V) := [v 0,v 1,v 2,v 3]
theorem complete :
    (case_start.map bits).length = 16 ∧
    ∀ p q r s : Bool, [p,q,r,s] ∈ case_start.map bits := by decide

-- Direct link between the general turn computation and the readings printed by .obl.
def col (w : List V) := case_start.map (fun v => (put (run modelD v w)).toNat)
theorem columns :
    col [] = read_initial ∧ case_start.map (fun v => (wanted v).toNat) = read_need ∧
    col [leaf 0] = read_ux ∧ col [leaf 1] = read_uy ∧
    col [leaf 0,leaf 1] = read_uxy ∧ col [leaf 1,leaf 0] = read_uyx ∧
    col [leaf 0,a,leaf 1] = read_uxay ∧ col [leaf 1,a,leaf 0] = read_uyax := by decide

-- The hypothesis Remote is precisely the absence of the a coefficient.
theorem remote_iff (s : V) : Remote s ↔ s 0 = false := by
  have table : ∀ b c d e : Bool,
      let u : V := fun i => [b,c,d,e].getD i.val false
      pairD modelD u alg_xyz = b := by decide
  have eq : s = (fun i => [s 0,s 1,s 2,s 3].getD i.val false) := by
    funext i
    rcases (by decide : ∀ i : Fin 4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) i with h|h|h|h <;>
      rw [h] <;> rfl
  unfold Remote
  have e := table (s 0) (s 1) (s 2) (s 3)
  exact (congrArg (fun u => pairD modelD u alg_xyz) eq |>.trans e) ▸ Iff.rfl

-- All words up to length three using exactly the four star generators.
def image (w : List (Fin 4)) :=
  List.ofFn (profileAt modelD (pull modelD a (w.map atomProfile)))
theorem classify (w : List (Fin 4)) :
    Covers (fun v => put (run modelD v (w.map atomProfile))) wanted ↔
      image w = List.ofFn (profileAt modelD alg_xy) := by
  unfold put wanted
  rw [transport_iff modelD modelD_valid.1 a alg_xy ⟨leaf 0,by decide⟩]
  unfold image
  constructor
  · intro h
    apply congrArg List.ofFn
    funext j
    have test : ∀ u : V, pairD modelD u (atomProfile j) = profileAt modelD u j := by
      intro u
      rcases (by decide : ∀ i : Fin 4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) j with k|k|k|k <;>
        rw [k] <;> simp [pairD, List.finRange_succ, atomProfile]
    exact (test _).symm.trans ((h _).trans (test _))
  · intro e v
    have eq : profileAt modelD (pull modelD a (List.map atomProfile w)) = profileAt modelD alg_xy := by
      funext i
      have k := congrArg (fun t : List Bool => t[i.val]?) e
      simpa only [List.getElem?_ofFn, i.isLt, ↓reduceDIte, Option.some.injEq] using k
    unfold pairD
    rw [eq]

theorem shortest :
    let q := List.ofFn (profileAt modelD alg_xy)
    image [] ≠ q ∧ (∀ i, image [i] ≠ q) ∧ (∀ i j, image [i,j] ≠ q) ∧
    (∀ i j k, image [i,j,k] = q ↔
      (i = 1 ∧ j = 0 ∧ k = 2) ∨ (i = 2 ∧ j = 0 ∧ k = 1)) := by decide

theorem possible : ∀ v : V, put (run modelD v [leaf 0,a,leaf 1]) = wanted v := by
  have h := (classify [1,0,2]).mpr ((shortest.2.2.2 1 0 2).mpr (.inl ⟨rfl,rfl,rfl⟩))
  exact (Preservation.one_bit _ _ ⟨leaf 0,by decide⟩ ⟨alg_o,by decide,by decide⟩).mp h

-- A simultaneous meeting receives the current emission before it takes
-- the next input. Three turns use the fourth read in this API.
theorem readback (v : V) :
    ((endpoint modelD a).meets (Boundary.test Bool a) 4 (v,([leaf 0,a,leaf 1],none))).2 =
      ([],some (wanted v)) := by
  refine (Boundary.last (endpoint modelD a) a [leaf 0,a,leaf 1] v none).trans ?_
  rw [replies]
  exact congrArg (fun b => ([],some b)) (possible v)

#print axioms complete
#print axioms columns
#print axioms remote_iff
#print axioms classify
#print axioms shortest
#print axioms possible
#print axioms readback
end Bank
