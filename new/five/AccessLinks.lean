import LinksFive
import AccessTest
import RemoveActor
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Five Activity
namespace AccessLinks
open Cert_AccessTest
local notation "B" => pairD modelD
local notation "p" => alg_p
local notation "z" => alg_z
local notation "a" => (atomProfile (n:=8) 0)
local notation "b" => (atomProfile (n:=8) 1)
local notation "r" => (atomProfile (n:=8) 5)
local notation "d" => (atomProfile (n:=8) 3)
local notation "g" => (atomProfile (n:=8) 4)
local notation "c" => (atomProfile (n:=8) 2)
local notation "t" => (atomProfile (n:=8) 6)

theorem same_inputs : modelD = Cert_Chain.modelD ∧ p = Cert_Chain.alg_p := ⟨rfl,rfl⟩

theorem extra :
    Positive modelD p [z] ∧ Flip modelD p r [z] ∧
    run modelD p [z] = Cert_Chain.alg_pcdg ∧
    (∀ i, LinkFive.actors i → ¬ Row modelD i z) := by
  refine ⟨⟨by decide,trivial⟩,by unfold Flip;decide,by funext j;revert j;decide,?_⟩
  rintro i (rfl|rfl|rfl|rfl) e
  · exact (show B r c ≠ B r z by decide) (e r)
  · exact (show B r d ≠ B r z by decide) (e r)
  · exact (show B p g ≠ B p z by decide) (e p)
  · exact (show B r t ≠ B r z by decide) (e r)

theorem triangle :
    B a b = true ∧ alg_ba = a ∧ alg_ab = b ∧ alg_back = a ∧
    Positive modelD p [b] ∧ Positive modelD p [a,p] ∧
    run modelD p [b] = run modelD p [a,p] := by
  exact ⟨by decide,by funext j;revert j;decide,by funext j;revert j;decide,
    by funext j;revert j;decide,⟨by decide,trivial⟩,⟨by decide,by decide,trivial⟩,
    by funext j;revert j;decide⟩
end AccessLinks
#print axioms AccessLinks.same_inputs
#print axioms AccessLinks.extra
#print axioms AccessLinks.triangle
