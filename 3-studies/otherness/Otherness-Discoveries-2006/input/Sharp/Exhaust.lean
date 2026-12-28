import Lines
/-! Necessity for arbitrary normalized label tables. The row and column
hypotheses assert just the cancellation tests on two letters. -/
namespace Otherness.Sharp
set_option maxHeartbeats 0
set_option maxRecDepth 20000

abbrev Table := Letter → Letter → Int
abbrev model := entry target

structure Normal (f : Table) : Prop where
  range : ∀ i j, f i j = 0 ∨ f i j = 1 ∨ f i j = -1 ∨ f i j = 5 ∨ f i j = -5
  first : ∀ j, f 0 j = model 0 j
  row : ∀ i j k, f i j = -f i k ↔ model i j = -model i k
  col : ∀ j i k, f i j = -f k j ↔ model i j = -model k j

def neg (i : Letter) : Letter := ⟨(i.val+4)%8, by omega⟩
theorem flip : ∀ (c : Choice) (i j : Letter),
    entry c (neg i) j = -entry c i j ∧ entry c i (neg j) = -entry c i j := by decide +kernel

private theorem eight (P : Letter → Prop)
    (p0 : P 0) (p1 : P 1) (p2 : P 2) (p3 : P 3)
    (dup : ∀ i, P i → P (neg i)) (i : Letter) : P i := by
  have hh : ∀ i : Letter, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 := by decide +kernel
  have h := hh i
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact p0
  · exact p1
  · exact p2
  · exact p3
  · exact dup 0 p0
  · exact dup 1 p1
  · exact dup 2 p2
  · exact dup 3 p3

private theorem pick (y q z w : Int) (hy : y = 1 ∨ y = -1) (hq : q = 5 ∨ q = -5)
    (hz : z = 1 ∨ z = -1) (hw : w = 1 ∨ w = -1) :
    ∃ c : Choice, entry c 1 0 = y ∧ entry c 2 1 = q ∧ entry c 2 3 = z ∧ entry c 3 2 = w := by
  rcases hy with rfl|rfl <;> rcases hq with rfl|rfl <;> rcases hz with rfl|rfl <;>
    rcases hw with rfl|rfl <;> decide +kernel

theorem exhaust {f : Table} (h : Normal f) : ∃ c : Choice, f = entry c := by
  have L (i j) : f (neg i) j = -f i j := (h.col j (neg i) i).mpr (flip target i j).1
  have R (i j) : f i (neg j) = -f i j := (h.row i (neg j) j).mpr (flip target i j).2
  have x00 : f 0 0 = 0 := (h.first 0).trans (by decide +kernel)
  have x01 : f 0 1 = 1 := (h.first 1).trans (by decide +kernel)
  have x02 : f 0 2 = 5 := (h.first 2).trans (by decide +kernel)
  have x03 : f 0 3 = -5 := (h.first 3).trans (by decide +kernel)
  have x11 : f 1 1 = 0 := by
    have eq := (h.row 1 1 1).mpr (by decide +kernel)
    omega
  have x22 : f 2 2 = 0 := by
    have eq := (h.row 2 2 2).mpr (by decide +kernel)
    omega
  have x33 : f 3 3 = 0 := by
    have eq := (h.row 3 3 3).mpr (by decide +kernel)
    omega
  have x12 : f 1 2 = -5 := by
    rw [(h.col 2 1 0).mpr (by decide +kernel),x02]
  have x13 : f 1 3 = -5 := by
    rw [(h.col 3 1 (neg 0)).mpr (by decide +kernel), L,x03]
    decide +kernel
  have x20 : f 2 0 = -f 2 1 := (h.row 2 0 1).mpr (by decide +kernel)
  have x30 : f 3 0 = f 2 1 := by
    rw [(h.col 0 3 2).mpr (by decide +kernel),x20]
    omega
  have x31 : f 3 1 = f 2 1 := by
    rw [(h.col 1 3 (neg 2)).mpr (by decide +kernel),L]
    omega
  have r10 : f 1 0 = 1 ∨ f 1 0 = -1 := by
    have e₁ := mt (h.row 1 0 2).mp (by decide +kernel)
    have e₂ := mt (h.row 1 0 (neg 2)).mp (by decide +kernel)
    rw [R,x12] at e₂
    rw [x12] at e₁
    have e₀ := mt (h.row 1 0 0).mp (by decide +kernel)
    have := h.range 1 0
    omega
  have r21 : f 2 1 = 5 ∨ f 2 1 = -5 := by
    have e₁ := mt (h.col 1 2 0).mp (by decide +kernel)
    have e₂ := mt (h.col 1 2 (neg 0)).mp (by decide +kernel)
    rw [L,x01] at e₂
    rw [x01] at e₁
    have e₀ := mt (h.row 2 1 1).mp (by decide +kernel)
    have := h.range 2 1
    omega
  have r23 : f 2 3 = 1 ∨ f 2 3 = -1 := by
    have e₁ := mt (h.col 3 2 0).mp (by decide +kernel)
    have e₂ := mt (h.col 3 2 (neg 0)).mp (by decide +kernel)
    rw [L,x03] at e₂
    rw [x03] at e₁
    have e₀ := mt (h.row 2 3 3).mp (by decide +kernel)
    have := h.range 2 3
    omega
  have r32 : f 3 2 = 1 ∨ f 3 2 = -1 := by
    have e₁ := mt (h.col 2 3 0).mp (by decide +kernel)
    have e₂ := mt (h.col 2 3 (neg 0)).mp (by decide +kernel)
    rw [L,x02] at e₂
    rw [x02] at e₁
    have e₀ := mt (h.row 3 2 2).mp (by decide +kernel)
    have := h.range 3 2
    omega
  obtain ⟨c,fy,fq,fz,fw⟩ := pick _ _ _ _ r10 r21 r23 r32
  have axis20 : ∀ c : Choice, -entry c 2 1 = entry c 2 0 := by decide +kernel
  have d (i) (h0 : f i 0 = entry c i 0) (h1 : f i 1 = entry c i 1)
      (h2 : f i 2 = entry c i 2) (h3 : f i 3 = entry c i 3) : ∀ j, f i j = entry c i j := by
    refine eight (fun j => f i j = entry c i j) h0 h1 h2 h3 ?_
    intro j eq
    rw [R,eq,(flip c i j).2]
  refine ⟨c, ?_⟩
  funext i j
  have e : ∀ i : Letter, f i j = entry c i j := by
    refine eight (fun u => f u j = entry c u j) ?_ ?_ ?_ ?_ ?_
    · exact (h.first j).trans (anchored c j).symm
    · exact d 1 fy.symm (by rw [x11]; rfl) (by rw [x12]; rfl) (by rw [x13]; rfl) j
    · exact d 2 (by rw [x20,← fq]; exact axis20 c) fq.symm (by rw [x22]; rfl) fz.symm j
    · exact d 3 (by rw [x30,← fq]; rfl) (by rw [x31,← fq]; rfl) fw.symm (by rw [x33]; rfl) j
    · intro u eq
      rw [L,eq,(flip c u j).1]
  exact e i

end Otherness.Sharp
#print axioms Otherness.Sharp.exhaust
