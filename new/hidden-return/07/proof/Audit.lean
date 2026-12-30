import Flow
namespace Reaudit
open OneWait OneWait.Flow Cutoff

-- One selected positive atom is enough, without a disjoint-mask hypothesis.
theorem mask_positive (X M : Nat → Bool) (P : Nat) (hp : 0 < P)
    (start : X 0 = false) (rise : X 1 = true) (back : X P = X 0)
    (law : ∀ i, X i = true → X (i+1) = false → M i = true ∨ M (i+1) = true)
    (w u d : Rat) (hw : 0 < w) (hd : 0 < d)
    (bound : ∀ i, M i = true → w ≤ d*u) : 0 < u := by
  obtain ⟨i,_,e⟩ := positive_mask X M P hp start rise back law
  have := bound i e
  apply Classical.byContradiction; intro absent
  have := Rat.mul_nonneg (show 0 ≤ d by grind) (show 0 ≤ -u by grind)
  grind

theorem filler_room (a b both cap : Rat) (ha : 0 ≤ a)
    (inter : 0 ≤ both) (same : a=b) (small : 4*a ≤ cap) :
    0 ≤ cap/2-a ∧ cap/2-a ≤ cap-(a+b-both) ∧ b+(cap/2-a) = cap/2 := by
  grind

theorem cross_filler (a b j m : Rat)
    (h : 2*(a+j)=m) (k : 2*(b+j)=m) : a=b := by grind

-- The padded auxiliary calendar works for every n strictly below P.
def aux (P n j : Nat) := code (n-j%P)
theorem aux_ok (P n : Nat) (hn : n<P) (j : Nat) :
    step (aux P n j) (aux P n (j+1)) := by
  unfold aux
  have sm := Nat.mod_lt j (show 0<P by omega)
  rw [← Nat.mod_add_mod j P 1]
  by_cases wrap : j%P+1=P
  · rw [wrap,Nat.mod_self,show n-j%P=0 by omega,Nat.sub_zero]
    exact padded_return n
  rw [Nat.mod_eq_of_lt (show j%P+1<P by omega)]
  by_cases left : j%P < n
  · rw [show n-j%P = n-(j%P+1)+1 by omega]
    exact descent _
  · rw [show n-j%P=0 by omega,show n-(j%P+1)=0 by omega]
    exact padded_return 0

theorem coast (P n j : Nat) (_hp : 0<P) :
    aux P n (j+P) = aux P n j ∧ aux P n 0 = code n := by
  simp [aux]

-- The earlier trace theorem used normalized rows. Only the physical, scaled
-- event needs to return, and a single sealed drop suffices for cancellation.
theorem from_physical (D : Table) (p : Nat → Instr) (init : Nat → Nat)
    (entry : matchRow D 0 ⟨0,init,0⟩)
    (rules : ∀ i l, D.atPC i l = 1 → Local D i (p l))
    (P : Nat) (pos : 0 < P)
    (X M : Nat → Bool) (x0 : X 0 = false) (x1 : X 1 = true) (period : X P = X 0)
    (drop : ∀ i, X i = true → X (i+1) = false → M i = true ∨ M (i+1) = true)
    (w u d : Rat) (hw : 0 < w) (hd : 0 < d) (bound : ∀ i, M i = true → w ≤ d*u)
    (back : u*D.time P = u*D.time 0) :
    ∃ j, j < P ∧ p (execute p init j).pc = Instr.halt := by
  have active := mask_positive X M P pos x0 x1 period drop w u d hw hd bound
  apply forced_halt D p init entry rules P pos
  by_cases lt : D.time P < D.time 0
  · have := Rat.mul_pos active (show 0 < D.time 0-D.time P by grind)
    grind
  by_cases gt : D.time 0 < D.time P
  · have := Rat.mul_pos active (show 0 < D.time P-D.time 0 by grind)
    grind
  grind

#print axioms mask_positive
#print axioms filler_room
#print axioms cross_filler
#print axioms aux_ok
#print axioms coast
#print axioms from_physical
end Reaudit
