import Definitions

/-!
The empty optional mask forces three disjoint marginal equations on the
six two-name triples for each unordered pair. Adding the twelve diagonal
marginals then counts each of these triples once and each constant three
times. Mask one forces a third completion for an unequal pair.
-/
set_option autoImplicit false
namespace OthernessThreshold

theorem digit_zero (t : Nat) : digit t = 0 ↔ t = 0 := by
  cases t <;> simp [digit]

theorem empty_silent {b : Bag} (h : mask b = 0) : Silent b := by
  unfold mask at h
  unfold Silent
  rw [← digit_zero (count b 1 2), ← digit_zero (count b 1 3), ← digit_zero (count b 2 1),
      ← digit_zero (count b 2 3), ← digit_zero (count b 3 1), ← digit_zero (count b 3 2)]
  omega

theorem nonempty_budget {b : Bag} {d m : Nat} (h : Legal b d m) (e : mask b = 1) : 3 ≤ m := by
  have pos : count b 1 2 ≠ 0 := by
    intro h0
    unfold mask at e
    rw [h0, show digit 0 = 0 from rfl] at e
    omega
  have hit : b 1 0 2 + b 0 1 3 + b 3 2 0 + b 2 3 1 ≠ 0 := pos
  have e10 : b 1 0 0 + b 1 0 1 + b 1 0 2 + b 1 0 3 = m := (h.1 1 0).1
  have a10 : 0 < b 1 0 1 := (h.2 1 0).2.1
  have b10 : 0 < b 1 0 0 := (h.2 0 1).2.2
  have e01 : b 0 1 0 + b 0 1 1 + b 0 1 2 + b 0 1 3 = m := (h.1 0 1).1
  have a01 : 0 < b 0 1 0 := (h.2 0 1).2.1
  have b01 : 0 < b 0 1 1 := (h.2 1 0).2.2
  have e32 : b 3 2 0 + b 3 2 1 + b 3 2 2 + b 3 2 3 = m := (h.1 3 2).1
  have a32 : 0 < b 3 2 3 := (h.2 3 2).2.1
  have b32 : 0 < b 3 2 2 := (h.2 2 3).2.2
  have e23 : b 2 3 0 + b 2 3 1 + b 2 3 2 + b 2 3 3 = m := (h.1 2 3).1
  have a23 : 0 < b 2 3 2 := (h.2 2 3).2.1
  have b23 : 0 < b 2 3 3 := (h.2 3 2).2.2
  omega

def row (b : Bag) (i j : Label) := b i i j + b i j i + b j i i

theorem forced_rows {b : Bag} {d m : Nat} (h : Legal b d m) (e : mask b = 0) :
    row b 0 1 + row b 1 0 = 3 * m ∧
    row b 0 2 + row b 2 0 = 3 * m ∧
    row b 0 3 + row b 3 0 = 3 * m ∧
    row b 1 2 + row b 2 1 = 3 * m ∧
    row b 1 3 + row b 3 1 = 3 * m ∧
    row b 2 3 + row b 3 2 = 3 * m := by
  obtain ⟨s12,s13,s21,s23,s31,s32⟩ := empty_silent e
  have c12 : b 1 0 2 + b 0 1 3 + b 3 2 0 + b 2 3 1 = 0 := s12
  have c13 : b 1 0 3 + b 0 1 2 + b 3 2 1 + b 2 3 0 = 0 := s13
  have c21 : b 2 0 1 + b 3 1 0 + b 0 2 3 + b 1 3 2 = 0 := s21
  have c23 : b 2 0 3 + b 3 1 2 + b 0 2 1 + b 1 3 0 = 0 := s23
  have c31 : b 3 0 1 + b 2 1 0 + b 1 2 3 + b 0 3 2 = 0 := s31
  have c32 : b 3 0 2 + b 2 1 3 + b 1 2 0 + b 0 3 1 = 0 := s32
  have p01 : row b 0 1 + row b 1 0 = 3*m := by
    unfold row
    have e0 : b 0 1 0 + b 0 1 1 + b 0 1 2 + b 0 1 3 = m := (h.1 0 1).1
    have e2 : b 0 0 1 + b 1 0 1 + b 2 0 1 + b 3 0 1 = m := (h.1 0 1).2.2
    have e1 : b 1 0 0 + b 1 1 0 + b 1 2 0 + b 1 3 0 = m := (h.1 1 0).2.1
    omega
  have p02 : row b 0 2 + row b 2 0 = 3*m := by
    unfold row
    have e0 : b 0 2 0 + b 0 2 1 + b 0 2 2 + b 0 2 3 = m := (h.1 0 2).1
    have e2 : b 0 0 2 + b 1 0 2 + b 2 0 2 + b 3 0 2 = m := (h.1 0 2).2.2
    have e1 : b 2 0 0 + b 2 1 0 + b 2 2 0 + b 2 3 0 = m := (h.1 2 0).2.1
    omega
  have p03 : row b 0 3 + row b 3 0 = 3*m := by
    unfold row
    have e0 : b 0 3 0 + b 0 3 1 + b 0 3 2 + b 0 3 3 = m := (h.1 0 3).1
    have e2 : b 0 0 3 + b 1 0 3 + b 2 0 3 + b 3 0 3 = m := (h.1 0 3).2.2
    have e1 : b 3 0 0 + b 3 1 0 + b 3 2 0 + b 3 3 0 = m := (h.1 3 0).2.1
    omega
  have p12 : row b 1 2 + row b 2 1 = 3*m := by
    unfold row
    have e0 : b 1 2 0 + b 1 2 1 + b 1 2 2 + b 1 2 3 = m := (h.1 1 2).1
    have e2 : b 0 1 2 + b 1 1 2 + b 2 1 2 + b 3 1 2 = m := (h.1 1 2).2.2
    have e1 : b 2 0 1 + b 2 1 1 + b 2 2 1 + b 2 3 1 = m := (h.1 2 1).2.1
    omega
  have p13 : row b 1 3 + row b 3 1 = 3*m := by
    unfold row
    have e0 : b 1 3 0 + b 1 3 1 + b 1 3 2 + b 1 3 3 = m := (h.1 1 3).1
    have e2 : b 0 1 3 + b 1 1 3 + b 2 1 3 + b 3 1 3 = m := (h.1 1 3).2.2
    have e1 : b 3 0 1 + b 3 1 1 + b 3 2 1 + b 3 3 1 = m := (h.1 3 1).2.1
    omega
  have p23 : row b 2 3 + row b 3 2 = 3*m := by
    unfold row
    have e0 : b 2 3 0 + b 2 3 1 + b 2 3 2 + b 2 3 3 = m := (h.1 2 3).1
    have e2 : b 0 2 3 + b 1 2 3 + b 2 2 3 + b 3 2 3 = m := (h.1 2 3).2.2
    have e1 : b 3 0 2 + b 3 1 2 + b 3 2 2 + b 3 3 2 = m := (h.1 3 2).2.1
    omega
  exact ⟨p01,p02,p03,p12,p13,p23⟩

