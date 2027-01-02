/-! # A law that stops a pair for good makes the record depend on the order. Lean 4.15.0, core only.
Agent-written (framework session), Dec 28, 2026. An item is its derivation (F13; step 85). A run is a list of acts, oldest first;
each act is allowed by the law L, which may read anything in the present record. -/
namespace StopsForGood
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
abbrev Act := Item × Item
def make (p : Act) : Item := .made p.1 p.2
/-- the things present after the acts (oldest first) -/
def things (S : List Item) (h : List Act) : List Item := S ++ h.map make
/-- every act is allowed by L at the record before it -/
def Allowed (L : List Item → Act → Bool) (S : List Item) : List Act → Prop
  | [] => True
  | a :: t => L S a = true ∧ Allowed L (S ++ [make a]) t
theorem make_inj {p q : Act} (h : make p = make q) : p = q := by
  cases p; cases q; simp only [make, Item.made.injEq] at h; rw [h.1, h.2]
theorem things_cons (S : List Item) (a : Act) (t : List Act) : things S (a :: t) = things (S ++ [make a]) t := by simp [things]
/-- after the first act p, L never allows q in any record that holds what p made -/
def StopsAfter (L : List Item → Act → Bool) (p q : Act) : Prop := ∀ R, make p ∈ R → L R q = false
theorem never_done (L : List Item → Act → Bool) (p q : Act) (st : StopsAfter L p q) :
    ∀ (S : List Item) (t : List Act), make p ∈ S → Allowed L S t → q ∉ t
  | _, [], _, _ => by simp
  | S, a :: t, hp, ⟨ha, ht⟩ => by
    intro hq
    rcases List.mem_cons.mp hq with e | e
    · rw [← e, st S hp] at ha; cases ha
    · exact never_done L p q st (S ++ [make a]) t (List.mem_append_left _ hp) ht e
