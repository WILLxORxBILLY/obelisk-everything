import Std

namespace Graph37
/- H and S are respectively positive availability and positive performance.
   Only their finitely many requested labels are quantified. -/
def Returns (p : Nat → Prop) := ∀ n, ∃ t, n ≤ t ∧ p t

def Demand {D : Type} (L : List D) (H S : D → Nat → Prop) :=
  ∀ i ∈ L, Returns (H i) → Returns (S i)

-- Dual form of a finite recurrence assumption for a silent tail.
theorem quiet {D : Type} {H S : D → Nat → Prop} (L : List D)
    (d : Demand L H S) (test : D → Prop)
    (q : ∀ i ∈ L, test i → ¬ Returns (S i)) :
    ∃ n, ∀ i ∈ L, test i → ∀ t, n ≤ t → ¬ H i t := by
  induction L with
  | nil => exact ⟨0, by simp⟩
  | cons x xs ih =>
    obtain ⟨n, hn⟩ := ih (fun i h => d i (List.mem_cons_of_mem _ h))
      (fun i h => q i (List.mem_cons_of_mem _ h))
    by_cases hx : test x
    · have h : ¬ Returns (H x) := fun r => q x (by simp) hx (d x (by simp) r)
      obtain ⟨m, hm⟩ := Classical.not_forall.mp h
      refine ⟨n+m, ?_⟩
      intro i hI hi t le
      rcases List.mem_cons.mp hI with rfl|hI
      · exact fun h' => hm ⟨t,by omega,h'⟩
      · exact hn i hI hi t (by omega)
    · refine ⟨n, ?_⟩
      intro i hI hi
      rcases List.mem_cons.mp hI with rfl|hI
      · exact (hx hi).elim
      · exact hn i hI hi

-- At home (none) every positive external write opens a demanded edge.
-- Away (some b) no other block can be touched during agreement.
theorem inevitable {I J B : Type} (inputs : List I) (cuts : List J) (block : I → B)
    (live : Nat → Option B) (H S : I → Nat → Prop) (K U : J → Nat → Prop)
    (external : Demand inputs H S) (bridges : Demand cuts K U)
    (silent : ∀ j ∈ cuts, ∀ t, ¬ U j t)
    (occupied : ∀ t, (∀ j ∈ cuts, ¬ K j t) →
      ∃ i ∈ inputs, H i t ∧ live t ≠ some (block i))
    (arrival : ∀ t, live t = none → live (t+1) ≠ none →
      ∃ j ∈ cuts, K j (t+1))
    (continuity : ∀ t b, live t = some b →
      live (t+1) = some b ∨ live (t+1) = none)
    (write : ∀ i ∈ inputs, ∀ t, S i t →
      live t = some (block i) ∨ (live t = none ∧ live (t+1) ≠ none)) : False := by
  obtain ⟨n, hn⟩ := quiet cuts bridges (fun _ => True)
    (fun j h _ r => by
      obtain ⟨t,_,ht⟩ := r 0
      exact silent j h t ht)
  have fixed : ∃ m, n ≤ m ∧ ∀ t, m ≤ t → live t = live m := by
    by_cases h : ∃ k, n ≤ k ∧ live k = none
    · obtain ⟨k, hk, a⟩ := h
      refine ⟨k,hk,?_⟩
      intro t hkt
      obtain ⟨d,rfl⟩ := Nat.le.dest hkt
      clear hkt
      induction d with
      | zero => rfl
      | succ d ih =>
        let t := k+d
        rw [a]
        apply Classical.byContradiction
        intro c
        obtain ⟨j,hj,b⟩ := arrival t (ih.trans a) c
        exact hn j hj trivial _ (by omega) b
    · refine ⟨n,Nat.le_refl n,?_⟩
      intro t ht
      obtain ⟨d,rfl⟩ := Nat.le.dest ht
      clear ht
      induction d with
      | zero => rfl
      | succ d ih =>
        let t := n+d
        have ht : n ≤ t := by omega
        obtain ⟨b,hb⟩ := Option.ne_none_iff_exists.mp (show live t ≠ none from
          fun a => h ⟨t,ht,a⟩)
        exact ((continuity t b hb.symm).resolve_right
          (fun a => h ⟨t+1,by omega,a⟩)).trans (hb.trans ih)
  obtain ⟨m,hm,const⟩ := fixed
  have noWrite : ∀ i ∈ inputs, live m ≠ some (block i) → ¬Returns (S i) := by
    intro i hi outside r
    obtain ⟨t,ht,w⟩ := r m
    rcases write i hi t w with hot|⟨home,leave⟩
    · exact outside ((const t ht).symm.trans hot)
    · exact leave ((const (t+1) (by omega)).trans ((const t ht).symm.trans home))
  obtain ⟨k,hk⟩ := quiet inputs external (fun i => live m ≠ some (block i)) noWrite
  obtain ⟨i,hi,hot,outside⟩ := occupied (m+k)
    (fun j hj => hn j hj trivial _ (by omega))
  exact hk i hi (fun e => outside ((const _ (by omega)).trans e)) _ (by omega) hot

#print axioms quiet
#print axioms inevitable
end Graph37
