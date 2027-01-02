import Activity
/-! Six activity readings recover the nine relational answers.
The last three queries are chosen from the results of the first three.
Reading all nine is a fixed alternative with no feedback. -/
namespace Retained
open Shared Spare Joint Participation ObeliskV6.Bridges.ReturnRecovery
variable {X : Type}
abbrev B3 := Bool × Bool × Bool
abbrev Nine := B3 × B3 × B3
def relations (a x y z : V) : Nine :=
  ((outside a x,outside a y,outside a z),
    (flag x,flag y,flag z),(decide (x ≠ y),decide (x ≠ z),decide (y ≠ z)))
def pick (t : Nine) : B3 × B3 :=
  let ((i,j,k),(x,y,z),(u,v,w)) := t
  if i then ((i,j,k),(false,if j then u else y,if k then v else z))
  else if j then ((i,j,k),(x,false,if k then w else z))
  else ((i,j,k),(x,y,if k then false else z))
def unpack6 (p : B3 × B3) : Nine :=
  let ((i,j,k),(u,v,w)) := p
  ((i,j,k),(i || u,j || v,k || w),
    ((i != j) || (u != v),(i != k) || (u != w),(j != k) || (v != w)))
theorem truth : ∀ a x y z : V, a ≠ 0 →
    unpack6 (pick (relations a x y z)) = relations a x y z := by
  set_option maxHeartbeats 4000000 in decide +kernel

def table (m : Device X) (b : Board X) : Nine :=
  let r := blink m b
  ((r (outer 0 2 (by decide) (by decide) (by decide)),
    r (outer 2 0 (by decide) (by decide) (by decide)),
    r (outer 3 0 (by decide) (by decide) (by decide))),
   (r [c0],r [c2],r [c3]),(r [c0,c2],r [c0,c3],r [c2,c3]))
def ready (m : Device X) (b : Board X) :=
  view m b none ≠ 0 ∧ view m b (some 1) = 0
def aim (m : Device X) (b : Board X) :=
  relations (view m b none) (view m b (some 0)) (view m b (some 2)) (view m b (some 3))
theorem measure (m : Device X) (b : Board X) (e : ready m b) :
    table m b = aim m b := by
  have t := classTest m b e.1 e.2
  have s := light m b e.1 e.2
  have d := different m b e.1 e.2
  exact Prod.ext (Prod.ext (t _ _ _ _ _) (Prod.ext (t _ _ _ _ _) (t _ _ _ _ _)))
    (Prod.ext (Prod.ext (s _ _) (Prod.ext (s _ _) (s _ _)))
      (Prod.ext (d _ _ _ _) (Prod.ext (d _ _ _ _) (d _ _ _ _))))

def dynamic (m : Device X) (b : Board X) : B3 × B3 :=
  let r := blink m b
  let i := r (outer 0 2 (by decide) (by decide) (by decide))
  let j := r (outer 2 0 (by decide) (by decide) (by decide))
  let k := r (outer 3 0 (by decide) (by decide) (by decide))
  if i then ((i,j,k),(false,if j then r [c0,c2] else r [c2],if k then r [c0,c3] else r [c3]))
  else if j then ((i,j,k),(r [c0],false,if k then r [c2,c3] else r [c3]))
  else ((i,j,k),(r [c0],r [c2],if k then false else r [c3]))
theorem six (m : Device X) (b : Board X) (e : ready m b) :
    unpack6 (dynamic m b) = aim m b := by
  change unpack6 (pick (table m b)) = _
  rw [measure m b e]
  exact truth _ _ _ _ e.1
theorem allRelations (m : Device X) :
    Decode (fun b : {z // ready m z} => dynamic m b.val)
           (fun b => aim m b.val) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j e
  exact (six m _ i.property).symm.trans
    ((congrArg unpack6 e).trans (six m _ j.property))

theorem heldReady (m : Device X) (v : V) :
    ready m (held m (tag m v) (tag m 2) m.start) := ⟨live m _,m.blank⟩
def bitsFromRelation (t : Nine) := (t.2.1.1 && t.2.2.1,t.1.1)
theorem twoNameless (m : Device X) (v : V) :
    bitsFromRelation (unpack6 (dynamic m (held m (tag m v) (tag m 2) m.start))) =
      (lowBit v, high v) := by
  rw [six m _ (heldReady m v)]
  change bitsFromRelation (relations (m.showV (saved m (m.showV (tag m v))))
    (m.showV (tag m v)) (m.showV (tag m 2)) (m.showV m.start)) = _
  rw [tagV,tagV,m.blank,savedV]
  revert v; decide
end Retained
