s{(section axes\n)}{/-- **9b. Links of light.** If each link to the sure corner has the number 0, as a ray of light has, and p lies between 0 and 2 s, the marked way stands against the three others by itself. (From the Finster session: if each way is light-like, time is all of them together.) -/
theorem light_ways (p s : ℝ) (hp : 0 < p) (h : p < 2 * s) : (0 - s / 4 - p / 8) * (s / 4 - p / 8) < 0 ∧ (0 - s / 4 - p / 8) * (p / 8) < 0 :=
  ⟨mul_neg_of_neg_of_pos (by linarith) (by linarith), mul_neg_of_neg_of_pos (by linarith) (by linarith)⟩
$1} or die 1;
s/(#print axioms Corner\.marked_is_time\n)/$1#print axioms Corner.light_ways\n/ or die 2;
