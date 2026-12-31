# Turns Shells.lean (419ed443) into the next one: perl -0pi fix_shells_lean.pl Shells.lean
# The theorems that follow a run of shells now hold on any stretch, and no longer ask the demands at all heights.
my $flat = "/-- a thing whose slope is nothing on a stretch does not change there -/\ntheorem flat (F : ℝ → ℝ) (A B : ℝ) (d : ∀ h ∈ Set.Ioo A B, HasDerivAt F 0 h) : ∀ h ∈ Set.Ioo A B, ∀ k ∈ Set.Ioo A B, F h = F k := by\n  have key : ∀ h ∈ Set.Ioo A B, ∀ k ∈ Set.Ioo A B, h ≤ k → F k = F h := fun h hh k hk le =>\n    constant_of_has_deriv_right_zero (fun x hx => (d x ⟨hh.1.trans_le hx.1, hx.2.trans_lt hk.2⟩).continuousAt.continuousWithinAt) (fun x hx => (d x ⟨hh.1.trans_le hx.1, hx.2.trans hk.2⟩).hasDerivWithinAt) k ⟨le, le_rfl⟩\n  intro h hh k hk\n  rcases le_total h k with le | le\n  · exact (key h hh k hk le).symm\n  · exact key k hk h hh le\n";
my $n = 0;
s{(theorem (?:length_gap|tick_is_slope) .*?is_const_of_deriv_eq_zero[^\n]*\n)}{
  my $t = $1;
  $t =~ s/∀ h, /∀ h ∈ Set.Ioo A B, /g;
  $t =~ s/theorem (\w+) \(v : ℝ\)/theorem $1 (v A B : ℝ)/;
  $t =~ s/\(h k : ℝ\) :/{h k : ℝ} (hh : h ∈ Set.Ioo A B) (kk : k ∈ Set.Ioo A B) :/;
  $t =~ s/intro h\n/intro h hh\n/g;
  $t =~ s/\b(hc|dl|dp|leans|ticks|edges|dN|hs|hl|hr|df|along) h\b/$1 h hh/g;
  $t =~ s/exact is_const_of_deriv_eq_zero[^\n]*\n/exact flat _ A B d h hh k kk\n/;
  $n++; $t }sge;
s{(/-- \*\*2\. )}{$flat$1};
