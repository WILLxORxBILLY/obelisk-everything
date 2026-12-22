import FacePoint

/-! Five depth values force an order comparison. If an active transport
image loses the central sign, at most four values remain. If it is
commutative a single four-valued code suffices as well. No product on
the depths and no marking of the fusion classes is supplied. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}

def Wide {B : Type} (F : Path → B) (n : Nat) :=
  ∃ l : Fin n → Path, ∀ i j, F (l i) = F (l j) → i = j

theorem width {B : Type} {F : Path → B} {n k : Nat}
    (a : Wide F n) (b : Path → Fin k) (p : ∀ u v, b u = b v → F u = F v) : n ≤ k := by
  obtain ⟨l,h⟩ := a
  let r := (List.finRange n).map (fun i => b (l i))
  have nd : r.Nodup := (List.pairwise_map (f := fun i => b (l i))).mpr
    (List.Pairwise.imp (fun {i j} ne eq => ne (h i j (p _ _ eq))) (List.nodup_finRange n))
  have sub : r ⊆ List.finRange k := fun {_} _ => List.mem_finRange _
  simpa only [r,List.length_map,List.length_finRange] using nd.length_le_of_subset sub

def shortCode (a : E) : Fin 4 :=
  if a = 0 then 0 else if a = 2 then 1 else if a.val%4 < 2 then 2 else 3

theorem active (p : Models c t s) (q : FromKit c f) (a : Wide f 5) : Active t s := by
  apply Classical.byContradiction
  intro no
  have code : ∀ t i j, prod t i j = prod t j i → shortCode i = shortCode j → i = j :=
    by decide +kernel
  apply (by decide : ¬5 ≤ 4)
  apply width a (fun w => shortCode (away t s w))
  intro u v eq
  have comm : away t s (u++v) = away t s (v++u) :=
    Classical.byContradiction fun n => no ⟨u,v,n⟩
  rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2] at comm
  exact q _ _ ((p _ _).mpr (code _ _ _ comm eq))

theorem onto8 (a : Active t s) (k : E) : ∃ u, away t s u = k := by
  obtain ⟨_,w,_,e⟩ := (system a).right k
  exact ⟨w,e⟩

theorem exposes (p : Models c t s) (q : FromKit c f) (a : Wide f 5) :
    ∃ w, OrderTest (fun u => f (w ++ u)) := by
  have h := active p q a
  obtain ⟨i,j,n⟩ := active p q a
  let b := away t s (i ++ j)
  have eq : away t s (j ++ i) = flip t b := by
    unfold b
    rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2] at n ⊢
    exact (by decide +kernel : ∀ t a b, prod t a b ≠ prod t b a →
      prod t b a = flip t (prod t a b)) _ _ _ n
  apply Classical.byContradiction
  intro no
  apply (by decide : ¬5 ≤ 4)
  apply width a (fun w => Two.vis (away t s w))
  intro u v z
  rcases (Two.quotient.2.2.1 t _ _).mp z with l|l
  · exact q _ _ ((p _ _).mpr l)
  obtain ⟨w,k⟩ := onto8 h (prod t (away t s v) (inv t b))
  have val : away t s (w ++ (i ++ j)) = away t s v ∧
      away t s (w ++ (j ++ i)) = away t s u := by
    rw [(Joint.append _ _ _ _).2,(Joint.append t s w (j++i)).2,k,eq,l]
    exact (by decide +kernel : ∀ t x y,
      prod t (prod t x (inv t y)) y = x ∧
      prod t (prod t x (inv t y)) (flip t y) = prod t 2 x) t (away t s v) b
  exact Classical.byContradiction fun ne => no ⟨w,i,j,fun e =>
    ne ((q _ _ ((p _ _).mpr val.2)).symm.trans (e.symm.trans (q _ _ ((p _ _).mpr val.1))))⟩

def ReadsState (m : Return.Machine) (x : Point) (f : Depth) :=
  ∀ u v, Joint.actual m x u = Joint.actual m x v → f u = f v

theorem shared (r : Reuse m x) (p : Models c t s) (q : FromKit c f)
    (k : ReadsState m x f) (a : ∃ w, OrderTest (fun u => f (w ++ u))) :
    CommonBit m x c := by
  obtain ⟨w,u,v,n⟩ := a
  let bit := fun l => decide (f (w ++ l) = f (w ++ (u ++ v)))
  refine ⟨bit,(Return.fibres _ _).mpr (fun i j e => ?_),fun i j e => ?_,u,v,?_⟩
  · have l := (Return.fibres _ _).mp r (w,i) (w,j) (Prod.ext rfl e)
    unfold bit; rw [k _ _ l]
  · have l : Equivalent c (w++i) (w++j) := by
      rw [p,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,(p _ _).mp e]
    unfold bit; rw [q _ _ l]
  · simp [bit,Ne.symm n]

theorem five_read (r : Reuse m x) (p : Models c t s) (q : FromKit c f)
    (k : ReadsState m x f) (a : Wide f 5) : CommonBit m x c :=
  shared r p q k (exposes p q a)

#print axioms width
#print axioms active
#print axioms onto8
#print axioms exposes
#print axioms shared
#print axioms five_read
end TwistStudy.Memory.React.Formation.Handoff.Meridian
