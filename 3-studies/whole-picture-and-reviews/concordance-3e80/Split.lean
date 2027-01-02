import Obelisk.Recovery
namespace Split
variable {X : Type} (M : X → Type) (P : ∀ x y, M x → M y)
variable (join : ∀ x y z m, P y z (P x y m) = P x z m)
-- P represents the common effect of nonempty active paths between endpoints.
def Core (r : X) := {m : M r // P r r m = m}
def pack (r x : X) (m : M x) : Core M P r := ⟨P x r m,join x r r m⟩
def unpack (r x : X) (k : Core M P r) : M x := P r x k.val
include join
theorem chart (r x : X) (k : Core M P r) :
    pack M P join r x (unpack M P r x k) = k := by
  apply Subtype.ext
  exact (join r x r k.val).trans k.property
theorem transport (r x y : X) (m : M x) :
    unpack M P r y (pack M P join r x m) = P x y m := join x r y m
theorem erasure (r x : X) :
    (∀ m, P x x m = m) ↔ Function.Surjective (unpack M P r x) := by
  constructor
  · exact fun h m => ⟨pack M P join r x m,(join x r x m).trans (h m)⟩
  · intro h m
    obtain ⟨k,rfl⟩ := h m
    exact join r x x k.val
omit join
theorem realize {K : Type} (d : ∀ x, M x → K) (e : ∀ x, K → M x)
    (h : ∀ x k, d x (e x k) = k) (x y z : X) (m : M x) :
    e z (d y (e y (d x m))) = e z (d x m) := by rw [h]
#print axioms chart
#print axioms transport
#print axioms erasure
#print axioms realize
end Split
