
/-! ## 59. Types. A law on tuples of atoms that is unchanged by every swap of two atom names depends only on which
    entries are equal, and every law of that kind is unchanged by renaming. So "ports carry only equality"
    (DICTIONARY.md row 02) is the same condition as "no names are supplied". And the self-cancellation of `other`
    (row 09) makes every value its own inverse; on two values with a silent one it leaves only XOR. -/
namespace Types
def swapN (a b x : Nat) : Nat := if x = a then b else if x = b then a else x
theorem swapN_invol (a b x : Nat) : swapN a b (swapN a b x) = x := by
  unfold swapN
  by_cases h1 : x = a
  · subst h1; by_cases h2 : b = x
    · subst h2; simp
    · simp [h2]
  · by_cases h2 : x = b
    · subst h2; simp [h1]
    · simp [h1, h2]
theorem swapN_inj (a b x y : Nat) (h : swapN a b x = swapN a b y) : x = y := by
  rw [← swapN_invol a b x, h, swapN_invol]
def app : List (Nat × Nat) → Nat → Nat
  | [], x => x
  | (a, b) :: l, x => swapN a b (app l x)
theorem app_inj (l : List (Nat × Nat)) (x y : Nat) (h : app l x = app l y) : x = y := by
  induction l with
  | nil => exact h
  | cons ab l ih => obtain ⟨a, b⟩ := ab; exact ih (swapN_inj a b _ _ h)
/-- Name-free laws read only equality. -/
theorem rename_invariant_iff_pattern (k : Nat) (L : (Fin k → Nat) → Bool)
    (inv : ∀ a b t, L (fun i => swapN a b (t i)) = L t) (t t' : Fin k → Nat)
    (pat : ∀ i j, t i = t j ↔ t' i = t' j) : L t = L t' := by
  have invl : ∀ l (s : Fin k → Nat), L (fun i => app l (s i)) = L s := by
    intro l s
    induction l with
    | nil => rfl
    | cons ab l ih => obtain ⟨a, b⟩ := ab; exact (inv a b (fun i => app l (s i))).trans ih
  have build : ∀ m, m ≤ k → ∃ l, ∀ i : Fin k, i.val < m → app l (t i) = t' i := by
    intro m
    induction m with
    | zero => exact fun _ => ⟨[], fun i hi => absurd hi (Nat.not_lt_zero _)⟩
    | succ m ih =>
      intro hm
      obtain ⟨l, hl⟩ := ih (by omega)
      let i0 : Fin k := ⟨m, by omega⟩
      by_cases old : ∃ j : Fin k, j.val < m ∧ t j = t i0
      · obtain ⟨j, hj, e⟩ := old
        refine ⟨l, fun i hi => ?_⟩
        by_cases him : i.val < m
        · exact hl i him
        · have : i = i0 := Fin.ext (by show i.val = m; omega)
          rw [this, ← e, hl j hj]; exact (pat j i0).mp e
      · refine ⟨(app l (t i0), t' i0) :: l, fun i hi => ?_⟩
        show swapN (app l (t i0)) (t' i0) (app l (t i)) = t' i
        by_cases him : i.val < m
        · rw [hl i him]
          have n1 : t' i ≠ app l (t i0) := fun e => old ⟨i, him, app_inj l _ _ (by rw [hl i him]; exact e)⟩
          have n2 : t' i ≠ t' i0 := fun e => old ⟨i, him, (pat i i0).mpr e⟩
          unfold swapN; rw [if_neg n1, if_neg n2]
        · have : i = i0 := Fin.ext (by show i.val = m; omega)
          rw [this]; unfold swapN; rw [if_pos rfl]
  obtain ⟨l, hl⟩ := build k (Nat.le_refl k)
  rw [← invl l t]
  congr 1; funext i; exact hl i i.isLt
/-- And conversely: a law read through equality alone is unchanged by every swap. -/
theorem pattern_is_invariant (k : Nat) (G : (Fin k → Fin k → Bool) → Bool) (a b : Nat) (t : Fin k → Nat) :
    G (fun i j => decide (swapN a b (t i) = swapN a b (t j))) = G (fun i j => decide (t i = t j)) := by
  congr 1; funext i j
  exact decide_eq_decide.mpr ⟨swapN_inj a b _ _, fun e => by rw [e]⟩
/-- Row 09's self-cancellation with a silent value makes every value its own inverse. -/
theorem self_cancel_exponent_two {Q : Type} (op : Q → Q → Q) (zero : Q) (hz : ∀ x, op x zero = x)
    (hc : ∀ x y, op x (op x y) = y) (x : Q) : op x x = zero := by
  have := hc x zero; rwa [hz] at this
/-- On two values with a silent one, the only self-cancelling fusion is XOR. -/
theorem bit_fusion_is_xor (op : Bool → Bool → Bool) (hz : ∀ x, op x false = x) (hc : ∀ x y, op x (op x y) = y) :
    ∀ x y, op x y = xor x y := by
  have k : ∀ t0 t1 t2 t3 : Bool,
      let op := fun x y : Bool => if x then (if y then t3 else t2) else (if y then t1 else t0)
      (∀ x, op x false = x) → (∀ x y, op x (op x y) = y) → ∀ x y, op x y = xor x y := by decide
  have e : ∀ x y, op x y = (if x then (if y then op true true else op true false)
      else (if y then op false true else op false false)) := fun x y => by cases x <;> cases y <;> rfl
  have k' := k (op false false) (op false true) (op true false) (op true true)
  simp only [← e] at k'
  exact k' hz hc
end Types
