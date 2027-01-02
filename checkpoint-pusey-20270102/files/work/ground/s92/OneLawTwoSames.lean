/-! # One law, two ways to say "already there". Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
Step 79's fork: the chain's law fires every other pair; `noCopy` fires an other pair only when nothing there means u + v. Both are this one law:
**make what an other pair makes, unless it is already there.** They differ in what "the same" means: made the same way (reading I, decision 2), or
meaning the same (reading E). `same` below is any such sameness that making and comparing respect. A run may go on for ever. -/
namespace OneLawTwoSames
variable {I : Type}
/-- a run of the law: at each moment nothing happens, or an other pair of what is there makes an item that is not there yet, up to `same` -/
structure Run (mk : I → I → I) (ok : I → I → Prop) (same : I → I → Prop) (S : List I) where
  recs : Nat → List I
  begin : recs 0 = S
  next : ∀ n, recs (n + 1) = recs n ∨ ∃ u v, u ∈ recs n ∧ v ∈ recs n ∧ ok u v ∧ (∀ w, w ∈ recs n → ¬ same w (mk u v)) ∧ recs (n + 1) = recs n ++ [mk u v]
/-- ever present in the run -/
def Run.has {mk : I → I → I} {ok same : I → I → Prop} {S : List I} (R : Run mk ok same S) (w : I) : Prop := ∃ n, w ∈ R.recs n
/-- nothing waits for ever: what an other pair makes is there at some moment, up to `same` -/
def Run.Complete {mk : I → I → I} {ok same : I → I → Prop} {S : List I} (R : Run mk ok same S) : Prop :=
  ∀ u v, R.has u → R.has v → ok u v → ∃ w, R.has w ∧ same w (mk u v)
/-- what can be made from the start at all -/
inductive Can (mk : I → I → I) (ok : I → I → Prop) (S : List I) : I → Prop
  | start (s : I) : s ∈ S → Can mk ok S s
  | make (u v : I) : Can mk ok S u → Can mk ok S v → ok u v → Can mk ok S (mk u v)
variable {mk : I → I → I} {ok same : I → I → Prop} {S : List I}
theorem has_can (R : Run mk ok same S) (w : I) (h : R.has w) : Can mk ok S w := by
  obtain ⟨n, m⟩ := h
  induction n generalizing w with
  | zero => rw [R.begin] at m; exact Can.start w m
  | succ n ih =>
    rcases R.next n with e | ⟨u, v, hu, hv, o, _, e⟩
    · rw [e] at m; exact ih w m
    · rw [e] at m
      rcases List.mem_append.mp m with m | m
      · exact ih w m
      · rw [List.mem_singleton.mp m]; exact Can.make u v (ih u hu) (ih v hv) o
/-- **1. In a complete run, everything that can be made is there, up to `same`.** -/
theorem can_has (refl : ∀ a, same a a) (trans : ∀ a b c, same a b → same b c → same a c)
    (mkr : ∀ a a' b b', same a a' → same b b' → same (mk a b) (mk a' b')) (okr : ∀ a a' b b', same a a' → same b b' → ok a' b' → ok a b)
    (R : Run mk ok same S) (c : R.Complete) (w : I) (h : Can mk ok S w) : ∃ w', R.has w' ∧ same w' w := by
  induction h with
  | start s m => exact ⟨s, ⟨0, by rw [R.begin]; exact m⟩, refl s⟩
  | make u v _ _ o iu iv =>
    obtain ⟨u', hu, su⟩ := iu; obtain ⟨v', hv, sv⟩ := iv
    obtain ⟨w', hw, sw⟩ := c u' v' hu hv (okr _ _ _ _ su sv o)
    exact ⟨w', hw, trans _ _ _ sw (mkr _ _ _ _ su sv)⟩
