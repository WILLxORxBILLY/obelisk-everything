import Init

/-!
# Full readings from common origins

Write the nonempty normalized list of origins as `a :: rest`, with a unique
least origin `a`. The order of the later origins does not matter here. Each
stop contributes a prefix of that same length at every origin. The complete
word determines the common prefix parity stream, even when copies overlap.
All known fixed XORs are understood to have been removed from the target.
-/

namespace Blueprint.Alignment

abbrev Bits := Nat → Bool

def stream (js : List Nat) (i : Nat) : Bool :=
  (js.map (fun j => decide (i < j))).foldr Bool.xor false

def raw (origins js : List Nat) (x : Nat) : Bool :=
  (js.map (fun j =>
    (origins.map (fun l => decide (l ≤ x ∧ x < l + j))).foldr Bool.xor false)).foldr
    Bool.xor false

def term (p : Bits) (x l : Nat) : Bool := if l ≤ x then p (x - l) else false

def word (origins : List Nat) (p : Bits) (x : Nat) : Bool :=
  (origins.map (term p x)).foldr Bool.xor false

theorem word_cons (l : Nat) (ls : List Nat) (p : Bits) (x : Nat) :
    word (l :: ls) p x = (term p x l ^^ word ls p x) := rfl

theorem word_zero (ls : List Nat) (x : Nat) : word ls (fun _ => false) x = false := by
  induction ls with
  | nil => rfl
  | cons l ls ih => simp [word_cons, term, ih]

theorem word_xor (ls : List Nat) (p q : Bits) (x : Nat) :
    word ls (fun i => p i ^^ q i) x = (word ls p x ^^ word ls q x) := by
  induction ls with
  | nil => rfl
  | cons l ls ih =>
    have h : term (fun i => p i ^^ q i) x l = (term p x l ^^ term q x l) := by
      unfold term
      split <;> rfl
    rw [word_cons, word_cons, word_cons, h, ih]
    rw [Bool.xor_assoc, Bool.xor_assoc (term p x l), Bool.xor_left_comm (term q x l)]

theorem one_stop (ls : List Nat) (x j : Nat) :
    word ls (fun i => decide (i < j)) x =
      (ls.map fun l => decide (l ≤ x ∧ x < l + j)).foldr Bool.xor false := by
  unfold word
  apply congrArg (List.foldr Bool.xor false)
  apply List.map_congr_left
  intro l _
  unfold term
  split
  next h =>
    apply decide_eq_decide.mpr
    rw [← Nat.add_lt_add_iff_left (k := l), Nat.add_sub_of_le h, and_iff_right h]
  next h => exact (decide_eq_false_iff_not.mpr (fun bad => h bad.1)).symm

/-- Factor the XOR of all interval masks through one stream. -/
theorem collect (ls js : List Nat) (x : Nat) :
    raw ls js x = word ls (stream js) x := by
  induction js with
  | nil => exact (word_zero _ _).symm
  | cons j js ih =>
    have h : stream (j :: js) = fun i => decide (i < j) ^^ stream js i := rfl
    rw [h, word_xor, one_stop, ← ih]
    rfl

def Bounded (L : Nat) (p : Bits) : Prop := ∀ i, L ≤ i → p i = false

theorem stream_bounded {L : Nat} {js : List Nat} (h : ∀ j ∈ js, j ≤ L) :
    Bounded L (stream js) := by
  intro i hi
  induction js with
  | nil => rfl
  | cons j js ih =>
    have hj : ¬ i < j := by have := h j (by simp); omega
    change (decide (i < j) ^^ stream js i) = false
    rw [ih (fun k hk => h k (List.mem_cons_of_mem _ hk))]
    simp [hj]

def Least (a : Nat) (rest : List Nat) : Prop := ∀ l ∈ rest, a < l

theorem triangular (a : Nat) (rest : List Nat) (p : Bits) (i : Nat) :
    word (a :: rest) p (a + i) = (p i ^^ word rest p (a + i)) := by
  simp [word_cons, term]

theorem earlier {a i : Nat} {rest : List Nat} (h : Least a rest) {p q : Bits}
    (agree : ∀ j, j < i → p j = q j) :
    word rest p (a + i) = word rest q (a + i) := by
  unfold word
  apply congrArg (List.foldr Bool.xor false)
  apply List.map_congr_left
  intro l hl
  have := h l hl
  unfold term
  split
  · apply agree
    omega
  · rfl

/-- Equality at the first L sites starting at a suffices for injectivity on
length-L streams. Neither individual stop identities nor their distribution
are asserted to be recoverable. -/
theorem injective {a L : Nat} {rest : List Nat} (h : Least a rest)
    {p q : Bits} (hp : Bounded L p) (hq : Bounded L q)
    (same : ∀ i, i < L → word (a :: rest) p (a + i) = word (a :: rest) q (a + i)) :
    p = q := by
  funext i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases hi : i < L
    · have eq := same i hi
      rw [triangular, triangular, earlier h ih] at eq
      exact Bool.xor_left_inj.mp eq
    · rw [hp i (by omega), hq i (by omega)]

