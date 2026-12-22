import Invariant
import AllShort

/-! Sharp length using the same observation predicate on both sides.
Realizing each required record is enough. No state names are supplied. -/
namespace ChangeQuestion.Optimal
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
open Reconstruction Reconstruction.Ask Return Word
set_option autoImplicit false

def test : List Ask := [X,Z,Y,Z,Y,X,Y,X,Z]

def Identifies (w : List Ask) : Prop :=
  ∀ (S : Type) (M : Machine Ask S), Echo.AtMostFour S →
    (∀ p : G, ∃ s, Agrees M After.core s p w) →
    ∃ e : S → G, Bijective e ∧ ∃ k : Bool, ∀ q s,
      M.answer q s = xor (After.core.answer q (e s)) k ∧
      e (M.step q s) = After.core.step q (e s)

theorem identifies : Identifies test := by
  intro S M small data
  have h : observed M := by
    intro p
    obtain ⟨s,hs⟩ := data p
    refine ⟨s, ?_⟩
    rw [← Word.native]
    simp only [nine, Prod.mk.injEq]
    exact ⟨hs [] X Z [Y,Z,Y,X,Y,X,Z] rfl,
      hs [X] Z Y [Z,Y,X,Y,X,Z] rfl,
      hs [X,Z] Y Z [Y,X,Y,X,Z] rfl,
      hs [X,Z,Y] Z Y [X,Y,X,Z] rfl,
      hs [X,Z,Y,Z] Y X [Y,X,Z] rfl,
      hs [X,Z,Y,Z,Y] X Y [X,Z] rfl,
      hs [X,Z,Y,Z,Y,X] Y X [Z] rfl,
      hs [X,Z,Y,Z,Y,X,Y] X Z [] rfl⟩
  exact ⟨index M,nine_questions M small h⟩

theorem minimal (w : List Ask) (idw : Identifies w) : 9 ≤ w.length := by
  apply Classical.byContradiction
  intro h
  obtain ⟨M,agrees,no⟩ := Short.all_shorter w (by omega)
  have small : Echo.AtMostFour G := Echo.small_of_cover (e := fun p => p) (fun p => ⟨p,rfl⟩)
  obtain ⟨e,_,k,eq⟩ := idw G M small (fun p => ⟨p,agrees p⟩)
  exact no ⟨e,k,eq⟩

theorem nine_is_optimal :
    test.length = 9 ∧ Identifies test ∧ ∀ w, Identifies w → test.length ≤ w.length :=
  ⟨rfl,identifies,minimal⟩

end ChangeQuestion.Optimal
#print axioms ChangeQuestion.Optimal.identifies
#print axioms ChangeQuestion.Optimal.minimal
#print axioms ChangeQuestion.Optimal.nine_is_optimal