/-- **2. So the start fixes what is made, up to `same`, whatever the order:** two complete runs hold the same things up to `same`. -/
theorem fixed_up_to_same (refl : ∀ a, same a a) (trans : ∀ a b c, same a b → same b c → same a c)
    (mkr : ∀ a a' b b', same a a' → same b b' → same (mk a b) (mk a' b')) (okr : ∀ a a' b b', same a a' → same b b' → ok a' b' → ok a b)
    (R R' : Run mk ok same S) (c' : R'.Complete) (w : I) (h : R.has w) : ∃ w', R'.has w' ∧ same w' w :=
  can_has refl trans mkr okr R' c' w (has_can R w h)
/-- **3. Never two that are the same,** if the start has none -/
theorem never_two_same (R : Run mk ok same S) (s : S.Pairwise fun a b => ¬ same a b) (n : Nat) :
    (R.recs n).Pairwise fun a b => ¬ same a b := by
  induction n with
  | zero => rw [R.begin]; exact s
  | succ n ih =>
    rcases R.next n with e | ⟨u, v, _, _, _, new, e⟩
    · rw [e]; exact ih
    · rw [e]; refine List.pairwise_append.mpr ⟨ih, List.pairwise_singleton _ _, fun a ha b hb => ?_⟩
      rw [List.mem_singleton.mp hb]; exact new a ha

/-! ## The two readings -/
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
section
variable {V : Type} (add : V → V → V) (B : V → V → Bool) (m : Nat → V) {T : List Item}
/-- the meaning of an item -/
def mean : Item → V
  | .start i => m i
  | .made u v => add (mean u) (mean v)
def other (u v : Item) : Prop := B (mean add m u) (mean add m v) = true
/-- **4. Reading I: same means made the same way.** Then every ordered other pair makes its item, once (step 90), and the start fixes the things. -/
theorem reading_I (R R' : Run Item.made (other add B m) (fun a b => a = b) T) (c' : R'.Complete) (w : Item) (h : R.has w) : R'.has w := by
  obtain ⟨w', hw, e⟩ := fixed_up_to_same (fun _ => rfl) (fun _ _ _ => Eq.trans) (fun _ _ _ _ a b => by rw [a, b])
    (fun _ _ _ _ a b o => by rw [a, b]; exact o) R R' c' w h
  exact e ▸ hw
/-- **5. Reading E: same means meaning the same. This law is `noCopy`.** The start fixes the meanings, and there is one item for each. -/
theorem reading_E (R R' : Run Item.made (other add B m) (fun a b => mean add m a = mean add m b) T) (c' : R'.Complete) (w : Item) (h : R.has w) :
    ∃ w', R'.has w' ∧ mean add m w' = mean add m w :=
  fixed_up_to_same (same := fun a b => mean add m a = mean add m b) (fun _ => rfl) (fun _ _ _ => Eq.trans)
    (fun _ _ _ _ a b => by simp only [mean]; rw [a, b]) (fun _ _ _ _ a b o => by unfold other at *; rw [a, b]; exact o) R R' c' w h
/-- **6. The two make the same meanings.** So no judgment of meanings tells them apart (step 81). -/
theorem same_meanings (R : Run Item.made (other add B m) (fun a b => a = b) T) (R' : Run Item.made (other add B m) (fun a b => mean add m a = mean add m b) T)
    (c : R.Complete) (c' : R'.Complete) (x : V) : (∃ w, R.has w ∧ mean add m w = x) ↔ ∃ w, R'.has w ∧ mean add m w = x := by
  constructor
  · rintro ⟨w, h, e⟩
    obtain ⟨w', h', e'⟩ := can_has (same := fun a b => mean add m a = mean add m b) (fun _ => rfl) (fun _ _ _ => Eq.trans)
      (fun _ _ _ _ a b => by simp only [mean]; rw [a, b]) (fun _ _ _ _ a b o => by unfold other at *; rw [a, b]; exact o) R' c' w (has_can R w h)
    exact ⟨w', h', e'.trans e⟩
  · rintro ⟨w, h, e⟩
    obtain ⟨w', h', e'⟩ := can_has (same := fun a b => a = b) (fun _ => rfl) (fun _ _ _ => Eq.trans) (fun _ _ _ _ a b => by rw [a, b])
      (fun _ _ _ _ a b o => by rw [a, b]; exact o) R c w (has_can R' w h)
    exact ⟨w', h', by rw [e']; exact e⟩
end
/-- complete runs exist: on one pair (x = 1, y = 2, x + y = 3) with reading E, one act and then nothing more -/
example : ∃ R : Run Item.made (other Nat.xor (fun a b => a != b && a != 0 && b != 0) (· + 1))
    (fun a b => mean Nat.xor (· + 1) a = mean Nat.xor (· + 1) b) [.start 0, .start 1], R.Complete := by
  refine ⟨⟨fun n => if n = 0 then [.start 0, .start 1] else [.start 0, .start 1, .made (.start 0) (.start 1)], rfl, fun n => ?_⟩, ?_⟩
  · by_cases h : n = 0
    · subst h; exact Or.inr ⟨.start 0, .start 1, by simp, by simp, by unfold other; decide, by simp; decide, by simp⟩
    · exact Or.inl (by simp [h])
  · intro u v hu hv o
    have g : ∀ w, (∃ n : Nat, w ∈ (if n = 0 then [Item.start 0, .start 1] else [.start 0, .start 1, .made (.start 0) (.start 1)])) →
        w = .start 0 ∨ w = .start 1 ∨ w = .made (.start 0) (.start 1) := by
      rintro w ⟨n, m⟩; by_cases h : n = 0 <;> simp [h] at m
      · rcases m with m | m <;> simp [m]
      · exact m
    have a : ∀ w, w = Item.start 0 ∨ w = .start 1 ∨ w = .made (.start 0) (.start 1) →
        ∃ n : Nat, w ∈ (if n = 0 then [Item.start 0, .start 1] else [.start 0, .start 1, .made (.start 0) (.start 1)]) :=
      fun w h => ⟨1, by simpa using h⟩
    rcases g u hu with rfl | rfl | rfl <;> rcases g v hv with rfl | rfl | rfl <;> first
      | exact absurd o (by unfold other; decide)
      | exact ⟨.start 0, a _ (Or.inl rfl), by decide⟩
      | exact ⟨.start 1, a _ (Or.inr (Or.inl rfl)), by decide⟩
      | exact ⟨.made (.start 0) (.start 1), a _ (Or.inr (Or.inr rfl)), by decide⟩
end OneLawTwoSames
#print axioms OneLawTwoSames.can_has
#print axioms OneLawTwoSames.fixed_up_to_same
#print axioms OneLawTwoSames.never_two_same
#print axioms OneLawTwoSames.reading_I
#print axioms OneLawTwoSames.reading_E
#print axioms OneLawTwoSames.same_meanings
