import Mathlib
/-! # Step 81: in the bare frame, a firing law that singles out nothing reads exactly four counts

Agent-written, Dec 26, 2026 (framework session). Lean 4.15.0, Mathlib v4.15.0.

One pair (step 60): meanings 0, x = 1, y = 2, x + y = 3 (XOR). A record is a list of items; an item is its meaning.
A law gets the record and an ordered pair of meanings (u, v), and says whether that pair fires.
* *Choice-free*: a shared turn of the record and of the pair gives the same answer (no names for meanings).
* *Unnamed*: reordering the record gives the same answer (no names for items, D3).
Result: such a law, on an other pair (u, v), is a function of the four counts (items meaning 0, u, v, u + v), and every
function of those four counts is such a law. P2 ("no anchor beyond the pair") is the case that reads none of them.
A premise that closes the fork on other pairs: adding an item never changes whether a pair fires (a weaker one is in Break81.lean). -/
namespace LawCounts

def B (x y : Fin 4) : Bool := x != 0 && y != 0 && x != y
def add (x y : Fin 4) : Fin 4 := ⟨(x.val ^^^ y.val) % 4, Nat.mod_lt _ (by decide)⟩
def T (a x : Fin 4) : Fin 4 := if B x a then add x a else x
/-- a word of turns, last letter acting last -/
def word : List (Fin 4) → Fin 4 → Fin 4
  | [], x => x
  | a :: w, x => T a (word w x)

abbrev Law := List (Fin 4) → Fin 4 → Fin 4 → Bool
def ChoiceFree (L : Law) : Prop := ∀ a R u v, L (R.map (T a)) (T a u) (T a v) = L R u v
def Unnamed (L : Law) : Prop := ∀ R R' u v, R.Perm R' → L R u v = L R' u v

theorem T_inj (a : Fin 4) : Function.Injective (T a) := by
  intro x y h; revert h; revert a x y; decide
theorem word_inj : ∀ w : List (Fin 4), Function.Injective (word w)
  | [] => fun _ _ h => h
  | a :: w => fun x y h => word_inj w (T_inj a h)

theorem word_map (L : Law) (hL : ChoiceFree L) : ∀ (w : List (Fin 4)) (R : List (Fin 4)) (u v : Fin 4),
    L (R.map (word w)) (word w u) (word w v) = L R u v
  | [], R, u, v => by simp [word]
  | a :: w, R, u, v => by
      have e : R.map (word (a :: w)) = (R.map (word w)).map (T a) := by simp [word, Function.comp_def]
      rw [e]; show L _ (T a (word w u)) (T a (word w v)) = _
      rw [hL, word_map L hL w]

/-- the words of length at most two; one of them carries any other pair to (x, y) -/
def cands : List (List (Fin 4)) :=
  [[]] ++ (List.finRange 4).map (fun a => [a]) ++ (List.finRange 4).flatMap (fun a => (List.finRange 4).map (fun b => [a, b]))
def norm (u v : Fin 4) : List (Fin 4) := (cands.find? (fun w => word w u == 1 && word w v == 2)).getD []
theorem norm_spec : ∀ u v : Fin 4, B u v = true →
    word (norm u v) u = 1 ∧ word (norm u v) v = 2 ∧ word (norm u v) (add u v) = 3 ∧ word (norm u v) 0 = 0 := by decide

/-- the canonical record with the given counts of 0, x, y, x + y -/
def canon (n0 n1 n2 n3 : Nat) : List (Fin 4) :=
  List.replicate n0 0 ++ List.replicate n1 1 ++ List.replicate n2 2 ++ List.replicate n3 3

theorem count_canon (n0 n1 n2 n3 : Nat) (a : Fin 4) :
    (canon n0 n1 n2 n3).count a = if a = 0 then n0 else if a = 1 then n1 else if a = 2 then n2 else n3 := by
  fin_cases a <;> simp [canon, List.count_replicate]

