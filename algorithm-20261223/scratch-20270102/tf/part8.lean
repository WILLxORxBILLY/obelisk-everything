
/-! ## 51. The converse of row 27: a probe list S covers the commutation target B(w, ·) only if w is in
    span(S) + rad(B). With row 27 this is S^⊥⊥ = span(S) + rad(B) for every comparison space and every finite S,
    with no dimension count. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
theorem perp_perp_span (l : List V) : ∀ w, (∀ z, (∀ s ∈ l, C.B s z = false) → C.B w z = false) →
    ∃ l', (∀ s ∈ l', s ∈ l) ∧ ∀ x, C.B (C.add (C.sumList l') w) x = false := by
  induction l with
  | nil =>
    intro w hw
    refine ⟨[], fun _ h => (by cases h), fun x => ?_⟩
    show C.B (C.add C.zero w) x = false; rw [C.zero_add']; exact hw x (fun _ h => (by cases h))
  | cons s l ih =>
    intro w hw
    by_cases hs : ∀ z, (∀ s' ∈ l, C.B s' z = false) → C.B s z = false
    · have hw' : ∀ z, (∀ s' ∈ l, C.B s' z = false) → C.B w z = false := fun z hz => hw z fun t ht => by
        rcases List.mem_cons.mp ht with e | h'
        · rw [e]; exact hs z hz
        · exact hz t h'
      obtain ⟨l', h1, h2⟩ := ih w hw'
      exact ⟨l', fun t ht => List.mem_cons_of_mem s (h1 t ht), h2⟩
    · obtain ⟨z0, hz0, hsz0⟩ : ∃ z0, (∀ s' ∈ l, C.B s' z0 = false) ∧ C.B s z0 = true :=
        Classical.byContradiction fun hn => hs fun z hz => by
          cases e : C.B s z
          · rfl
          · exact absurd ⟨z, hz, e⟩ hn
      have hw' : ∀ z, (∀ s' ∈ l, C.B s' z = false) → C.B (C.add w (C.sm (C.B w z0) s)) z = false := by
        intro z hz
        have k := hw (C.add z (C.sm (C.B s z) z0)) fun t ht => by
          rcases List.mem_cons.mp ht with e | h'
          · rw [e, C.B_add_right, C.B_sm_right, hsz0]; cases C.B s z <;> rfl
          · rw [C.B_add_right, C.B_sm_right, hz t h', hz0 t h']; cases C.B s z <;> rfl
        rw [C.B_add_right, C.B_sm_right] at k
        rw [C.B_add_left, C.B_sm_left]
        revert k; cases C.B w z <;> cases C.B s z <;> cases C.B w z0 <;> simp
      obtain ⟨l', h1, h2⟩ := ih _ hw'
      have : Std.Associative C.add := ⟨C.add_assoc⟩
      have : Std.Commutative C.add := ⟨C.add_comm⟩
      cases hb : C.B w z0
      · refine ⟨l', fun t ht => List.mem_cons_of_mem s (h1 t ht), fun x => ?_⟩
        have := h2 x; rw [hb] at this
        rwa [show C.sm false s = C.zero from rfl, C.add_zero] at this
      · refine ⟨s :: l', fun t ht => ?_, fun x => ?_⟩
        · rcases List.mem_cons.mp ht with e | h'
          · rw [e]; exact List.mem_cons_self s l
          · exact List.mem_cons_of_mem s (h1 t h')
        · have := h2 x; rw [hb] at this
          rw [show C.sm true s = s from rfl] at this
          rw [show C.add (C.sumList (s :: l')) w = C.add (C.sumList l') (C.add w s) by
            show C.add (C.add s (C.sumList l')) w = _; ac_rfl]
          exact this
/-- The Double-Perp Theorem for commutation records: for every comparison space and every finite probe list l,
    l recovers the target B(w, ·) exactly when w = (a sum of probes) + (a radical element). -/
theorem commutation_covers_iff (l : List V) (w : V) :
    (∀ v v', (∀ s ∈ l, C.B s v = C.B s v') → C.B w v = C.B w v') ↔
    ∃ l', (∀ s ∈ l', s ∈ l) ∧ ∃ r, (∀ x, C.B r x = false) ∧ w = C.add (C.sumList l') r := by
  constructor
  · intro h
    obtain ⟨l', h1, h2⟩ := C.perp_perp_span l w fun z hz => by
      have := h z C.zero fun s hs => by rw [hz s hs, C.B_zero_right]
      rw [C.B_zero_right] at this; exact this
    refine ⟨l', h1, C.add (C.sumList l') w, h2, ?_⟩
    rw [← C.add_assoc, C.add_self, C.zero_add']
  · intro ⟨l', h1, r, hr, e⟩ v v' hv
    rw [e]
    exact C.span_plus_radical_recovers (fun s => s ∈ l) l' h1 r hr v v' hv
end Comparison
