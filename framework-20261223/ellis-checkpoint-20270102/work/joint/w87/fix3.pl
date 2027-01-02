if ($ARGV =~ /Forced/) {
  s/    calc s k \+ ∑ j ∈ range k, \(s j \+ s' j\) = .*?\n      _ = s' k := .*?\n/    linear_combination z - two (s' k)\n/s or die 1;
  s/namespace Forced\n/set_option linter.unusedSectionVars false\nnamespace Forced\n/ or die 2;
} else {
  s/ty\[a\.val\]!/ty[a]!/ or die 3;
}
