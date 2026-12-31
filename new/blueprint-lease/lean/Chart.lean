import Capture
namespace Blueprint20
set_option autoImplicit false
variable {r : Nat} {B : Pairing r}

theorem transportPairing (h : Form B) (as : List (W r)) (x y : W r) :
    B (chain B as x) (chain B as y) = B x y := by
  induction as generalizing x y with
  | nil => rfl
  | cons a as ih =>
    change B (chain B as (turn B a x)) (chain B as (turn B a y)) = _
    have left (u v w : W r) : B (u ^^^ v) w = (B u w ^^ B v w) := by
      rw [h.sym _ w,h.linear,h.sym w u,h.sym w v]
    rw [ih]
    cases p : B a x <;> cases q : B a y <;>
      simp [turn,p,q,left,h.linear,h.sym x a,h.alt]

/-- The forward dual always works on the left when the right call used
    the inverse. Thus the inverse dual also covers non-involutive lifts. -/
theorem dualInverse (h : Form B) (as : List (W r)) (v x : W r) :
    B (chain B as.reverse v) x = B v (chain B as x) := by
  have u := transportPairing h as.reverse v (chain B as x)
  rw [undo h as] at u
  exact u

theorem duality (h : Form B) (as : List (W r))
    (invol : ∀ x, chain B as (chain B as x) = x)
    (v x : W r) : B (chain B as v) x = B v (chain B as x) := by
  have u := transportPairing h as v (chain B as x)
  rw [invol] at u
  exact u

theorem sealedDual (h : Form B) (as : List (W r)) (vs : List (W r)) (x y z : W r) :
    triple B x y z (vs.map (chain B as.reverse)) =
      triple B (chain B as x) (chain B as y) (chain B as z) vs := by
  induction vs with
  | nil => rfl
  | cons v vs ih => simp only [List.map_cons,triple,ih,dualInverse h]

section
variable {ι : Type} [DecidableEq ι]
abbrev Coord (ι : Type) := ι × Bool

/-- The scalar entry of F = I + U A Uᵀ, at row p and captured column v. -/
def entry (A : ι → ι → Bool) (v p : Coord ι) :=
  decide (p = v) ^^ A p.1 v.1

def pairs : List ι → List (Coord ι)
  | [] => []
  | k::t => (k,false)::(k,true)::pairs t

theorem pairBlock (A : ι → ι → Bool) (diag : ∀ i, A i i = false)
    (i j k : ι) (diff : i ≠ j) (vs : List (Coord ι)) :
    triple (entry A) (i,false) (i,true) (j,false) ((k,false)::(k,true)::vs) =
      ((if j = k then A i j else false) ^^
        triple (entry A) (i,false) (i,true) (j,false) vs) := by
  by_cases p : i = k
  · subst k
    simp [triple,entry,Ne.symm diff,diag]
  by_cases q : j = k
  · subst k
    simp [triple,entry,diff,diag]
  simp [triple,entry,p,q]

/-- Every measured off-diagonal bit from a single scalar reply. -/
theorem triangular (A : ι → ι → Bool) (diag : ∀ i, A i i = false)
    (i j : ι) (diff : i ≠ j) (ks : List ι) (nd : ks.Nodup) :
    triple (entry A) (i,false) (i,true) (j,false) (pairs ks) =
      (if j ∈ ks then A i j else false) := by
  induction ks with
  | nil => simp [pairs,triple]
  | cons k tail ih =>
    have t := List.nodup_cons.mp nd
    rw [pairs,pairBlock A diag _ _ _ diff,ih t.2]
    by_cases p : j = k
    · subst k; simp [t.1]
    simp [p]

theorem separated (A C : ι → ι → Bool)
    (a : ∀ i, A i i = false) (c : ∀ i, C i i = false)
    (ks : List ι) (nd : ks.Nodup) (full : ∀ i, i ∈ ks)
    (same : ∀ i j, i ≠ j →
      triple (entry A) (i,false) (i,true) (j,false) (pairs ks) =
      triple (entry C) (i,false) (i,true) (j,false) (pairs ks)) :
    A = C := by
  funext i j
  by_cases u : i = j
  · subst j; rw [a,c]
  have s := same i j u
  rw [triangular _ a _ _ u ks nd,triangular _ c _ _ u ks nd] at s
  simpa [full] using s
end
#print axioms transportPairing
#print axioms dualInverse
#print axioms duality
#print axioms sealedDual
#print axioms pairBlock
#print axioms triangular
#print axioms separated
end Blueprint20
