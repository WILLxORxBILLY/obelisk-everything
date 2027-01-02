
/-! ## 43. The `word` values of the dictionary (DICTIONARY.md row 05) form a group: i^p X^x Z^z on n cells with
    product (x, z, p)(u, w, q) = (x + u, z + w, p + q + 2⟨z, u⟩ mod 4). The inverse and the dual of row 18 behave as
    the evaluator uses them, and X on every cell keeps exactly the words with an even number of Z-type letters. -/
section SignedWords
structure SW where
  x : Nat → Bool
  z : Nat → Bool
  p : Nat
/-- The parity ⟨a, b⟩ over the first n cells. -/
def sdot (n : Nat) (a b : Nat → Bool) : Bool := xs (List.range n) (fun i => a i && b i)
def two (d : Bool) : Nat := if d then 2 else 0
def swmul (n : Nat) (a b : SW) : SW :=
  ⟨fun i => xor (a.x i) (b.x i), fun i => xor (a.z i) (b.z i), (a.p + b.p + two (sdot n a.z b.x)) % 4⟩
def swone : SW := ⟨fun _ => false, fun _ => false, 0⟩
def swinv (n : Nat) (a : SW) : SW := ⟨a.x, a.z, (4 - a.p % 4 + two (sdot n a.z a.x)) % 4⟩
def swdual (n : Nat) (a : SW) : SW := ⟨a.z, a.x, (a.p + two (sdot n a.x a.z)) % 4⟩
theorem sdot_xor_left (n : Nat) (a b c : Nat → Bool) : sdot n (fun i => xor (a i) (b i)) c = xor (sdot n a c) (sdot n b c) := by
  unfold sdot; rw [← xs_xor]; apply xs_congr; intro i
  show (xor (a i) (b i) && c i) = xor (a i && c i) (b i && c i)
  cases a i <;> cases b i <;> cases c i <;> rfl
theorem sdot_xor_right (n : Nat) (a b c : Nat → Bool) : sdot n c (fun i => xor (a i) (b i)) = xor (sdot n c a) (sdot n c b) := by
  unfold sdot; rw [← xs_xor]; apply xs_congr; intro i
  show (c i && xor (a i) (b i)) = xor (c i && a i) (c i && b i)
  cases a i <;> cases b i <;> cases c i <;> rfl
theorem sdot_comm (n : Nat) (a b : Nat → Bool) : sdot n a b = sdot n b a := by
  unfold sdot; apply xs_congr; intro i; cases a i <;> cases b i <;> rfl
theorem sw_ext (a b : SW) (hx : ∀ i, a.x i = b.x i) (hz : ∀ i, a.z i = b.z i) (hp : a.p = b.p) : a = b := by
  cases a; cases b; simp only [SW.mk.injEq]; exact ⟨funext hx, funext hz, hp⟩
/-- Associativity: the phase rule is consistent. -/
theorem swmul_assoc (n : Nat) (a b c : SW) : swmul n (swmul n a b) c = swmul n a (swmul n b c) := by
  apply sw_ext
  · intro i; simp only [swmul]; cases a.x i <;> cases b.x i <;> cases c.x i <;> rfl
  · intro i; simp only [swmul]; cases a.z i <;> cases b.z i <;> cases c.z i <;> rfl
  · simp only [swmul]
    rw [sdot_xor_left, sdot_xor_right]
    generalize sdot n a.z b.x = d1; generalize sdot n a.z c.x = d2; generalize sdot n b.z c.x = d3
    cases d1 <;> cases d2 <;> cases d3 <;> simp [two] <;> omega
theorem swmul_one (n : Nat) (a : SW) (h : a.p < 4) : swmul n a swone = a ∧ swmul n swone a = a := by
  have z0 : ∀ v : Nat → Bool, sdot n v (fun _ => false) = false := fun v => xs_zero _ _ (fun i _ => by simp)
  have z0' : ∀ v : Nat → Bool, sdot n (fun _ => false) v = false := fun v => xs_zero _ _ (fun i _ => rfl)
  constructor
  · apply sw_ext <;> (try intro i) <;> simp [swmul, swone, z0, two]; omega
  · apply sw_ext <;> (try intro i) <;> simp [swmul, swone, z0', two]; omega
theorem swmul_inv (n : Nat) (a : SW) : swmul n a (swinv n a) = swone := by
  apply sw_ext
  · intro i; simp only [swmul, swinv, swone]; cases a.x i <;> rfl
  · intro i; simp only [swmul, swinv, swone]; cases a.z i <;> rfl
  · simp only [swmul, swinv, swone]
    cases sdot n a.z a.x <;> simp [two] <;> omega
theorem swdual_dual (n : Nat) (a : SW) (h : a.p < 4) : swdual n (swdual n a) = a := by
  apply sw_ext
  · intro i; rfl
  · intro i; rfl
  · simp only [swdual]; rw [sdot_comm n a.z a.x]; cases sdot n a.x a.z <;> simp [two] <;> omega
/-- X on every one of the n cells. -/
def allX (n : Nat) : SW := ⟨fun i => decide (i < n), fun _ => false, 0⟩
/-- A word on the n cells survives conjugation by X on every cell exactly when its count of Z-type letters
    (Z, Y, or the real J = XZ) is even (3-studies/memory-and-records/neutral-records/README.md, line 27). -/
theorem survives_flip (n : Nat) (a : SW) (h : a.p < 4) :
    (swmul n (swmul n (allX n) a) (allX n) = a) ↔ ((List.range n).filter a.z).length % 2 = 0 := by
  have hz0 : sdot n (fun _ => false) a.x = false := xs_zero _ _ (fun i _ => rfl)
  have hz1 : sdot n (fun _ => false) (fun i => decide (i < n)) = false := xs_zero _ _ (fun i _ => rfl)
  have hw : sdot n a.z (fun i => decide (i < n)) = decide (((List.range n).filter a.z).length % 2 = 1) := by
    unfold sdot
    rw [xs_congr_mem _ (fun i => a.z i) (List.range n) (fun i hi => by simp [List.mem_range.mp hi]), xs_count]
  have ex : ∀ i, xor (xor (decide (i < n)) (a.x i)) (decide (i < n)) = a.x i := fun i => by
    cases decide (i < n) <;> cases a.x i <;> rfl
  constructor
  · intro e
    have := congrArg SW.p e
    simp only [swmul, allX, hz0, hz1, sdot_xor_left, hw, Bool.false_xor] at this
    revert this; cases hc : decide (((List.range n).filter a.z).length % 2 = 1) <;> simp_all [two] <;> omega
  · intro hev
    apply sw_ext
    · intro i; simp only [swmul, allX]; exact ex i
    · intro i; simp only [swmul, allX]; cases a.z i <;> rfl
    · simp only [swmul, allX, hz0, hz1, sdot_xor_left, hw, Bool.false_xor]
      have : decide (((List.range n).filter a.z).length % 2 = 1) = false := by simp; omega
      rw [this]; simp [two]; omega
end SignedWords