/-- **1. Two orders, two records.** If L allows p and q at S, and once p is done L never allows q again, then every run that begins
with q holds what q makes, and no run that begins with p ever does. So which things are present depends on the order of the acts. -/
theorem order_decides (L : List Item → Act → Bool) (S : List Item) (p q : Act) (hpq : p ≠ q) (notS : make q ∉ S)
    (st : StopsAfter L p q) (t t' : List Act) (r1 : Allowed L S (q :: t)) (r2 : Allowed L S (p :: t')) :
    make q ∈ things S (q :: t) ∧ make q ∉ things S (p :: t') := by
  refine ⟨by simp [things], fun h => ?_⟩
  have nd := never_done L p q st (S ++ [make p]) t' (by simp) r2.2
  simp only [things, List.map_cons, List.mem_append, List.mem_cons, List.mem_map] at h
  rcases h with h | h | ⟨a, ha, e⟩
  · exact notS h
  · exact hpq (make_inj h).symm
  · exact nd (make_inj e ▸ ha)
/-! ## `noCopy` on one pair: x = 1, y = 2, x + y = 3 -/
def mean : Item → Nat | .start 0 => 1 | .start _ => 2 | .made u v => Nat.xor (mean u) (mean v)
def B (a b : Nat) : Bool := a != 0 && b != 0 && a != b
/-- the law of step 79: fire a positive pair unless something present already means what it would make -/
def noCopy (R : List Item) (p : Act) : Bool := B (mean p.1) (mean p.2) && !(R.any fun r => mean r == Nat.xor (mean p.1) (mean p.2))
def x : Item := .start 0
def y : Item := .start 1
/-- what is still allowed among the present things -/
def open_ (L : List Item → Act → Bool) (R : List Item) : List Act := R.flatMap fun u => (R.filter fun v => L R (u, v)).map fun v => (u, v)
/-- **2. noCopy, from one x and one y: fire (x, y) first, or (y, x) first. Both runs are complete (nothing more is allowed), and they hold
different things: [x, y] in one, [y, x] in the other.** -/
theorem noCopy_two_records : Allowed noCopy [x, y] [(x, y)] ∧ Allowed noCopy [x, y] [(y, x)] ∧
    open_ noCopy (things [x, y] [(x, y)]) = [] ∧ open_ noCopy (things [x, y] [(y, x)]) = [] ∧
    things [x, y] [(x, y)] ≠ things [x, y] [(y, x)] ∧ make (y, x) ∉ things [x, y] [(x, y)] := by
  refine ⟨⟨by decide, trivial⟩, ⟨by decide, trivial⟩, by decide, by decide, by decide, by decide⟩
theorem noCopy_stops_for_good : StopsAfter noCopy (x, y) (y, x) := by
  intro R h
  unfold noCopy; simp only [Bool.and_eq_false_iff, Bool.not_eq_false', List.any_eq_true]
  right; exact ⟨make (x, y), h, by decide⟩
/-! ## Every law on counts, one step on -/
def cnt (R : List Item) (m : Nat) : Nat := (R.filter fun r => mean r == m).length
/-- a law of step 81's kind: it reads how many items mean u, v and u + v (none means 0 here, since only other pairs fire) -/
def ofCounts (f : Nat → Nat → Nat → Bool) (R : List Item) (p : Act) : Bool :=
  B (mean p.1) (mean p.2) && f (cnt R (mean p.1)) (cnt R (mean p.2)) (cnt R (Nat.xor (mean p.1) (mean p.2)))
def pairs3 (R : List Item) : List Act := R.flatMap fun u => R.map fun v => (u, v)
def alike (R : List Item) : Bool := (pairs3 R).all fun p => !B (mean p.1) (mean p.2) ||
  (cnt R (mean p.1) == 1 && cnt R (mean p.2) == 1 && cnt R (Nat.xor (mean p.1) (mean p.2)) == 1)
/-- **3. After the first act, every other pair reads the same three counts, 1, 1, 1,** whichever act came first. -/
theorem all_alike : alike (things [x, y] [(x, y)]) = true ∧ alike (things [x, y] [(y, x)]) = true := by decide
theorem reads_one_bit (f : Nat → Nat → Nat → Bool) (R : List Item) (h : alike R = true) :
    ∀ p ∈ pairs3 R, ofCounts f R p = (B (mean p.1) (mean p.2) && f 1 1 1) := by
  intro p hp
  have := List.all_eq_true.mp h p hp
  unfold ofCounts
  cases hB : B (mean p.1) (mean p.2)
  · rfl
  · rw [hB] at this; simp only [Bool.not_true, Bool.false_or, Bool.and_eq_true, beq_iff_eq] at this
    rw [this.1.1, this.1.2, this.2]
/-- **4. So the law's whole choice here is one bit, f 1 1 1.** If it is false, nothing more is allowed, and the record holds [x, y] or
[y, x] as the first act was chosen. If it is true, all six ordered other pairs present are allowed. -/
theorem one_bit (f : Nat → Nat → Nat → Bool) (first : Act) (hf : first = (x, y) ∨ first = (y, x)) :
    ((pairs3 (things [x, y] [first])).filter (ofCounts f (things [x, y] [first]))).length = if f 1 1 1 then 6 else 0 := by
  have h : alike (things [x, y] [first]) = true := by
    rcases hf with h | h <;> subst h
    · exact all_alike.1
    · exact all_alike.2
  rw [List.filter_congr (reads_one_bit f _ h)]
  rcases hf with h | h <;> subst h <;> cases f 1 1 1 <;> decide
theorem start_allowed (f : Nat → Nat → Nat → Bool) (start : f 1 1 0 = true) :
    Allowed (ofCounts f) [x, y] [(x, y)] ∧ Allowed (ofCounts f) [x, y] [(y, x)] := by
  have a : ofCounts f [x, y] (x, y) = f 1 1 0 := rfl
  have b : ofCounts f [x, y] (y, x) = f 1 1 0 := rfl
  exact ⟨⟨by rw [a, start], trivial⟩, ⟨by rw [b, start], trivial⟩⟩
theorem two_firsts_differ : things [x, y] [(x, y)] ≠ things [x, y] [(y, x)] := by decide
end StopsForGood
#print axioms StopsForGood.order_decides
#print axioms StopsForGood.noCopy_two_records
#print axioms StopsForGood.noCopy_stops_for_good
#print axioms StopsForGood.all_alike
#print axioms StopsForGood.one_bit
#print axioms StopsForGood.start_allowed
