import CyclicCoherence

/-! Classify all possible coherent orders, including weak (non-strict)
choices of comparisons. The two classes for a fixed bulk act identically
on the two sites. -/
namespace Cross
open Junction
set_option maxHeartbeats 1200000

/-- No change under an equivariant identification of the two routes.
The condition is naturality up to an equivariant 2-cell. -/
theorem gauge {F H : Obj} {p q i : Arrow}
    (a : Exchanges F p) (b : Exchanges H q) (g : Hom F H i)
    (nat : Same (plus p (rotL i)) (plus i q)) : lag p = lag q := by
  have x := chain (show Hom F (rotF F) p from a) (rotate g)
  have y := chain g (show Hom H (rotF H) q from b)
  have eq := (cell_iff x y).mp nat
  have u := a.1 0 1 2
  have v := b.1 0 1 2
  have r := g.1 0 1 2
  have s := g.1 1 2 3
  have zz : (i 2 3 - i 0 1) % 16 = 0 := g.2 0 1
  change (p 0 2 + i 1 3) % 16 = (i 0 2 + q 0 2) % 16 at eq
  change (p 0 1 + p 1 2) % 16 = (q 0 1 + q 1 2) % 16
  simp only [show turn 0 = 1 by rfl, show turn 1 = 2 by rfl, show turn 2 = 3 by rfl] at u v
  omega

theorem transfer {F H : Obj} {p i : Arrow} (a : Exchanges F p) (g : Hom F H i) :
    ∃ q, Exchanges H q ∧ Same (plus p (rotL i)) (plus i q) ∧ lag p = lag q := by
  let q := plus (neg i) (plus p (rotL i))
  have h := chain (show Hom F (rotF F) p from a) (rotate g)
  have k : Hom H (rotF H) q := chain (backwards g) h
  have m : Same (plus p (rotL i)) (plus i q) := by
    rw [cell_iff h (chain g k)]
    simp only [q,measure,plus,neg]
    omega
  exact ⟨q,k,m,gauge a k g m⟩

variable {t : Fin 2} (B : Box t) (s r : Bool) {p : Arrow}

theorem residue (e : Exchanges (route B s r) p) :
    lag p = 4 * (t.val : Int) ∨ lag p = 4 * (t.val : Int) + 8 := by
  have h := twiceLag (fixedHalf B s r) e
  rw [(square B s r).2 p e] at h
  have m : 0 ≤ lag p ∧ lag p < 16 := by unfold lag; omega
  omega

theorem spectrum (k : Int) :
    (∃ q, Exchanges (route B s r) q ∧ lag q = k) ↔
      k = 4 * (t.val : Int) ∨ k = 4 * (t.val : Int) + 8 := by
  constructor
  · rintro ⟨q,e,rfl⟩
    exact residue B s r e
  · intro h
    obtain ⟨q,e⟩ := (square B s r).1
    have m := residue B s r e
    have a := toggle e
    by_cases b : lag q = k
    · exact ⟨q,e,b⟩
    · exact ⟨_,a.1,by rw [a.2]; omega⟩

def order (k : Int) : Nat := if k = 0 then 2 else if k = 8 then 4 else 8

theorem orders (e : Exchanges (route B s r) p) (m : Nat) (hm : 0 < m) :
    (Cancels p (2*m) ↔ t = 0 ∨ m % 2 = 0) ∧
    (Cyclic (route B s r) p (2*m) ↔
       lag p = 0 ∨ (lag p = 8 ∧ m % 2 = 0) ∨ m % 4 = 0) := by
  rw [cancel_iff (fixedHalf B s r) e,action_iff (fixedHalf B s r) e m hm,
      (square B s r).2 p e]
  have h := residue B s r e
  have k : lag p = 0 ∨ lag p = 4 ∨ lag p = 8 ∨ lag p = 12 := by omega
  have a : (t.val:Int) = 0 ∨ (t.val:Int) = 1 := by omega
  rcases k with l|l|l|l <;> rcases a with b|b <;> rw [l,b] <;> omega

theorem exactOrder (e : Exchanges (route B s r) p) (n : Nat) :
    Cyclic (route B s r) p n ↔ 0 < n ∧ n % order (lag p) = 0 := by
  by_cases hn : 0 < n ∧ n % 2 = 0
  · obtain ⟨m,hm,b⟩ : ∃ m : Nat, 0 < m ∧ n = 2*m := ⟨n/2,by omega,by omega⟩
    rw [b,(orders B s r e m hm).2]
    unfold order
    split <;> try split
    all_goals omega
  · constructor
    · exact fun h => (hn ⟨h.1,h.2.1⟩).elim
    · intro h
      unfold order at h
      split at h <;> try split at h
      all_goals omega

theorem fourTest (e : Exchanges (route B s r) p) :
    Cancels p 4 ∧ (Cyclic (route B s r) p 4 ↔ t = 0) ∧
    (Cancels p 2 ↔ t = 0) ∧ Cyclic (route B s r) p 8 := by
  have h := residue B s r e
  have a := orders B s r e 1 (by decide)
  have b := orders B s r e 2 (by decide)
  have c := orders B s r e 4 (by decide)
  change (Cancels p 2 ↔ _) ∧ _ at a
  change (Cancels p 4 ↔ _) ∧ (Cyclic _ _ 4 ↔ _) at b
  change _ ∧ (Cyclic _ _ 8 ↔ _) at c
  exact ⟨b.1.mpr (Or.inr rfl),b.2.trans (by omega),a.1.trans (by omega),c.2.mpr (by omega)⟩

theorem involutive :
    (∃ q, Exchanges (route B s r) q ∧ Cyclic (route B s r) q 2) ↔ t = 0 := by
  constructor
  · rintro ⟨q,e,h⟩
    have z := (exactOrder B s r e 2).mp h
    have a := residue B s r e
    unfold order at z
    split at z <;> try split at z
    all_goals omega
  · intro h
    obtain ⟨q,e,l⟩ := (spectrum B s r 0).mpr (by omega)
    exact ⟨q,e,(exactOrder B s r e 2).mpr (by rw [l]; decide)⟩
end Cross
#print axioms Cross.gauge
#print axioms Cross.transfer
#print axioms Cross.residue
#print axioms Cross.spectrum
#print axioms Cross.orders
#print axioms Cross.exactOrder
#print axioms Cross.fourTest
#print axioms Cross.involutive
