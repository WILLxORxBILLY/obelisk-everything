import Signs
import Sign
import LinksSpectator

open ObeliskDictionary Preservation Oriented
namespace LinksSigns
open Cert_Signs in
theorem reads :
    let a : P 2 := atomProfile 0
    let b : P 2 := atomProfile 1
    let f := fun u v => List.zipWith (fun x y => (pairD modelD x (rot modelD u v y)).toNat)
      case_tX case_tY
    f a b = read_firstXY ∧ f b a = read_secondXY ∧
    List.zipWith (fun x y => (pairD modelD x y).toNat) case_tX case_tY = read_positive := by
  decide

open Cert_Spectator LinksSpectator in
theorem no_sign : ¬ ∃ s, Coherent modelD s := by
  intro e
  have small := (signs modelD modelD_valid.1 modelD_valid.2 (a:=a) (b:=b) (by decide)).mp e
  exact (show pairD modelD d c ≠ false by decide) (small c (by decide) (by decide) d)
end LinksSigns
#print axioms LinksSigns.reads
#print axioms LinksSigns.no_sign