/-- At each step append just one recovered bit, computed from the known
target bit and strictly earlier recovered coordinates. -/
def recover (a : Nat) (rest : List Nat) (target : Bits) : Nat → Bits
  | 0 => fun _ => false
  | n + 1 =>
    let prev := recover a rest target n
    let bit := target (a + n) ^^ word rest prev (a + n)
    fun i => if i = n then bit else prev i

theorem recover_succ (a : Nat) (rest : List Nat) (target : Bits) (n : Nat) :
    recover a rest target (n + 1) n =
      (target (a + n) ^^ word rest (recover a rest target n) (a + n)) := by
  simp [recover]

theorem recover_unchanged (a : Nat) (rest : List Nat) (target : Bits)
    {n i : Nat} (hi : i ≠ n) :
    recover a rest target (n + 1) i = recover a rest target n i := by
  simp [recover, hi]

theorem recover_bounded (a : Nat) (rest : List Nat) (target : Bits) (L : Nat) :
    Bounded L (recover a rest target L) := by
  induction L with
  | zero => exact fun _ _ => rfl
  | succ n ih =>
    intro i hi
    rw [recover_unchanged _ _ _ (by omega), ih i (by omega)]

theorem recover_block {a : Nat} {rest : List Nat} (h : Least a rest)
    (target : Bits) (L : Nat) :
    ∀ i, i < L → word (a :: rest) (recover a rest target L) (a + i) = target (a + i) := by
  induction L with
  | zero => intro i hi; omega
  | succ n ih =>
    intro i hi
    have prev : ∀ j, j < i →
        recover a rest target (n + 1) j = recover a rest target n j :=
      fun j hj => recover_unchanged _ _ _ (by omega)
    rw [triangular, earlier h prev]
    by_cases eq : i = n
    · subst i
      rw [recover_succ, Bool.xor_assoc, Bool.xor_self, Bool.xor_false]
    · rw [recover_unchanged _ _ _ eq, ← triangular, ih i (by omega)]

theorem recover_word {a L : Nat} {rest : List Nat} (h : Least a rest)
    {p : Bits} (hp : Bounded L p) : recover a rest (word (a :: rest) p) L = p :=
  injective h (recover_bounded _ _ _ _) hp (recover_block h _ _)

/-- A full reading in width W requires the recovered stream and consistency
at every remaining site, including all sites before the first origin. -/
theorem full_iff {a L W : Nat} {rest : List Nat} (h : Least a rest)
    (inside : a + L ≤ W) {p : Bits} (hp : Bounded L p) (target : Bits) :
    let q := recover a rest target L
    (∀ x, x < W → word (a :: rest) p x = target x) ↔
      (∀ i, i < L → p i = q i) ∧
      (∀ x, x < W → (x < a ∨ a + L ≤ x) → word (a :: rest) q x = target x) := by
  intro q
  have hq : Bounded L q := recover_bounded _ _ _ _
  have block : ∀ i, i < L → word (a :: rest) q (a + i) = target (a + i) :=
    recover_block h _ _
  constructor
  · intro all
    have eq : p = q := injective h hp hq (fun i hi =>
      (all (a + i) (by omega)).trans (block i hi).symm)
    exact ⟨fun i _ => congrFun eq i, fun x hx _ => eq ▸ all x hx⟩
  · rintro ⟨agree, outside⟩ x hx
    have eq : p = q := by
      funext i
      by_cases hi : i < L
      · exact agree i hi
      · rw [hp i (by omega), hq i (by omega)]
    rw [eq]
    by_cases edge : x < a ∨ a + L ≤ x
    · exact outside x hx edge
    · have e := block (x - a) (by omega)
      rwa [Nat.add_sub_of_le (show a ≤ x by omega)] at e

/-- The requirements use exactly the threshold events (i+1 ≤ j) of the
population recurrence. The remaining consistency check uses only the target. -/
theorem prefix_requirements {a L W : Nat} {rest js : List Nat} (h : Least a rest)
    (inside : a + L ≤ W) (stops : ∀ j ∈ js, j ≤ L) (target : Bits) :
    let q := recover a rest target L
    (∀ x, x < W → raw (a :: rest) js x = target x) ↔
      (∀ i, i < L →
        (js.map (fun j => decide (i + 1 ≤ j))).foldr Bool.xor false = q i) ∧
      (∀ x, x < W → (x < a ∨ a + L ≤ x) → word (a :: rest) q x = target x) := by
  simp only [collect]
  exact full_iff h inside (stream_bounded stops) target

/-- With origins 2 and 3, a stream 0,1,1 gives 0,1,0 in the leading block.
It forces a one at site 5. The block alone cannot accept a full target. -/
theorem tail_check :
    let target := fun x => decide (x = 3)
    let p := recover 2 [3] target 3
    (List.range 3).map p = [false, true, true] ∧
      word [2, 3] p 5 ≠ target 5 := by
  decide

#print axioms collect
#print axioms stream_bounded
#print axioms triangular
#print axioms earlier
#print axioms injective
#print axioms recover_succ
#print axioms recover_bounded
#print axioms recover_block
#print axioms recover_word
#print axioms full_iff
#print axioms prefix_requirements
#print axioms tail_check

end Blueprint.Alignment
