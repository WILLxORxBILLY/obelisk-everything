s/theorem twins_and_a_reader_are_a_cell \(sym : ∀ u v, B u v = B v u\) /theorem twins_and_a_reader_are_a_cell / or die 1;
s{end count\n}{/-- **8. Nobody catches up.** A fact leaves at the top speed s at time 0. Whoever starts after it from the same place, at a time t₀ > 0, and goes no faster, is always behind it. So what leaves at top speed can not be overwritten from where it came. It is left alone, if nobody is ahead of it. -/
theorem nobody_catches_up (s t₀ t v : ℝ) (hs : 0 < s) (h0 : 0 < t₀) (ht : t₀ ≤ t) (hv : v ≤ s) : v * (t - t₀) < s * t := by nlinarith
end count
} or die 2;
$_ .= "#print axioms Room.nobody_catches_up\n";
