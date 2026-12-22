import Silence

/-!
For the intrinsic group commutator, a single reference realizing every
commutator suffices. Even transporting inverse pairs in one slot forces centrality.
No separation, reverse transfer, or choice of reply operation is assumed.
-/
namespace Obelisk.Transfer
open Obelisk.Grouping Obelisk.Grouping.Replies

variable {G : Type*} [Group G] {r : G}

def K (x p : G) := x * p * x⁻¹ * p⁻¹

def Covers (r : G) : Prop := ∀ x p, ∃ y, K x p = K y r

def Central (G : Type*) [Group G] : Prop := ∀ x p y : G, Commute (K x p) y

theorem silent (x p : G) : K x p = 1 ↔ Commute x p := by
  rw [K,mul_inv_eq_one,mul_inv_eq_iff_eq_mul]
  rfl

theorem empty (p : G) : K 1 p = 1 := by simp [K]

theorem diagonal (p : G) : K p p = 1 := (silent p p).mpr (Commute.refl p)

theorem left_product (x y p : G) :
    K (x*y) p = (x * K y p * x⁻¹) * K x p := by
  simp [K,mul_assoc]

theorem right_product (x p q : G) :
    K x (p*q) = K x p * (p * K x q * p⁻¹) := by
  simp [K,mul_assoc]

/-- Only the original probe must see literal inverses. At the reference,
the product of their lifts merely has to commute with the reference. -/
def InversePairs (r : G) : Prop := ∀ x p u v,
  K x p = K u r → K x⁻¹ p = K v r → K (u*v) r = 1

def Pairs (r : G) : Prop := ∀ x y p u v,
  K x p = K u r → K y p = K v r → K (x*y) p = 1 → K (u*v) r = 1

theorem pairs_of_triples (tri : Transfers K 1 r) : Pairs r := by
  intro x y p u v e f h
  simpa using tri x 1 y p u 1 v e ((empty p).trans (empty r).symm) f (by simpa using h)

theorem inverse_of_pairs (h : Pairs r) : InversePairs r :=
  fun x p u v e f => h x x⁻¹ p u v e f (by simp [empty])

/-- If y commutes with r, then x*y and x agree at r. Lift the pair
x,x⁻¹ to x*y,x⁻¹. This makes the centralizer of r normal. -/
theorem normal_of_inverse (inv : InversePairs r) (x y : G) (h : K y r = 1) :
    K (x*y*x⁻¹) r = 1 := by
  exact inv x r (x*y) x⁻¹ (by rw [left_product,h]; simp) rfl

/-- Right closure forces the exact reply. Rotate a silent product so the
closer is on the left, then undo it. -/
theorem close_reply_of_inverse (inv : InversePairs r) {x w : G} (h : K (x*w) r = 1) :
    K x r = K w⁻¹ r := by
  have rotated : K (w*x) r = 1 := by simpa [mul_assoc] using normal_of_inverse inv w _ h
  calc
    K x r = K (w⁻¹*(w*x)) r := by rw [inv_mul_cancel_left]
    _ = K w⁻¹ r := by rw [left_product,rotated]; simp

theorem separates_of_inverse (inv : InversePairs r) : Separates K 1 r :=
  fun _ _ _ x y => (close_reply_of_inverse inv x).trans (close_reply_of_inverse inv y).symm

/-- The inverses of x and p*x give the same reply at p. Use that reply
to close both lifts at r. This gives the two-Engel identity. -/
theorem engel_of_inverse (cover : Covers r) (inv : InversePairs r) (x p : G) :
    Commute (K x p) p := by
  obtain ⟨u,hu⟩ := cover x p
  obtain ⟨v,hv⟩ := cover (p*x) p
  obtain ⟨w,hw⟩ := cover x⁻¹ p
  have h : K (p*x) p = K x p := by
    rw [hu,hv]
    apply separates_of_inverse inv v u w
    · apply inv (p*x) p v w hv
      rw [← hw]
      simp [K,mul_assoc]
    · exact inv x p u w hu hw
  rw [left_product,diagonal,mul_one,mul_inv_eq_iff_eq_mul] at h
  exact h.symm

/-- Every commutator commutes with r by coverage. Expand at the probe
r*p, then cancel the factor already known to commute with both r and p. -/
theorem central_of_engel (cover : Covers r) (each : ∀ x p : G, Commute (K x p) p) :
    Central G := by
  have ref (x p : G) : Commute (K x p) r := by
    obtain ⟨u,e⟩ := cover x p
    rw [e]
    exact each u r
  intro x q p
  obtain ⟨u,e⟩ := cover x q
  rw [e]
  have both := each u (r*p)
  rw [right_product,(ref u p).symm.mul_inv_cancel] at both
  have tail := (ref u p).mul_right (each u p)
  have first : Commute (K u r) (r*p) := by
    apply mul_right_cancel (b := K u p)
    rw [mul_assoc,← tail.eq,← mul_assoc,both.eq]
    simp only [mul_assoc]
  apply mul_left_cancel (a := r)
  rw [← mul_assoc,← (ref u r).eq,mul_assoc,first.eq,mul_assoc]

