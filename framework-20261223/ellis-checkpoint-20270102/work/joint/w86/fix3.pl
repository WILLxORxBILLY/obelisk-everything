if ($ARGV =~ /atlas/) {
  s/Deeper things are longer as a rule, but each short link gets as many of them as any other\./Deeper things are longer as a rule. But each link that is shorter than that gets about as many of them as the nearest./ or die 1;
} elsif ($ARGV =~ /place\/README/) {
  s/A lead, and not a result: by hand the grain grows as the root of the depth\. \[Mine\] If that holds, and if a round is one tick, it is a length that can be worked out and looked for\. That is the question to force now\./**Run 86 (`..\/grain\/README.md`) refutes this lead. There is no grain.** I took the usual length of a thing for the size of its place. But a thing means its two ends, and long ways with near ends are not rare. So a bend can have a place as fine as one link./ or die 2;
} elsif ($ARGV =~ /SHARED/) {
  s/\*\*Next:\*\* how finely can a bend have a place\? The lowest layers hold both twins and have no bend, and things above them are longer\.\n/**Next:** how finely can a bend have a place? (Run 86: as fine as one link.)\n/ or die 3;
}
