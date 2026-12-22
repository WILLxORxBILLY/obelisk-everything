import DepthBlocks

/-! A full eight-class transport on sixteen reusable states has at
most two states in any fibre. Three distinct inputs in a fibre would
supply twenty-four states by translating the three together. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
open Auxiliary
variable {s' : Send}
variable {k : Bool} {i : Fin 4}


theorem prepend_injective (m : Return.Machine) (x : Point) (a u v : Path)
    (l : Joint.actual m x (a++u) = Joint.actual m x (a++v)) :
    Joint.actual m x u = Joint.actual m x v := by
  induction a with
  | nil => exact l
  | cons i a ih => exact ih (inj m i _ _ l)

theorem fibre_limit (a : Active t s) (p : Models c t s) (z : Sufficient m x c)
    (L : Fin 3 → Path) (same : ∀ i, away t s (L i) = 0)
    (diff : ∀ i j, Joint.actual m x (L i) = Joint.actual m x (L j) → i = j) : False := by
  let sel (i : E) := Classical.choose (onto8 a i)
  have hit (i) : away t s (sel i) = i := Classical.choose_spec (onto8 a i)
  let row (i : Fin 24) : E := ⟨i.val/3,by omega⟩
  let col (i : Fin 24) : Fin 3 := ⟨i.val%3,by omega⟩
  let W i := sel (row i) ++ L (col i)
  have proj i : away t s (W i) = row i := by
    unfold W; rw [(Joint.append _ _ _ _).2,same,hit,(unitE _ _).2.1]
  have w : Wide (Joint.actual m x) 24 := by
    refine ⟨W,fun i j eq => ?_⟩
    have r := (proj i).symm.trans (((p _ _).mp (z _ _ eq)).trans (proj j))
    unfold W at eq
    rw [r] at eq
    have b := diff _ _ (prepend_injective _ _ _ _ _ eq)
    simp only [row,col,Fin.ext_iff] at r b ⊢; omega
  exact (by decide : ¬24 ≤ 16) (width w (fun w => Handoff.index (Joint.actual m x w))
    (fun _ _ e => inj_index _ _ e))

theorem third (r : Reuse m x) (p : FaithfulPoint m x P) (d : Feet P) (a b : Rat) :
    ∃ w, Diagonal P w ∧ left P w ≠ a ∧ left P w ≠ b := by
  apply Classical.byContradiction; intro no
  apply fewer_sixteen _ d (wide_faithful r p)
  exact ⟨a,b,fun w eq => Classical.byContradiction fun n =>
    no ⟨w,eq,fun h => n (.inl h),fun h => n (.inr h)⟩⟩

theorem three_rows (r : Reuse m x) (p : FaithfulPoint m x P) (d : Feet P) :
    ∃ L : Fin 3 → Path, (∀ j, Diagonal P (L j)) ∧
      ∀ i j, left P (L i) = left P (L j) → i = j := by
  obtain ⟨a,l,k⟩ := ((feet_iff _).mp d []).1
  obtain ⟨b,g,n,_⟩ := third r p d (left P a) (left P a)
  obtain ⟨c,h,u,v⟩ := third r p d (left P a) (left P b)
  have s : Diagonal P a := l.trans k.symm
  let L (i : Fin 3) := if i = 0 then a else if i = 1 then b else c
  refine ⟨L,fun i => ?_,fun i j eq => ?_⟩
  · unfold L; split
    · exact s
    · split <;> assumption
  · unfold L at eq; grind

theorem three_columns (r : Reuse m x) (p : FaithfulPoint m x P) (d : Feet P)
    (rect : Rectangle P) (a : f = left P ∨ f = right P) :
    ∃ L : Fin 3 → Path, (∀ i, f (L i) = f []) ∧
      ∀ i j, Joint.actual m x (L i) = Joint.actual m x (L j) → i = j := by
  obtain ⟨l,h,k⟩ := three_rows r p d
  rcases a with rfl|rfl
  · have hit i := Classical.choose_spec (rect [] (l i))
    refine ⟨fun i => Classical.choose (rect [] (l i)),fun i => (hit i).1, fun i j eq => ?_⟩
    have e := ((ext _ _ _).mp ((p _ _).mpr eq)).2
    exact k _ _ ((Eq.trans (h i) (hit i).2.symm).trans
      (e.trans ((hit j).2.trans (Eq.symm (h j)))))
  · have hit i := Classical.choose_spec (rect (l i) [])
    refine ⟨fun i => Classical.choose (rect (l i) []),fun i => (hit i).2, fun i j eq => ?_⟩
    exact k _ _ ((hit i).1.symm.trans ((((ext _ _ _).mp ((p _ _).mpr eq)).1).trans (hit j).1))

#print axioms prepend_injective
#print axioms fibre_limit
#print axioms third
#print axioms three_rows
#print axioms three_columns
end TwistStudy.Memory.React.Formation.Handoff.Meridian
