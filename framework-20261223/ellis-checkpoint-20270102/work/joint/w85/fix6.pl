if ($ARGV =~ /README/) {
  s/But in three directions something else is missing\./But in three directions something else is missing, as long as the past is small beside the start: pieces./ or die 1;
  s/\*\*In three directions it brings none\.\*\* A deeper past goes further, and does not come back\./**In three directions, in a grid without end, it brings none.** A deeper past goes further, and does not come back. (A closed grid: below.)/ or die 2;
  s/### What it means\n\nSo a bend over a region/### What it means\n\nAll this holds for a grid without end, or for a past that is small beside the start. There a bend over a region/ or die 3;
} else {
  s/In three directions about once, however deep the past is\./In three directions, in a grid without end, about once at each depth tried. If the grid is closed, that ends when the past has more steps than the grid has links: then each step of depth doubles it here too./ or die 4;
}
