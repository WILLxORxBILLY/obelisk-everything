/-! # Without a view, looking is firing

Agent-written, Dec 26, 2026 (Maldacena session). Lean 4.15.0 core only.

Step 79 asks what fixes the firing law, and shows a law, `noCopy`, that singles nobody out and still refuses to
fire, because of what else is present. Here the law is given exactly what the bare register gives it: what has been
read so far. The only reading is a comparison (D1, F3). Before any comparison the record is empty.

`Read I` is what has been read among the items `I`: for each ordered pair, nothing yet, or the answer.
A law says, from what has been read, which pairs are compared next. -/
namespace LookIsFire
abbrev Read (I : Type) := I → I → Option Bool
def nothing (I : Type) : Read I := fun _ _ => none
abbrev Law := (I : Type) → Read I → I → I → Prop

/-- **The law reads its record and nothing else** (F15 for the law itself; D7: "a function of (record/trace,
interaction) with no unspecified choice"). If `r` carries one situation onto another and everything read agrees, the
law says the same. So no names are used, and items that have read the same count as the same (F1). -/
def ReadsItsRecord (L : Law) : Prop :=
  ∀ (I J : Type) (r : I → J), (∀ j, ∃ i, r i = j) → ∀ (s : Read I) (t : Read J),
    (∀ i i', s i i' = t (r i) (r i')) → ∀ u v, L I s u v ↔ L J t (r u) (r v)

/-- **1. With nothing read, the law says one thing about every pair in every world.** -/
theorem blind_start (L : Law) (h : ReadsItsRecord L) (I : Type) (u v : I) :
    L I (nothing I) u v ↔ L Unit (nothing Unit) () () :=
  h I Unit (fun _ => ()) (fun _ => ⟨u, rfl⟩) (nothing I) (nothing Unit) (fun _ _ => rfl) u v

/-- compare the pairs the law names, and keep what was read before -/
noncomputable def step (L : Law) {I : Type} (D : I → I → Bool) (s : Read I) : Read I := fun u v =>
  match s u v with
  | some b => some b
  | none => @ite _ (L I s u v) (Classical.propDecidable _) (some (D u v)) none
noncomputable def run (L : Law) {I : Type} (D : I → I → Bool) : Nat → Read I
  | 0 => nothing I
  | k + 1 => step L D (run L D k)

/-- what is read is true -/
theorem read_is_true (L : Law) {I : Type} (D : I → I → Bool) (u v : I) :
    ∀ k b, run L D k u v = some b → b = D u v := by
  intro k
  induction k with
  | zero => intro b hb; exact absurd hb (by simp [run, nothing])
  | succ k ih =>
    intro b hb
    simp only [run, step] at hb
    split at hb
    · next c hc => rw [← Option.some.inj hb]; exact ih c hc
    · split at hb
      · exact (Option.some.inj hb).symm
      · cases hb

/-- if the blind law says no, nothing is ever read -/
theorem no_means_never (L : Law) (h : ReadsItsRecord L) (no : ¬ L Unit (nothing Unit) () ())
    {I : Type} (D : I → I → Bool) : ∀ k, run L D k = nothing I := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    funext u v
    rw [show run L D (k + 1) = step L D (run L D k) from rfl, ih]
    show @ite _ (L I (nothing I) u v) (Classical.propDecidable _) (some (D u v)) none = none
    rw [if_neg (fun y => no ((blind_start L h I u v).1 y))]

/-- **2. If anything is ever compared, anywhere, then in every world every pair is compared at once.** -/
theorem once_then_all (L : Law) (h : ReadsItsRecord L)
    {W : Type} (E : W → W → Bool) (k : Nat) (a b : W) (happened : run L E k a b ≠ none)
    {I : Type} (D : I → I → Bool) (u v : I) : run L D 1 u v = some (D u v) := by
  have yes : L Unit (nothing Unit) () () := by
    apply Classical.byContradiction
    intro no
    exact happened (by rw [no_means_never L h no E k]; rfl)
  show @ite _ (L I (nothing I) u v) (Classical.propDecidable _) (some (D u v)) none = some (D u v)
  rw [if_pos ((blind_start L h I u v).2 yes)]

/-- **3. The firing rule.** One positive comparison performed in one world (decision 1) forces every positive
comparison to be performed in every world. No premise says that a law may not look at the company. -/
theorem every_positive_is_performed (L : Law) (h : ReadsItsRecord L)
    {W : Type} (E : W → W → Bool) (k : Nat) (a b : W) (happened : run L E k a b = some true)
    {I : Type} (D : I → I → Bool) (u v : I) (other : D u v = true) : run L D 1 u v = some true := by
  rw [once_then_all L h E k a b (by rw [happened]; simp) D u v, other]

/-! ## `noCopy` is allowed, and it does not help -/
/-- compare a pair, unless it has been read that the two are other and that a third item is other to both
(on one pair: that `u + v` is already present) -/
def noCopy : Law := fun _ s u v => ¬ ∃ w, s u v = some true ∧ s u w = some true ∧ s v w = some true
/-- it uses no name and reads only its record -/
theorem noCopy_reads_its_record : ReadsItsRecord noCopy := by
  intro I J r onto s t e u v
  constructor
  · rintro n ⟨w, h1, h2, h3⟩
    obtain ⟨i, rfl⟩ := onto w
    exact n ⟨i, by rw [e, h1], by rw [e, h2], by rw [e, h3]⟩
  · rintro n ⟨w, h1, h2, h3⟩
    exact n ⟨r w, by rw [← e, h1], by rw [← e, h2], by rw [← e, h3]⟩
/-- **4. To refuse a pair it must already have performed it.** -/
theorem refusing_comes_after (I : Type) (s : Read I) (u v : I) (refuses : ¬ noCopy I s u v) : s u v = some true := by
  have := Classical.byContradiction (p := ∃ w, s u v = some true ∧ s u w = some true ∧ s v w = some true) refuses
  obtain ⟨_, h, _⟩ := this
  exact h
/-- so it performs every positive comparison, like the plain law -/
theorem noCopy_performs_all {I : Type} (D : I → I → Bool) (u v : I) (other : D u v = true) :
    run noCopy D 1 u v = some true := by
  have yes : noCopy I (nothing I) u v := by rintro ⟨_, h, _⟩; cases h
  show @ite _ (noCopy I (nothing I) u v) (Classical.propDecidable _) (some (D u v)) none = some true
  rw [if_pos yes, other]

/-! ## Each premise is needed -/
/-- **With a name,** a law can compare one pair only, here `false` with `true`, and it is not a law of its record. -/
def named : Law := fun I _ u v => ∃ e : I = Bool, cast e u = false ∧ cast e v = true
theorem name_picks_one : named Bool (nothing Bool) false true ∧ ¬ named Bool (nothing Bool) true false ∧ ¬ ReadsItsRecord named := by
  have a : named Bool (nothing Bool) false true := ⟨rfl, rfl, rfl⟩
  have b : ¬ named Bool (nothing Bool) true false := by rintro ⟨e, h, _⟩; cases h
  exact ⟨a, b, fun h => b ((blind_start named h Bool true false).2 ((blind_start named h Bool false true).1 a))⟩
/-- **With a count of the items,** taken without comparing, a law can start and then stop. The count is a look. -/
def fewerThanFour : Law := fun I _ _ _ => ∀ f : Fin 4 → I, ∃ a b, a ≠ b ∧ f a = f b
theorem count_starts_and_stops :
    fewerThanFour (Fin 2) (nothing _) 0 1 ∧ ¬ fewerThanFour (Fin 4) (nothing _) 0 1 ∧ ¬ ReadsItsRecord fewerThanFour := by
  have a : fewerThanFour (Fin 2) (nothing _) 0 1 := by
    intro f
    by_cases h1 : f 0 = f 1
    · exact ⟨0, 1, by decide, h1⟩
    by_cases h2 : f 0 = f 2
    · exact ⟨0, 2, by decide, h2⟩
    exact ⟨1, 2, by decide, by omega⟩
  have b : ¬ fewerThanFour (Fin 4) (nothing _) 0 1 := fun h => by obtain ⟨x, y, n, e⟩ := h id; exact n e
  exact ⟨a, b, fun h => b ((blind_start _ h (Fin 4) 0 1).2 ((blind_start _ h (Fin 2) 0 1).1 a))⟩
/-- **With a record kept from before,** a law can stop: this one compares only while nothing has been read. -/
def onlyOnce : Law := fun _ s _ _ => ∀ a b, s a b = none
theorem memory_stops : ReadsItsRecord onlyOnce ∧ ∀ (I : Type) (s : Read I) (a b u v : I), s a b ≠ none → ¬ onlyOnce I s u v := by
  refine ⟨?_, fun I s a b u v h k => h (k a b)⟩
  intro I J r onto s t e u v
  constructor
  · intro h a b
    obtain ⟨i, rfl⟩ := onto a; obtain ⟨j, rfl⟩ := onto b
    rw [← e]; exact h i j
  · intro h a b; rw [e]; exact h _ _
/-- **With a view,** a look at the world that is not a comparison, a law can refuse unread. This is `LawFork.noCopy`. -/
abbrev LawWithView := (I : Type) → (I → I → Bool) → I → I → Prop
def noCopyView : LawWithView := fun _ D u v => D u v = true ∧ ¬ ∃ w, D u w = true ∧ D v w = true
theorem view_refuses_unread :
    noCopyView (Fin 2) (fun a b => a != b) 0 1 ∧ ¬ noCopyView (Fin 3) (fun a b => a != b) 0 1 := by
  refine ⟨⟨by decide, ?_⟩, ?_⟩
  · rintro ⟨w, h⟩; revert w; decide
  · rintro ⟨_, n⟩; exact n ⟨2, by decide, by decide⟩
end LookIsFire
#print axioms LookIsFire.blind_start
#print axioms LookIsFire.once_then_all
#print axioms LookIsFire.every_positive_is_performed
#print axioms LookIsFire.noCopy_reads_its_record
#print axioms LookIsFire.refusing_comes_after
#print axioms LookIsFire.noCopy_performs_all
#print axioms LookIsFire.view_refuses_unread
#print axioms LookIsFire.name_picks_one
#print axioms LookIsFire.count_starts_and_stops
#print axioms LookIsFire.memory_stops
