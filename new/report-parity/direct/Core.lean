import Reuse

/-! The most discriminating globally right-carrying observation
that can be read from the given seed-carrying observation. -/
namespace Reuse
open TwoIsForced TwoIsForced.Reading SeedActors SeedSteps Bonus Bonus.S BareReturn
set_option autoImplicit false
variable {R : Reading}

theorem erase_pair (g : Generated R) (x : By R R.X) (y : By R R.Y)
    (s t : R.S) (n : R.m s ≠ R.m t) :
    R.op (erase R s) (erase R t) = R.op s t := by
  have h : R.m (erase R s) ≠ R.m t := by rw [(projection_laws g x y s).1]; exact n
  exact ((indistinguishable g x y t).2 _ h).1.trans ((indistinguishable g x y s).2 _ n.symm).2

theorem seed_x (R : Reading) : erase R R.X = R.X := by
  exact if_neg (by rw [R.mX]; decide)
theorem seed_y (R : Reading) : erase R R.Y = R.Y := by
  exact if_neg (by rw [R.mY]; decide)

def core (g : Generated R) (x : By R R.X) (y : By R R.Y) : Reading where
  S := {s : R.S // erase R s = s}
  m s := R.m s.val
  op s t := ⟨erase R (R.op s.val t.val), (projection_laws g x y _).2⟩
  m_op s t n := ((projection_laws g x y _).1).trans (R.m_op s.val t.val n)
  X := ⟨R.X, seed_x R⟩
  Y := ⟨R.Y, seed_y R⟩
  mX := R.mX
  mY := R.mY

theorem core_say (g : Generated R) (x : By R R.X) (y : By R R.Y) (w : Th) (d : Made w) :
    ((core g x y).say w).val = erase R (R.say w) := by
  induction d with
  | x => exact (seed_x R).symm
  | y => exact (seed_y R).symm
  | fire u v hu hv n i j =>
    change erase R (R.op ((core g x y).say u).val ((core g x y).say v).val) =
      erase R (R.op (R.say u) (R.say v))
    rw [i,j,erase_pair g x y _ _ (by rw [R.say_mean u hu,R.say_mean v hv]; exact n)]

theorem core_generated (g : Generated R) (x : By R R.X) (y : By R R.Y) :
    Generated (core g x y) := by
  intro s
  obtain ⟨w,d,e⟩ := g s.val
  exact ⟨w,d,Subtype.ext (by rw [core_say g x y w d,e]; exact s.property)⟩

theorem coarser (g : Generated R) (x : By R R.X) (y : By R R.Y) :
    RightTable.Factors (core g x y) (RightTable.Same R) := by
  intro u v hu hv e
  unfold RightTable.Same at e
  apply Subtype.ext
  rw [core_say g x y u hu,core_say g x y v hv,e]

theorem core_carries (g : Generated R) (x : By R R.X) (y : By R R.Y) :
    (core g x y).Carries := by
  apply (RightTable.fourteen_iff (core_generated g x y)).mpr
  intro u v hu hv e
  change RightTable.tag u = RightTable.tag v at e
  apply Subtype.ext
  rw [core_say g x y u hu,core_say g x y v hv,normalize x y u hu,normalize x y v hv,e]

/-- Every globally right-carrying coarsening already factors through the projection. -/
theorem finest (g : Generated R) (x : By R R.X) (y : By R R.Y)
    (T : Reading) (h : Generated T) (c : T.Carries) :
    RightTable.Factors T (RightTable.Same R) ↔
      RightTable.Factors T (RightTable.Same (core g x y)) := by
  constructor
  · intro f u v hu hv e
    let w (p : Th) := rep (ordinary (RightTable.tag p))
    have made (p : Th) : Made (w p) := legal _
    have agree (p : Th) (d : Made p) : T.say p = T.say (w p) := by
      apply (RightTable.fourteen_iff h).mp c p _ d (made p)
      change RightTable.tag p = RightTable.tag (rep (ordinary (RightTable.tag p)))
      rw [← projection (rep _),represented]; rfl
    have eq : ((core g x y).say u).val = ((core g x y).say v).val :=
      congrArg Subtype.val e
    rw [core_say g x y u hu,core_say g x y v hv,normalize x y u hu,normalize x y v hv] at eq
    rw [agree u hu,agree v hv]
    exact f _ _ (made u) (made v) eq
  · exact fun f u v hu hv e => f _ _ hu hv (coarser g x y _ _ hu hv e)

#print axioms erase_pair
#print axioms core_say
#print axioms core_generated
#print axioms coarser
#print axioms core_carries
#print axioms finest
end Reuse
