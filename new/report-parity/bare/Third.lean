import SeedClose

/-! At a third-meaning actor it suffices to check the two seed orders.
Two other short equalities test both sides at once. -/
namespace SeedSteps
open TwoIsForced TwoIsForced.Reading Bonus Bonus.S RightTable.Tag SeedActors BareReturn
set_option autoImplicit false
variable {R : Reading}

theorem lifted (a : By R R.X) (b : By R R.Y) (i j : S) :
    R.turn (value R i) (value R j) = value R (Bonus.read.turn i j) := by
  unfold turn
  rw [meaning,meaning]
  split
  · rfl
  next n => exact table a b _ _ n

theorem third_test (a : By R R.X) (b : By R R.Y) (g : Generated R)
    (c : R.S) (m : R.m c = .z) :
    R.Carries ↔ Origin.second R c R.X R.Y ∧ Origin.second R c R.Y R.X := by
  have e : R.m R.X ≠ R.m R.Y := by rw [R.mX,R.mY]; decide
  refine ⟨fun h => ⟨h _ _ _ e,h _ _ _ e.symm⟩,?_⟩
  obtain ⟨w,hw,rfl⟩ := g c
  rw [normal a b w hw,meaning] at m
  rw [normal a b w hw,join_iff a b g]
  let x₀ := ordinary t0
  let y₀ := ordinary t1
  let z₀ := Bonus.read.say w
  have move (i j : S) (d : Bonus.read.m i ≠ Bonus.read.m j) :
      R.op (R.turn (value R z₀) (value R i)) (R.turn (value R z₀) (value R j)) =
      value R (Bonus.read.op (Bonus.read.turn z₀ i) (Bonus.read.turn z₀ j)) := by
    rw [lifted a b,lifted a b]
    exact table a b _ _ (turn_mean z₀ d)
  have paths (i : S) (mi : Bonus.read.m i = .z) :
      Bonus.read.op (Bonus.read.turn i x₀) (Bonus.read.turn i y₀) = ordinary t2 ∧
      Bonus.read.op (Bonus.read.turn i y₀) (Bonus.read.turn i x₀) = ordinary t3 := by
    cases i with
    | xy | yx => exact ⟨rfl,rfl⟩
    | ordinary j => cases j <;> first | contradiction | exact ⟨rfl,rfl⟩
  have f := move x₀ y₀ (by decide)
  have r := move y₀ x₀ (by decide)
  rw [(paths z₀ m).1] at f
  rw [(paths z₀ m).2] at r
  rintro ⟨u,v⟩
  have k (j : S) (t : Bonus.read.m j = .z) :
      R.turn (value R z₀) (value R j) = value R j := by
    rw [turn,if_pos (by rw [meaning,meaning,t]; exact m.symm)]
  exact ⟨(k xy rfl).symm.trans (u.trans f),(k yx rfl).symm.trans (v.trans r)⟩

def Cross (R : Reading) :=
  R.op R.X R.Y = R.op R.Y (R.op R.Y (R.op R.Y R.X)) ∧
  R.op R.Y R.X = R.op R.X (R.op R.X (R.op R.X R.Y))

theorem both_iff (a : By R R.X) (b : By R R.Y) (g : Generated R) :
    R.Carries ∧ R.CarriesFirst ↔ Cross R := by
  constructor
  · intro h
    have q := (RightTable.eight_iff g).mp h
    exact ⟨q _ _ (legal xy) (legal (ordinary t11)) rfl,
      q _ _ (legal yx) (legal (ordinary t10)) rfl⟩
  · rintro ⟨u,v⟩
    change value R xy = value R (ordinary t11) at u
    change value R yx = value R (ordinary t10) at v
    let f (j : R.S) := R.turn R.X (R.turn R.X (R.turn R.X (R.turn R.X j)))
    have four (i : S) : f (value R i) = value R
        (Bonus.read.turn (ordinary t0) (Bonus.read.turn (ordinary t0)
        (Bonus.read.turn (ordinary t0) (Bonus.read.turn (ordinary t0) i)))) := by
      change R.turn (value R (ordinary t0)) (R.turn (value R (ordinary t0))
        (R.turn (value R (ordinary t0)) (R.turn (value R (ordinary t0)) (value R i)))) = _
      rw [lifted a b,lifted a b,lifted a b,lifted a b]
    have p : value R xy = value R (ordinary t2) :=
      u.trans ((four (ordinary t11)).symm.trans ((congrArg f u).symm.trans (four xy)))
    have q : value R yx = value R (ordinary t3) :=
      v.trans ((four (ordinary t10)).symm.trans ((congrArg f v).symm.trans (four yx)))
    have h := (join_iff a b g).mpr ⟨p,q⟩
    exact ⟨h,(RightTable.upgrade g h).mp u⟩

#print axioms lifted
#print axioms third_test
#print axioms both_iff
end SeedSteps
