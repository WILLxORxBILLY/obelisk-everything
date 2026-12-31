/-
Audit45Use.lean -- round 45: does a thing that means the whole do what comparing with the whole does? Lean 4.15.0, core only. No `sorry`. Imports Whole (the older one, with the older Past: see `whole/chk`), so it is a file by itself.
`Whole.compare_with_the_whole`: a finite mind that is told at each act "is x other to all that is there now?" makes everything. Here it is told instead "is x other to c?", for one thing c, such as [x, y]. That never changes. So something is left out, whatever the mind.
-/
import Whole
namespace Audit45Use
open Finite (Item Allowed)
open Past (mean2 B2 XY)
open Apart (Mind)
open News (runS)
theorem one_thing_is_no_news {Q : Type} (l : List Q) (fin : ∀ q, q ∈ l) (m : Nat) (c : Item) (q0 : Q) (M : Bool → Mind Q) :
    ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ (runS m (fun _ => B2 (mean2 Finite.X) (mean2 c)) q0 M n).list :=
  News.news_at_rest_misses l fin m M (fun _ => B2 (mean2 Finite.X) (mean2 c)) _ (fun _ => rfl) (by show [Finite.X, Finite.Y].Nodup; decide) 0 _ (fun _ _ => rfl)
end Audit45Use
#print axioms Audit45Use.one_thing_is_no_news
#print axioms Whole.compare_with_the_whole