theorem empty_budget {b : Bag} {d m : Nat} (h : Legal b d m) (e : mask b = 0) :
    18*m + 12 ≤ 12*d := by
  obtain ⟨p01,p02,p03,p12,p13,p23⟩ := forced_rows h e
  have d0 : row b 0 1 + row b 0 2 + row b 0 3 + 3 ≤ 3*d := by
    unfold row
    have p : 0 < b 0 0 0 := (h.2 0 0).1
    have e0 : b 0 0 0 + b 0 0 1 + b 0 0 2 + b 0 0 3 = d := (h.1 0 0).1
    have e1 : b 0 0 0 + b 0 1 0 + b 0 2 0 + b 0 3 0 = d := (h.1 0 0).2.1
    have e2 : b 0 0 0 + b 1 0 0 + b 2 0 0 + b 3 0 0 = d := (h.1 0 0).2.2
    omega
  have d1 : row b 1 0 + row b 1 2 + row b 1 3 + 3 ≤ 3*d := by
    unfold row
    have p : 0 < b 1 1 1 := (h.2 1 1).1
    have e0 : b 1 1 0 + b 1 1 1 + b 1 1 2 + b 1 1 3 = d := (h.1 1 1).1
    have e1 : b 1 0 1 + b 1 1 1 + b 1 2 1 + b 1 3 1 = d := (h.1 1 1).2.1
    have e2 : b 0 1 1 + b 1 1 1 + b 2 1 1 + b 3 1 1 = d := (h.1 1 1).2.2
    omega
  have d2 : row b 2 0 + row b 2 1 + row b 2 3 + 3 ≤ 3*d := by
    unfold row
    have p : 0 < b 2 2 2 := (h.2 2 2).1
    have e0 : b 2 2 0 + b 2 2 1 + b 2 2 2 + b 2 2 3 = d := (h.1 2 2).1
    have e1 : b 2 0 2 + b 2 1 2 + b 2 2 2 + b 2 3 2 = d := (h.1 2 2).2.1
    have e2 : b 0 2 2 + b 1 2 2 + b 2 2 2 + b 3 2 2 = d := (h.1 2 2).2.2
    omega
  have d3 : row b 3 0 + row b 3 1 + row b 3 2 + 3 ≤ 3*d := by
    unfold row
    have p : 0 < b 3 3 3 := (h.2 3 3).1
    have e0 : b 3 3 0 + b 3 3 1 + b 3 3 2 + b 3 3 3 = d := (h.1 3 3).1
    have e1 : b 3 0 3 + b 3 1 3 + b 3 2 3 + b 3 3 3 = d := (h.1 3 3).2.1
    have e2 : b 0 3 3 + b 1 3 3 + b 2 3 3 + b 3 3 3 = d := (h.1 3 3).2.2
    omega
  omega

theorem necessary {d m : Nat} (h : Free d m) :
    3 ≤ m ∧ 1 + (3*m + 1)/2 ≤ d := by
  obtain ⟨b,hb,eb⟩ := h 0
  obtain ⟨c,hc,ec⟩ := h 1
  have hm := nonempty_budget hc ec
  have hd := empty_budget hb eb
  omega

#print axioms necessary
#print axioms digit_zero
#print axioms empty_silent
#print axioms nonempty_budget
#print axioms forced_rows
#print axioms empty_budget
end OthernessThreshold
