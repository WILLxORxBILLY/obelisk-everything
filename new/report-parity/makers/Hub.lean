import Faces
import VolumeCenter
import CarryPair

/-!
Only the 30 genuine readings and their active products are represented.
The value assigned to a loop is irrelevant. In the normalized orientation
the five edges out of one site generate the whole image subgroup.
-/
namespace Hub
open Oriented
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 30000
variable {G : Type*} [Group G]

structure Model (op : Faces.Tab) (f : Edge → G) : Prop where
  faithful : ∀ x y, Genuine x → Genuine y → f x = f y → x = y
  respects : ∀ x y, Active x y → f (op x y) = f x * f y

variable {q : Faces.Tri} {op : Faces.Tab} {f : Edge → G}

/-- Associativity in the target, tested on a length-three path. -/
theorem consistent (localRule : Faces.Local op q) (h : Model op f) : Faces.Carries op := by
  apply (Faces.criterion localRule 0).mpr
  apply (Faces.path_iff localRule 0).mp
  intro i j k d
  obtain ⟨ij,ik,ir,jk,jr,kr⟩ := d
  have legal : ∀ a b c : Site, a ≠ b → b ≠ c → a ≠ c → ∀ s t,
      Active (orient s (a,b)) (orient t (b,c)) := by decide +kernel
  have raw (a b c : Site) (ab : a ≠ b) (bc : b ≠ c) (ac : a ≠ c) :
      op (a,b) (b,c) = orient (q a b c) (a,c) := by
    simpa [orient] using localRule.rule a b c ab bc ac false false
  have l : Active (op (i,j) (j,k)) (k,0) := by
    rw [raw _ _ _ ij jk ik]
    exact legal _ _ _ ik kr ir _ false
  have p : Active (i,j) (op (j,k) (k,0)) := by
    rw [raw _ _ _ jk kr jr]
    exact legal _ _ _ ij jr ir false _
  have gen (x y : Edge) (a : Active x y) : Genuine (op x y) := by
    obtain ⟨u,v,w,s,t,uv,vw,uw,rfl,rfl⟩ := triangle _ _ a
    rw [localRule.rule _ _ _ uv vw uw]
    unfold orient
    split
    · exact uw.symm
    exact uw
  apply h.faithful _ _ (gen _ _ l) (gen _ _ p)
  rw [h.respects _ _ l,h.respects _ _ p,h.respects (i,j) (j,k) (legal _ _ _ ij jk ik false false),
      h.respects (j,k) (k,0) (legal _ _ _ jk kr jr false false),mul_assoc]

def hub (i : Volume.I) : Edge := (0,i.succ)
def gen (f : Edge → G) (i : Volume.I) := f (hub i)
def generated (f : Edge → G) := Subgroup.closure (f '' {x | Genuine x})

theorem distinct : ∀ i j, i ≠ j → Active (hub i) (hub j) := by decide +kernel
theorem genuine : ∀ i, Genuine (hub i) := by decide +kernel

theorem star (h : Model mul f) : Volume.Star (gen f) (gen f 0 ^ 2) := by
  have act (x y : Edge) (a : Active x y) : f x * f y * f x = f y := by
    rw [← h.respects x y a,← h.respects _ _ (cyclic _ _ a).2.1,(cyclic _ _ a).2.2.2]
  have pair (i j : Volume.I) (ne : i ≠ j) :=
    CarryPair.carry (act _ _ (distinct i j ne)) (act _ _ (distinct j i ne.symm))
  have sq (i : Volume.I) : gen f i ^ 2 = gen f 0 ^ 2 := by
    by_cases e : i = 0
    · rw [e]
    exact (pair 0 i (Ne.symm e)).1
  refine ⟨?_,(pair 0 1 (by decide)).2.2.1,sq,?_⟩
  · intro e
    have swap := (pair 0 1 (by decide)).2.2.2.2.2
    unfold gen at e
    rw [e,one_mul,← h.respects _ _ (distinct 0 1 (by decide)),
        ← h.respects _ _ (distinct 1 0 (by decide))] at swap
    exact (reverse_order _ _ (distinct 0 1 (by decide))).2
      (h.faithful _ _ ((genuine_product _ _).mpr (genuine _))
        ((genuine_product _ _).mpr (genuine _)) swap.symm)
  · intro i j ne
    rw [← sq i]
    exact (pair i j ne).2.2.2.2.2

theorem same_group (h : Model mul f) : generated f = Volume.Generated (gen f) := by
  unfold generated Volume.Generated
  apply le_antisymm
  · rw [Subgroup.closure_le]
    rintro _ ⟨⟨i,j⟩,ij,rfl⟩
    have root (k : Site) (nk : k ≠ 0) : f (0,k) ∈ Volume.Generated (gen f) := by
      obtain ⟨a,ea⟩ := (show ∀ k : Site, k ≠ 0 → ∃ a : Volume.I, k = a.succ by decide) k nk
      rw [ea]
      exact Subgroup.subset_closure (Set.mem_range_self a)
    have reverse (k : Site) (nk : k ≠ 0) : f (k,0) ∈ Volume.Generated (gen f) := by
      obtain ⟨a,na,ak⟩ := (show ∀ k : Site, ∃ a : Site, a ≠ 0 ∧ a ≠ k by decide) k
      have act : Active (0,k) (0,a) :=
        (show ∀ k a : Site, k ≠ 0 → a ≠ 0 → a ≠ k → Active (0,k) (0,a) by decide) _ _ nk na ak
      change f (rev (0,k)) ∈ Volume.Generated (gen f)
      rw [← twice (0,a) (0,k) act]
      unfold R
      rw [h.respects _ _ ((active_sym _ _).mp (cyclic _ _ act).1),h.respects _ _ act]
      exact Subgroup.mul_mem _ (Subgroup.mul_mem _ (root k nk) (root a na)) (root a na)
    change i ≠ j at ij
    by_cases i0 : i = 0
    · subst i; exact root j (Ne.symm ij)
    by_cases j0 : j = 0
    · subst j; exact reverse i ij
    have act : Active (i,0) (0,j) :=
      (show ∀ i j : Site, i ≠ 0 → j ≠ 0 → i ≠ j → Active (i,0) (0,j)
        by decide) _ _ i0 j0 ij
    rw [← (concatenate i 0 j i0 (Ne.symm j0) ij).1,h.respects _ _ act]
    exact Subgroup.mul_mem _ (reverse i i0) (root j j0)
  · rw [Subgroup.closure_le]
    rintro _ ⟨i,rfl⟩
    exact Subgroup.subset_closure ⟨hub i,genuine i,rfl⟩

theorem size (h : Model mul f) :
    Nat.card (generated f) = 64 ∧ Nat.card (Subgroup.center (generated f)) = 4 ∧
    orderOf (Volume.volume (gen f)) = 4 := by
  rw [same_group h]
  exact ⟨Volume.exact_order (star h),Volume.center_card (star h),Volume.volume_order (star h)⟩

#print axioms consistent
#print axioms distinct
#print axioms star
#print axioms same_group
#print axioms size
end Hub
