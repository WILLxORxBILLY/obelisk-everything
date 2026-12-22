import RawParticipation

/-! Separate the local tests from composition. On a finite orbit,
preserving distinctions under preparation changes already entails
composability. A right-context injection on representatives is onto. -/
namespace TwistStudy.Memory.React.Formation.Raw
open Return Joint Privilege Circuit
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

def Compose (f : Rules) (x : X) :=
  Reads (fun p : Path × Path => (run f x p.1,run f x p.2)) (fun p => run f x (p.1 ++ p.2))
def Right (f : Rules) (x : X) := ∀ u v t, run f x u ≠ run f x v →
    run f x (u ++ t) ≠ run f x (v ++ t)
def Both (f : Rules) (x : X) := ∀ u v l t y, run f x u ≠ run f x v →
    run f y (l ++ u ++ t) ≠ run f y (l ++ v ++ t)

theorem sufficient (p : Right f x) : Compose f x := by
  classical
  let rep (y : Reach f x) := Classical.choose y.property
  have val (y : Reach f x) : run f x (rep y) = y.val := Classical.choose_spec y.property
  let move (t : Path) (y : Reach f x) : Reach f x := ⟨run f x (rep y ++ t),_,rfl⟩
  have e (u t) (y : Reach f x) (h : run f x (u ++ t) = (move t y).val) :
      run f x u = y.val :=
    (Classical.byContradiction fun n => p u (rep y) t n h).trans (val y)
  have injM (t) : OneOne (move t) := fun y z h =>
    Subtype.ext ((val y).symm.trans (e _ _ z (congrArg Subtype.val h)))
  have transport (u v t : Path) (h : run f x u = run f x v) :
      run f x (u ++ t) = run f x (v ++ t) := by
    obtain ⟨y,a⟩ := surj (injM t) ⟨run f x (u ++ t),_,rfl⟩
    obtain ⟨z,b⟩ := surj (injM t) ⟨run f x (v ++ t),_,rfl⟩
    have l := congrArg Subtype.val a.symm
    have k := congrArg Subtype.val b.symm
    have yz : y = z := Subtype.ext ((e u t y l).symm.trans (h.trans (e v t z k)))
    exact l.trans ((congrArg (fun q => (move t q).val) yz).trans k.symm)
  apply (fibres _ _).mpr
  rintro ⟨u,t⟩ ⟨v,l⟩ h
  obtain ⟨a,b⟩ := Prod.mk.inj h
  exact (transport u v t a).trans ((join _ _ _ _).trans
    ((congrArg (fun z => run f z v) b).trans (join _ _ _ _).symm))

theorem exact_boundary
    (vis : ∀ i (y : Reach f x), (put i y).val.1 = xor y.val.1 (key i))
    (rep : ∀ i (y : Reach f x), put i (put i y) ≠ y)
    (tri : ∀ (y : Reach f x), T y ≠ y ∧ U y ≠ y ∧ T y ≠ U y) :
    (Compose f x ↔ Both f x) ∧ (Compose f x ↔ Right f x) := by
  have a : Compose f x → Both f x :=
    fun p u v l t y => (survives ⟨vis,rep,tri,p⟩ u v l t y).mpr
  have b : Both f x → Right f x := fun p u v t => p u v [] t x
  exact ⟨⟨a,fun p => sufficient (b p)⟩,fun p => b (a p),sufficient⟩

#print axioms sufficient
#print axioms exact_boundary
end TwistStudy.Memory.React.Formation.Raw
