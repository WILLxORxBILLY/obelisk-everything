import Tracks
import Motion

namespace LastDifference
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {p a b : P} {r : ℤ → P}

theorem onlyFixed (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b) (t : P) :
    shift H p a b t = t ↔ t = p := by
  have m := of_triple pa pb ab
  let L := (axiom_iff H).mp h
  obtain ⟨na,_,np,_⟩ := h.fourth a b p ab pa.symm pb.symm
  constructor
  · intro e
    by_contra tp
    let v := s H p a t
    have vp : v ≠ p := by
      intro k
      have j := L.twice p a t
      rw [show s H p a t = p from k,(Encounter.ends h m p a).1] at j
      exact tp j.symm
    have back : s H p (s H a b p) t = v :=
      (congrArg (s H p (s H a b p)) e.symm).trans (L.twice _ _ _)
    exact na (((L.exchange m).center tp vp).unique ⟨np,back⟩ ⟨pa.symm,rfl⟩)
  · intro eq; subst t
    rw [shift,(Encounter.ends h m p a).1,(Encounter.ends h m p _).1]

def edge (H : Op P) (p : P) (r : ℤ → P) (i : ℤ) := shift H p (r i) (r (i+1))

theorem agreement (h : Axiom H) (m : Room P) (u : Uniform H p r)
    (nz : ∀ i, p ≠ r i) (i j : ℤ) : edge H p r i = edge H p r j := by
  have adj (k : ℤ) : edge H p r (k-1) = edge H p r k := by
    unfold edge
    rw [sub_add_cancel]
    exact matching h m (nz k) (u k)
  apply spread (fun k => edge H p r i = edge H p r k) _ (i := i) rfl j
  intro k e
  have f := adj (k+1)
  rw [add_sub_cancel_right] at f
  exact ⟨e.trans (adj k).symm,e.trans f⟩

theorem translation (h : Axiom H) (m : Room P) (u : Uniform H p r)
    (nz : ∀ i, p ≠ r i) (i : ℤ) :
    (∀ j, edge H p r i (r j) = r (j+1)) ∧
    (∀ t, edge H p r i t = t ↔ t = p) ∧
    (∀ n : ℕ, 0 < n → (edge H p r i)^[n] ≠ id) := by
  have move (j : ℤ) : edge H p r i (r j) = r (j+1) := by
    rw [agreement h m u nz i j]
    exact send h (nz j) (nz _) (localStep h m (nz j) (u j)).2.2.2.1
  refine ⟨move,onlyFixed h (nz i) (nz _) (localStep h m (nz i) (u i)).2.2.2.1,?_⟩
  have iterate (n : ℕ) : (edge H p r i)^[n] (r 0) = r n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply',ih,move,Int.natCast_succ]
  intro n pos eq
  have e := iterate n
  rw [eq,id_eq] at e
  have := distinct h m u nz e
  omega

theorem commonIff (h : Axiom H) (nz : ∀ i, p ≠ r i) (diff : ∀ i, r i ≠ r (i+1)) :
    Uniform H p r ↔ ∀ i j, edge H p r i = edge H p r j := by
  refine ⟨fun u => agreement h (of_triple (nz 0) (nz _) (diff 0)) u nz,?_⟩
  intro eq i
  have d := diff (i-1)
  have e := eq (i-1) i
  unfold edge at e
  rw [sub_add_cancel] at d e
  exact (localIff h (nz _) (nz _) (nz _) d (diff i)).mpr e

#print axioms onlyFixed
#print axioms agreement
#print axioms translation
#print axioms commonIff
end
end LastDifference
