# Turns Edge.lean (3c827416) into the next one: perl -0pi fix_edge_lean_2.pl Edge.lean
# `ends` asked its premises of endlessly many blocks. A net with a last shell has only n + 1. Now n + 1 blocks and the n shells between them are enough.
my $new = <<'LEAN';
/-- **10. A net of any steps has an end.** Take blocks 0 to n, and the n shells between them. At each shell i the demand for a is: half of (ticks × gap) before and after = v × l × (how much more the walls lean after). While the lines of the places are ticks, the lean g stays below F. So the ticks of all blocks together stay below v L F / (least gap), and that bound does not know n. No step needs to be small. -/
theorem ends (v L F m : ℝ) (hv : 0 < v) (hm : 0 < m) (LL : 0 < L) (d G g l : ℕ → ℝ) (n : ℕ) (hd : ∀ i ≤ n, 0 < d i) (hG : ∀ i ≤ n, m ≤ G i) (l0 : ∀ i < n, 0 < l i) (hL : ∀ i < n, l i ≤ L) (g0 : 0 ≤ g 0) (hF : g n ≤ F)
    (demand : ∀ i < n, (d i * G i + d (i + 1) * G (i + 1)) / 2 = v * l i * (g (i + 1) - g i)) : ∑ i ∈ Finset.range n, (d i + d (i + 1)) / 2 ≤ v * L * F / m := by
  have one : ∀ i < n, m * ((d i + d (i + 1)) / 2) ≤ v * L * (g (i + 1) - g i) := by
    intro i hi
    have d0 := hd i hi.le; have d1 := hd (i + 1) hi
    have a := mul_le_mul_of_nonneg_left (hG i hi.le) d0.le
    have b := mul_le_mul_of_nonneg_left (hG (i + 1) hi) d1.le
    have p : 0 < v * l i * (g (i + 1) - g i) := by rw [← demand i hi]; nlinarith [mul_pos d0 hm, mul_pos d1 hm]
    have q : 0 < g (i + 1) - g i := (pos_iff_pos_of_mul_pos p).1 (mul_pos hv (l0 i hi))
    have r : v * l i * (g (i + 1) - g i) ≤ v * L * (g (i + 1) - g i) := by have := hL i hi; gcongr
    linarith [demand i hi]
  have all : m * ∑ i ∈ Finset.range n, (d i + d (i + 1)) / 2 ≤ v * L * (g n - g 0) := by
    rw [Finset.mul_sum, ← Finset.sum_range_sub, Finset.mul_sum]; exact Finset.sum_le_sum fun i hi => one i (Finset.mem_range.1 hi)
  rw [le_div_iff₀ hm]; have : v * L * (g n - g 0) ≤ v * L * F := by gcongr; linarith
  linarith
LEAN
s{/-- \*\*10\. A net of any steps has an end\.\*\*.*?(?=/-- \*\*11\. )}{$new}s;