/-- **1. Only four counts are read.** -/
theorem reads_four_counts (L : Law) (hc : ChoiceFree L) (hu : Unnamed L) (R : List (Fin 4)) (u v : Fin 4) (h : B u v = true) :
    L R u v = L (canon (R.count 0) (R.count u) (R.count v) (R.count (add u v))) 1 2 := by
  obtain ⟨e1, e2, e3, e0⟩ := norm_spec u v h
  have w := word_map L hc (norm u v) R u v
  rw [e1, e2] at w
  rw [← w]
  apply hu
  rw [List.perm_iff_count]
  intro a
  have inj := word_inj (norm u v)
  rw [count_canon]
  have k : ∀ x, (R.map (word (norm u v))).count (word (norm u v) x) = R.count x :=
    fun x => List.count_map_of_injective R _ inj x
  fin_cases a
  · simpa [e0] using k 0
  · simpa [e1] using k u
  · simpa [e2] using k v
  · simpa [e3] using k (add u v)

/-- the counts read on a pair are kept by a shared turn -/
theorem counts_kept (a : Fin 4) (R : List (Fin 4)) (x : Fin 4) : (R.map (T a)).count (T a x) = R.count x :=
  List.count_map_of_injective R _ (T_inj a) x

/-- **2. Every function of the four counts is such a law** (it fires only on other pairs). -/
def ofCounts (F : Nat → Nat → Nat → Nat → Bool) : Law :=
  fun R u v => B u v && F (R.count 0) (R.count u) (R.count v) (R.count (add u v))
theorem ofCounts_ok (F : Nat → Nat → Nat → Nat → Bool) : ChoiceFree (ofCounts F) ∧ Unnamed (ofCounts F) := by
  constructor
  · intro a R u v
    have h0 : T a 0 = 0 := by revert a; decide
    have hB : B (T a u) (T a v) = B u v := by revert a u v; decide
    have hs : add (T a u) (T a v) = T a (add u v) := by revert a u v; decide
    have k0 : (R.map (T a)).count 0 = R.count 0 := by have := counts_kept a R 0; rwa [h0] at this
    simp only [ofCounts, hB, hs, k0, counts_kept]
  · intro R R' u v p
    simp only [ofCounts, p.count_eq]

/-- **3. The chain's law and `noCopy` are both of this kind.** -/
theorem every_is_constant : ∀ R u v, ofCounts (fun _ _ _ _ => true) R u v = B u v := by intro R u v; simp [ofCounts]
theorem noCopy_is_counts : ∀ R u v, ofCounts (fun _ _ _ c => c == 0) R u v = (B u v && !(R.contains (add u v))) := by
  intro R u v
  by_cases hm : add u v ∈ R
  · have : R.count (add u v) ≠ 0 := by rw [Ne, List.count_eq_zero]; exact not_not.mpr hm
    simp [ofCounts, hm, this]
  · have : R.count (add u v) = 0 := List.count_eq_zero.mpr hm
    simp [ofCounts, hm, this]

/-- **4. The least premise that closes the fork.** If adding an item never changes whether a pair fires, a choice-free
unnamed law that fires at F2's start (decision 1) fires every other pair in every record. (It says nothing about silent pairs;
see `Break81.lean` for the weaker premise and for why this restates the fork rather than closing it.) -/
theorem blind_is_every (L : Law) (hc : ChoiceFree L) (hu : Unnamed L) (start : L [1, 2] 1 2 = true)
    (blind : ∀ z R u v, L (z :: R) u v = L R u v) : ∀ R u v, B u v = true → L R u v = true := by
  have base : ∀ R, L R 1 2 = L [] 1 2 := by
    intro R; induction R with
    | nil => rfl
    | cons z R ih => rw [blind, ih]
  have s : L [] 1 2 = true := by rw [← base [1, 2]]; exact start
  intro R u v h
  rw [reads_four_counts L hc hu R u v h, base, s]
end LawCounts
#print axioms LawCounts.reads_four_counts
#print axioms LawCounts.ofCounts_ok
#print axioms LawCounts.noCopy_is_counts
#print axioms LawCounts.blind_is_every
