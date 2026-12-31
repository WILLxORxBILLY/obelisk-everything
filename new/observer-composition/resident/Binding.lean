import Std
set_option autoImplicit false
namespace Bind

def flip (incoming resident old : Bool) := old ^^ (incoming && resident)
theorem changed : ∀ i r a : Bool, (flip i r a ^^ a) = (r && i) := by decide
theorem accumulate : ∀ i j r a : Bool, flip j r (flip i r a) = flip (i ^^ j) r a := by decide
theorem triple : ∀ i r a : Bool, flip i r (flip i r (flip i r a)) = flip i r a := by decide

variable {I R : Type}
theorem onto (all : List I) (cover : ∀ i, i ∈ all) (once : all.Nodup)
    (f : I → I) (inj : ∀ i j, f i = f j → i = j) (a : I) : ∃ j, f j = a := by
  have h : (all.map f).Nodup := by
    apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun {i j} d e => d (inj i j e)) once
  by_cases e : a ∈ all.map f
  · obtain ⟨j,_,r⟩ := List.mem_map.mp e
    exact ⟨j,r⟩
  · have h' := List.nodup_cons.mpr (And.intro e h)
    have k := h'.length_le_of_subset (show a :: all.map f ⊆ all from fun {_} _ => cover _)
    simp at k
    omega

-- A partial route. Only the empty and singleton laws are needed.
theorem rooted (all : List I) (cover : ∀ i, i ∈ all) (once : all.Nodup)
    (r : I → Option I) (tag seen : I → R) (nil : R)
    (nz : ∀ i, tag i ≠ nil) (sep : ∀ i j, tag i = tag j → i = j)
    (empty : ∀ j, (∀ i, r i ≠ some j) → seen j = nil)
    (single : ∀ i j, r i = some j → (∀ k, r k = some j → k = i) → seen j = tag i) :
    (∀ j, seen j = tag j) ↔ (∀ j, r j = some j) := by
  constructor
  · intro pass
    have ex (j : I) : ∃ i, r i = some j := by
      by_cases e : ∃ i, r i = some j
      · exact e
      · exact False.elim (nz j ((pass j).symm.trans (empty j (fun i h => e ⟨i,h⟩))))
    let f := fun j => Classical.choose (ex j)
    have hf (j : I) : r (f j) = some j := Classical.choose_spec (ex j)
    have inj (i j : I) (h : f i = f j) : i = j :=
      Option.some.inj ((hf i).symm.trans ((congrArg r h).trans (hf j)))
    have only (j k : I) (hk : r k = some j) : k = f j := by
      obtain ⟨i,h⟩ := onto all cover once f inj k
      subst k
      exact congrArg f (Option.some.inj ((hf i).symm.trans hk))
    intro j
    have eq := sep (f j) j ((single (f j) j (hf j) (only j)).symm.trans (pass j))
    exact (congrArg r eq.symm).trans (hf j)
  · intro id j
    exact single j j (id j) (fun k e => Option.some.inj ((id k).symm.trans e))

abbrev Vec (I : Type) := I → Bool
def mask (x y : Vec I) : Vec I := fun i => x i && y i
def walk (H : Vec I → Vec I) (x : Vec I) : Nat → Vec I
  | 0 => x
  | k+1 => H (walk H x k)

-- No linearity of either unknown wire. Finite injective H has finite cycles.
theorem unmixed (H P : Vec I → Vec I)
    (inj : ∀ a b, P a = P b → a = b)
    (unit : ∀ x, P (H x) = x)
    (diag : ∀ x, P (mask x (H x)) = x)
    (cycles : ∀ x, ∃ k, walk H (H x) k = x) : H = id ∧ P = id := by
  have sub (x : Vec I) (i : I) (e : x i = false) : H x i = false := by
    have q := congrFun (inj _ _ ((unit x).trans (diag x).symm)) i
    simpa [mask,e] using q
  have stays (x : Vec I) (i : I) (e : x i = false) (k : Nat) :
      walk H x k i = false := by
    induction k with
    | zero => exact e
    | succ k ih => exact sub _ i ih
  have h : H = id := by
    funext x i
    obtain ⟨k,ck⟩ := cycles x
    change H x i = x i
    cases e : x i with
    | false => exact sub x i e
    | true =>
      cases he : H x i with
      | true => rfl
      | false =>
        have r := stays _ i he k
        rw [ck,e] at r
        contradiction
  subst H
  exact ⟨rfl,funext unit⟩

#print axioms changed
#print axioms accumulate
#print axioms triple
#print axioms onto
#print axioms rooted
#print axioms unmixed
end Bind
