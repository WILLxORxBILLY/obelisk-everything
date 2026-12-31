import Std
namespace Chart
set_option autoImplicit false

-- The pivot pair has value one. These formulas eliminate arbitrary off-diagonal entries.
def correction (s t a b : Bool) := (s && b) ^^ (t && a) ^^ (s && t)
theorem polarBlock (s t a b r : Bool) :
    (r ^^ (s && b) ^^ (t && a) ^^ (s && t) ^^ (t && s) ^^ (t && s)) =
       (r ^^ correction s t a b) := by
  cases s <;> cases t <;> cases a <;> cases b <;> cases r <;> decide
theorem cross (s t u v r : Bool) :
    (r ^^ (s && v) ^^ (t && u) ^^ (u && t) ^^ (v && s) ^^ (t && u) ^^ (s && v)) =
    (r ^^ (s && v) ^^ (t && u)) := by
  cases s <;> cases t <;> cases u <;> cases v <;> cases r <;> decide
theorem xorUndo (s a : Bool) : ((s ^^ a) ^^ a) = s := by cases s <;> cases a <;> decide

-- Leave the vector u in place. Move the pivot of v into the omitted position.
-- If u is zero that bit is free. Otherwise its value is determined by the dot product.
section Spill
variable {Tag Axis Tail : Type} [DecidableEq Tag] [DecidableEq Axis]
structure Space (Tag Axis Tail : Type) where
  emptyTag : Tag
  emptyAxis : Axis
  pad : Tag → Axis
  take : Axis → Tag
  retract : ∀ r, take (pad r) = r
  predict : Axis → Tail → Bool
def pack (C : Space Tag Axis Tail) (s : Tag) (u : Axis) (v : Bool) (w : Tail) :
    Tag × Axis × Tail :=
  if u=C.emptyAxis ∧ v=true then (C.emptyTag,C.pad s,w) else (s,u,w)
def unpack (C : Space Tag Axis Tail) (a : Tag × Axis × Tail) : Tag × Axis × Bool × Tail :=
  let (s,u,w) := a
  if s=C.emptyTag then (C.take u,C.emptyAxis,true,w)
  else (s,u,if u=C.emptyAxis then false else C.predict u w,w)

theorem spill (C : Space Tag Axis Tail) (s : Tag) (u : Axis) (v : Bool) (w : Tail)
    (nz : s ≠ C.emptyTag) (law : u ≠ C.emptyAxis → v=C.predict u w) :
    unpack C (pack C s u v w) = (s,u,v,w) := by
  by_cases e : u=C.emptyAxis
  · subst u; cases v <;> simp [pack,unpack,nz,C.retract]
  · simp [pack,unpack,nz,e,law e]

theorem dependence (v contribution : Bool) (law : (v ^^ contribution) = false) :
    v = contribution := by cases v <;> cases contribution <;> simp_all
theorem extendThree (A : Type) (z : A) (s : Bool × Bool × Bool) :
    Prod.fst (s,z) = s := rfl
end Spill

-- Pointwise preservation and reversibility for an arbitrary calibrated reader.
structure Model (V : Type) where
  add : V → V → V
  b : V → V → Bool
  sym : ∀ a x, b a x = b x a
  lin : ∀ a x y, b a (add x y) = (b a x ^^ b a y)
  silent : ∀ a, b a a = false
  back : ∀ x y, add (add x y) y = x
variable {V : Type} (M : Model V)
def polar (q : V → Bool) := ∀ x y, q (M.add x y) = (q x ^^ q y ^^ M.b x y)
def move (a x : V) := if M.b a x then M.add x a else x
def update (a : V) (q : V → Bool) (x : V) := q x ^^ ((!q a) && M.b a x)

theorem stableHit (a x : V) : M.b a (move M a x) = M.b a x := by
  unfold move
  split <;> simp [M.lin,M.silent]
theorem undo (a x : V) : move M a (move M a x) = x := by
  unfold move
  split <;> simp_all [M.lin,M.silent,M.back]
theorem stableActor (a : V) (q : V → Bool) : update M a q a = q a := by
  simp [update,M.silent]
theorem undoReader (a : V) (q : V → Bool) : update M a (update M a q) = q := by
  funext x
  unfold update
  simp [M.silent]
theorem covariance (q : V → Bool) (hq : polar M q) (a x : V) :
    update M a q (move M a x) = q x := by
  unfold update
  rw [stableHit]
  unfold move
  split
  · rename_i h
    rw [hq,M.sym x a,h]
    cases q x <;> cases q a <;> rfl
  · rename_i h
    simp [h]
theorem onlyReader (q p : V → Bool) (hq : polar M q) (a : V)
    (ok : ∀ x, p (move M a x) = q x) : p = update M a q := by
  funext x
  have h := covariance M q hq a (move M a x)
  rw [undo] at h
  rw [←ok,undo] at h
  exact h.symm
theorem keepsPolar (q : V → Bool) (hq : polar M q) (a : V) :
    polar M (update M a q) := by
  intro x y
  unfold update
  rw [hq,M.lin]
  cases q x <;> cases q y <;> cases q a <;> cases M.b x y <;>
    cases M.b a x <;> cases M.b a y <;> decide

-- Any involution can clear its differences at the new boundary by recomputation.
theorem fixedChange {X : Type} (f : X → X) (h : ∀ x, f (f x) = x)
    (obs : X → Bool) (x : X) :
    (obs (f x) ^^ obs (f (f x))) = (obs x ^^ obs (f x)) := by
  rw [h]
  cases obs x <;> cases obs (f x) <;> rfl
#print axioms polarBlock
#print axioms cross
#print axioms spill
#print axioms dependence
#print axioms stableHit
#print axioms undo
#print axioms undoReader
#print axioms covariance
#print axioms onlyReader
#print axioms keepsPolar
#print axioms fixedChange
end Chart
