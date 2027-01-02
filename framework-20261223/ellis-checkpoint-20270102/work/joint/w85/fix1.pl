if ($ARGV =~ /page\.mjs/) {
  s/\['one way', 'two', 'three'\]\[k - 1\] \+ \(k === 1 \? '' : ' ways'\)/['one direction', 'two', 'three'][k - 1]/ or die 1;
  s/'depth; ways = directions of the start'/'depth of the thing'/ or die 2;
} elsif ($ARGV =~ /twins\/README/) {
  s/(\*\*Mixed freely they fail, and depth does not mend it\.\*\*)/**Corrected by run 85 (`..\/place\/README.md`):** that depth brings many copies holds here because the start has no room. If the start has room in three directions, a past goes on to new places, and each place gets about one piece at any depth.\n\n$1/ or die 3;
} elsif ($ARGV =~ /reader\/README/) {
  s/(- That a gap is such a count\.\n)/$1- That depth brings many rings to one place. It does here, where the start has no room. With room in three directions it does not (run 85, `..\/place\/README.md`).\n/ or die 4;
} elsif ($ARGV =~ /SHARED/) {
  s/(- \*\*Many rings come from depth, with a condition\.\*\*)/- **Corrected by run 85:** the next line holds where the start has no room. With room in three directions each place gets about one piece, at any depth.\n$1/ or die 5;
}
