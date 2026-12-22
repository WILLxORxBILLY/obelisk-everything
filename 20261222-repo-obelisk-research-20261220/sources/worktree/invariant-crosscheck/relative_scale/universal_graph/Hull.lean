import Restrict
namespace Blind
open Obelisk.One PortPairs PortChoice Classical
noncomputable section
variable {P Q V : Type} {H : Op P} {K : Op Q} {G R T : Graph V}

section
variable (e : V ≃ Act H) (f : V ≃ Act K) (x y : V)

def layer : ℕ → Finset V
  | 0 => {x,y}
  | n+1 =>
    let A := layer n
    A ∪ A.biUnion (fun u => A.biUnion (fun v => batch e u v ∪ batch f u v))

def hull : Set V := ⋃ n, (layer e f x y n : Set V)

theorem expands : Monotone (layer e f x y) := by
  apply monotone_nat_of_le_succ
  intro n
  rw [layer]
  exact Finset.subset_union_left

theorem seeds : x ∈ hull e f x y ∧ y ∈ hull e f x y :=
  ⟨Set.mem_iUnion.mpr ⟨0,by simp [layer]⟩,Set.mem_iUnion.mpr ⟨0,by simp [layer]⟩⟩

theorem count : (hull e f x y).Countable :=
  Set.countable_iUnion (fun _ => Finset.countable_toSet _)

theorem generate {W : Set V} (a : x ∈ W) (b : y ∈ W) (u : Closed e W) (v : Closed f W) :
    hull e f x y ⊆ W := by
  apply Set.iUnion_subset
  intro n
  induction n with
  | zero => simpa only [layer,Finset.coe_insert,Finset.coe_singleton,Set.insert_subset_iff,
      Set.singleton_subset_iff] using And.intro a b
  | succ n ih =>
    intro w hw
    rw [layer] at hw
    rcases Finset.mem_union.mp hw with old|new
    · exact ih old
    obtain ⟨i,hi,t⟩ := Finset.mem_biUnion.mp new
    obtain ⟨j,hj,bel⟩ := Finset.mem_biUnion.mp t
    exact (Finset.mem_union.mp bel).elim (u i (ih hi) j (ih hj) w) (v i (ih hi) j (ih hj) w)

theorem closed_both : Closed e (hull e f x y) ∧ Closed f (hull e f x y) := by
  have step (i) (hi : i ∈ hull e f x y) (j) (hj : j ∈ hull e f x y) (z)
      (hz : z ∈ batch e i j ∪ batch f i j) : z ∈ hull e f x y := by
    obtain ⟨a,ha⟩ := Set.mem_iUnion.mp hi
    obtain ⟨b,hb⟩ := Set.mem_iUnion.mp hj
    refine Set.mem_iUnion.mpr ⟨max a b+1,?_⟩
    rw [layer]
    exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr
      ⟨i,expands e f x y (le_max_left a b) ha,Finset.mem_biUnion.mpr
        ⟨j,expands e f x y (le_max_right a b) hb,hz⟩⟩)
  exact ⟨fun i a j b z hz => step i a j b z (Finset.mem_union_left _ hz),
         fun i a j b z hz => step i a j b z (Finset.mem_union_right _ hz)⟩
end

theorem collapse (r : Represents G R) (t : Represents G T) {x y : V} (xy : x ≠ y) :
    ∃ W : Set V, x ∈ W ∧ y ∈ W ∧ W.Countable ∧ W.Infinite ∧
      Represents (induced W G) (induced W R) ∧ Represents (induced W G) (induced W T) := by
  obtain ⟨P,H,h,m,_,e,g,i⟩ := r
  obtain ⟨Q,K,k,n,_,f,l,j⟩ := t
  let W := hull e f x y
  obtain ⟨a,b⟩ := seeds e f x y
  have nt : Nontrivial W := ⟨⟨⟨x,a⟩,⟨y,b⟩,fun eq => xy (congrArg Subtype.val eq)⟩⟩
  obtain ⟨ce,cf⟩ := closed_both e f x y
  have rr := restricted h m nt ce g i
  refine ⟨W,a,b,count e f x y,?_,rr,restricted k n nt cf l j⟩
  obtain ⟨D,d,_⟩ := complete rr
  obtain ⟨u,_,_⟩ := d.many.exists_pair_ne
  have inf := legal_infinite d u
  intro finite
  let _ : Finite W := finite
  exact inf (Set.toFinite _)

theorem smaller_collision (r : Represents G R) (t : Represents G T) (ne : R ≠ T) :
    ∃ W : Set V, W.Countable ∧ W.Infinite ∧
      Represents (induced W G) (induced W R) ∧ Represents (induced W G) (induced W T) ∧
        induced W R ≠ induced W T := by
  obtain ⟨x,d⟩ := Function.ne_iff.mp ne
  obtain ⟨y,c⟩ := Function.ne_iff.mp d
  have xy : x ≠ y := by
    rintro rfl
    obtain ⟨D,_,rfl⟩ := complete r
    obtain ⟨E,_,rfl⟩ := complete t
    simp [co] at c
  obtain ⟨W,a,b,small,big,u,v⟩ := collapse r t xy
  exact ⟨W,small,big,u,v,fun eq => c (congrFun (congrFun eq ⟨x,a⟩) ⟨y,b⟩)⟩
end
end Blind
-- AUDIT
#print axioms Blind.expands
#print axioms Blind.seeds
#print axioms Blind.count
#print axioms Blind.generate
#print axioms Blind.closed_both
#print axioms Blind.collapse
#print axioms Blind.smaller_collision