theorem central_of_inverse (cover : Covers r) (inv : InversePairs r) : Central G :=
  central_of_engel cover (engel_of_inverse cover inv)

theorem normal (tri : Transfers K 1 r) (x y : G) (h : K y r = 1) :
    K (x*y*x⁻¹) r = 1 :=
  normal_of_inverse (inverse_of_pairs (pairs_of_triples tri)) x y h

theorem close_reply (tri : Transfers K 1 r) {x w : G} (h : K (x*w) r = 1) :
    K x r = K w⁻¹ r :=
  close_reply_of_inverse (inverse_of_pairs (pairs_of_triples tri)) h

theorem separates (tri : Transfers K 1 r) : Separates K 1 r :=
  separates_of_inverse (inverse_of_pairs (pairs_of_triples tri))

theorem engel (cover : Covers r) (tri : Transfers K 1 r) (x p : G) :
    Commute (K x p) p :=
  engel_of_inverse cover (inverse_of_pairs (pairs_of_triples tri)) x p

theorem central (cover : Covers r) (tri : Transfers K 1 r) : Central G :=
  central_of_inverse cover (inverse_of_pairs (pairs_of_triples tri))

theorem split (h : Central G) : Interchange.Split (K (G := G)) where
  self := diagonal
  left x y p := by
    rw [left_product,(h y p x).symm.mul_inv_cancel,(h y p (K x p)).eq]
  right x p q := by
    rw [right_product,(h x q p).symm.mul_inv_cancel]

/-- Even just splitting in the second slot entails centrality. -/
theorem central_of_right (h : Other (K (G := G)) (· * ·)) : Central G := by
  intro x p y
  have e := h y p x
  rw [right_product,mul_right_inj,mul_inv_eq_iff_eq_mul] at e
  exact e.symm

theorem split_iff : Interchange.Split (K (G := G)) ↔ Central G :=
  ⟨fun h => central_of_right (fun p q x => h.right x p q),split⟩

/-- Central commutators transfer in the first slot to every reference,
even one whose replies cover only a proper subset. -/
theorem transfers (h : Central G) (r : G) : Transfers K 1 r := by
  intro a b c p u v w i j k zero
  rw [(split h).left,(split h).left,i,j,k] at zero
  rwa [(split h).left,(split h).left]

/-- The second slot also transports silence into the first slot. -/
theorem across (h : Central G) (r : G) :
    ∀ a b c p u v w, K p a = K u r → K p b = K v r → K p c = K w r →
      K p ((a*b)*c) = 1 → K ((u*v)*w) r = 1 := by
  intro a b c p u v w i j k zero
  rw [(split h).right,(split h).right,i,j,k] at zero
  rwa [(split h).left,(split h).left]

theorem central_iff (cover : Covers r) : Transfers K 1 r ↔ Central G :=
  ⟨central cover,fun h => transfers h r⟩

/-- With one covering reference the local insertion at each probe is
already equivalent to centrality. It compares no replies across probes. -/
theorem insertion_iff (cover : Covers r) :
    (∀ x p : G, K (p*x) p = K x p) ↔ Central G := by
  constructor
  · intro h
    apply central_of_engel cover
    intro x p
    have e := h x p
    rw [left_product,diagonal,mul_one,mul_inv_eq_iff_eq_mul] at e
    exact e.symm
  · intro h x p
    rw [(split h).left,diagonal,one_mul]

theorem pair_iff (cover : Covers r) : Pairs r ↔ Central G :=
  ⟨fun h => central_of_inverse cover (inverse_of_pairs h),
   fun h => pairs_of_triples (transfers h r)⟩

theorem inverse_iff (cover : Covers r) : InversePairs r ↔ Central G :=
  ⟨central_of_inverse cover,fun h => inverse_of_pairs ((pair_iff cover).mpr h)⟩

end Obelisk.Transfer
#print axioms Obelisk.Transfer.insertion_iff
#print axioms Obelisk.Transfer.inverse_iff
#print axioms Obelisk.Transfer.pair_iff
#print axioms Obelisk.Transfer.central_iff
#print axioms Obelisk.Transfer.split_iff
#print axioms Obelisk.Transfer.across
