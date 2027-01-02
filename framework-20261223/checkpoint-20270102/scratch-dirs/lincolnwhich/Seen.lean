import Ready
namespace Seen
open Which Ready
open Past (oth)
/-- but which acts are ready is not read off the counts: two worlds with the same counts, and "x with y" is ready in one and done in the other -/
theorem ready_not_seen : World [Finite.X, Finite.Y, xy] ∧ World [Finite.X, Finite.Y, yx] ∧ count [Finite.X, Finite.Y, xy] = count [Finite.X, Finite.Y, yx] ∧
    Finite.Item.made Finite.X Finite.Y ∈ [Finite.X, Finite.Y, xy] ∧ Finite.Item.made Finite.X Finite.Y ∉ [Finite.X, Finite.Y, yx] :=
  <count_collides.1, count_collides.2.1, count_collides.2.2.1, by decide, by decide>
#print axioms ready_not_seen
end Seen
