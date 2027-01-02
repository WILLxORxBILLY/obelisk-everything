import Std

namespace TrackT.Boundary

-- Conditional numerical implications of the signed cofactor calculation.
theorem height (num h v : Nat) (pos : 0 < num) (small : num < 2^h)
    (valuation : 2^v ∣ num) : v < h := by
  have lt := Nat.lt_of_le_of_lt (Nat.le_of_dvd pos valuation) small
  exact Nat.lt_of_not_ge fun ge => (Nat.not_le_of_lt lt) (Nat.pow_le_pow_right (by decide) ge)

theorem content (h a ell eta delta raw reduced : Nat)
    (scale : ell ≤ a) (bit : delta ≤ 1)
    (cofactor : raw + ell + delta = h + reduced + eta) :
    h + reduced + eta ≤ raw + a + 1 := by omega

def cutoff (H h a eta : Nat) := H + a + 1 - (h + eta)

theorem noFullRank (H h a eta truncated : Nat)
    (spent : cutoff H h a eta ≤ truncated) :
    ¬ ∃ raw reduced ell delta : Nat, raw < H ∧ truncated ≤ reduced ∧
       ell ≤ a ∧ delta ≤ 1 ∧ raw + ell + delta = h + reduced + eta := by
  unfold cutoff at spent
  rintro ⟨raw, reduced, ell, delta, hh, hr, he, hd, hc⟩
  have := content h a ell eta delta raw reduced he hd hc
  omega

def truncated (q : Nat) (e : List Nat) := (e.map (min q)).sum

theorem missing (q : Nat) (e : List Nat)
    (h : ∃ v ∈ e, q ≤ v) : q ≤ truncated q e := by
  obtain ⟨v,hv,ge⟩ := h
  induction e with
  | nil => simp at hv
  | cons a t ih =>
    have ht : truncated q (a :: t) = min q a + truncated q t := by simp [truncated]
    rw [ht]
    rcases List.mem_cons.mp hv with rfl | tail
    · omega
    · have := ih tail
      omega

-- At the 33-ring fixture the common denominator is removed first.
-- The early map is 376u+32v modulo 512.
def injects (q : Nat) : Bool := (List.range 16).all fun i =>
  (List.range 16).all fun j =>
    i == j || ((376*(i/4)+32*(i%4))%q != (376*(j/4)+32*(j%4))%q)
set_option maxHeartbeats 1000000 in
theorem separation33 : injects 128 = true ∧ injects 64 = false := by decide +kernel

#print axioms height
#print axioms content
#print axioms noFullRank
#print axioms missing
#print axioms separation33
end TrackT.Boundary
