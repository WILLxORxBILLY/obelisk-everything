import Third
import Depth

/-! What can a subsequent active use see? All comparisons of readings
in this file use the original SeedActors.By hypothesis at x and y only. -/
namespace Reuse
open TwoIsForced TwoIsForced.Reading SeedActors SeedSteps Bonus Bonus.S RightTable.Tag
open BareReturn
set_option autoImplicit false
variable {R : Reading}

def erase (R : Reading) (s : R.S) : R.S :=
  if R.m s = M.z then R.turn R.X (R.turn R.X (R.turn R.X (R.turn R.X s))) else s

def flat (s : S) := ordinary (project s)

theorem range (g : Generated R) (x : By R R.X) (y : By R R.Y) (s : R.S) :
    ∃ i : S, s = value R i := by
  obtain ⟨w,h,rfl⟩ := g s
  exact ⟨_,SeedSteps.normal x y w h⟩

theorem erase_value (x : By R R.X) (y : By R R.Y) (s : S) :
    erase R (value R s) = value R (flat s) := by
  let f := R.turn (value R (ordinary t0))
  change (if R.m (value R s) = M.z then f (f (f (f (value R s)))) else _) = _
  unfold f
  rw [meaning,lifted x y,lifted x y,lifted x y,lifted x y]
  cases s with
  | ordinary i => cases i <;> rfl
  | xy | yx => rfl

theorem normalize (x : By R R.X) (y : By R R.Y) (w : Th) (h : Made w) :
    erase R (R.say w) = value R (ordinary (RightTable.tag w)) := by
  rw [SeedSteps.normal x y w h,erase_value x y,flat,projection]

theorem projection_laws (g : Generated R) (x : By R R.X) (y : By R R.Y) (s : R.S) :
    R.m (erase R s) = R.m s ∧ erase R (erase R s) = erase R s := by
  obtain ⟨i,rfl⟩ := range g x y s
  rw [erase_value x y,erase_value x y,meaning,meaning]
  exact ⟨rfl,rfl⟩

theorem indistinguishable (g : Generated R) (x : By R R.X) (y : By R R.Y) (s : R.S) :
    R.Alike s (erase R s) := by
  refine ⟨(projection_laws g x y s).1.symm,?_⟩
  intro t n
  obtain ⟨i,rfl⟩ := range g x y s
  obtain ⟨j,rfl⟩ := range g x y t
  rw [meaning,meaning] at n
  have d : Bonus.read.m j ≠ Bonus.read.m (flat i) := n
  rw [erase_value x y,SeedSteps.table x y _ _ d,SeedSteps.table x y _ _ n,
    SeedSteps.table x y _ _ d.symm,SeedSteps.table x y _ _ n.symm]
  exact ⟨rfl,rfl⟩

theorem direct (x : By R R.X) (y : By R R.Y) :
    erase R (R.say Direct.A) = R.say Direct.C ∧
    erase R (R.say Direct.B) = R.say Direct.D := by
  obtain ⟨a,b,c,d⟩ := Direct.positive
  rw [normalize x y _ a,normalize x y _ b,SeedSteps.normal x y _ c,SeedSteps.normal x y _ d]
  exact ⟨rfl,rfl⟩

theorem same_use (g : Generated R) (x : By R R.X) (y : By R R.Y) :
    R.Alike (R.say Direct.A) (R.say Direct.C) ∧ R.Alike (R.say Direct.B) (R.say Direct.D) := by
  rw [← (direct x y).1,← (direct x y).2]
  exact ⟨indistinguishable g x y _,indistinguishable g x y _⟩

/-- A single fixed active use is as discriminating on Z as all
positive one-step uses in either position. -/
theorem one_use (g : Generated R) (x : By R R.X) (y : By R R.Y)
    (s t : R.S) (p : R.m s = M.z) (q : R.m t = M.z) :
    (R.Alike s t ↔ R.op s R.X = R.op t R.X) ∧
    (R.op s R.X = R.op t R.X ↔ erase R s = erase R t) := by
  have ne : R.m R.X ≠ R.m s := by rw [R.mX,p]; decide
  have a : R.Alike s t → R.op s R.X = R.op t R.X := fun h => (h.2 _ ne).2.symm
  have b : R.op s R.X = R.op t R.X → erase R s = erase R t := by
    intro e
    have turn_eq : R.turn R.X s = R.turn R.X t := by
      have nt : R.m t ≠ R.m R.X := by rw [q,R.mX]; decide
      rw [turn,turn,if_neg ne.symm,if_neg nt,e]
    unfold erase
    rw [p,q,turn_eq,if_pos rfl,if_pos rfl]
  have c : erase R s = erase R t → R.Alike s t := by
    intro e
    refine ⟨p.trans q.symm,?_⟩
    intro u m
    obtain ⟨i,j⟩ := (indistinguishable g x y s).2 u m
    obtain ⟨k,l⟩ := (indistinguishable g x y t).2 u (by rw [q,← p]; exact m)
    rw [e] at i j
    exact ⟨k.symm.trans i,l.symm.trans j⟩
  exact ⟨⟨a,fun e => c (b e)⟩,⟨b,fun e => a (c e)⟩⟩

theorem identity_iff (g : Generated R) (x : By R R.X) (y : By R R.Y) :
    R.Carries ↔ ∀ s, erase R s = s := by
  constructor
  · intro h s
    have j := (join_iff x y g).mp h
    obtain ⟨i,rfl⟩ := range g x y s
    rw [erase_value x y]
    cases i
    · rfl
    · exact j.1.symm
    · exact j.2.symm
  · intro h
    apply (two_iff x y g).mpr
    exact ⟨(h _).symm.trans (direct x y).1,(h _).symm.trans (direct x y).2⟩

def SeparatesZ (R : Reading) :=
  ∀ s t, R.m s = M.z → R.m t = M.z → R.op s R.X = R.op t R.X → s = t

theorem separating_iff (g : Generated R) (x : By R R.X) (y : By R R.Y) :
    R.Carries ↔ SeparatesZ R := by
  rw [identity_iff g x y]
  constructor
  · intro h s t p q e
    exact (h s).symm.trans (((one_use g x y s t p q).2.mp e).trans (h t))
  · intro h s
    by_cases p : R.m s = M.z
    · have q := (projection_laws g x y s).1.trans p
      exact (h s _ p q ((one_use g x y s _ p q).1.mp (indistinguishable g x y s))).symm
    · exact if_neg p

#print axioms range
#print axioms erase_value
#print axioms normalize
#print axioms projection_laws
#print axioms indistinguishable
#print axioms direct
#print axioms same_use
#print axioms one_use
#print axioms identity_iff
#print axioms separating_iff
end Reuse
