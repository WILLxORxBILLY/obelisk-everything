if ($ARGV =~ /rings\/README/) {
  s/(\| \(hidden in "what is told"\) \| At even places: that the counts come from lengths \|)/$1\n\n**Run 87 (`..\/forced\/README.md`) takes the last line down.** Round a ring there is only one thing to tell that knows no position, and that is the bend. So the counts come from lengths, at even places too/ or die 1;
} elsif ($ARGV =~ /reader\/README/) {
  s/(\| At even places: the counts come from lengths \| The same \|)/$1\n\n**Run 87 (`..\/forced\/README.md`) takes the last line down:** round a ring there is only one thing to tell, the bend/ or die 2;
} elsif ($ARGV =~ /grain\/README/) {
  s/(\*\*At even places it is still asked that the counts come from lengths\.\*\*)/$1 (Run 87, `..\/forced\/README.md`: it comes out, and more.)/ or die 3;
}
