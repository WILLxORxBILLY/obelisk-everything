# run 108: replay from that of run 93; note in run 107, shared ledger, short list; chosen by name of the file
sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /replay/) {
  must(s/Replay of run 93/Replay of run 108/, 1); s/for f in rounds rules star goes/for f in far/g; s/minus_obl/far_obl/g; s/G20/G36/g; s/PLATE-24-minus/PLATE-39-far/g; s/Minus\.lean/Far.lean/g; s/Minus\.log/Far.log/g; must(s/cp page\.mjs atlas\.src\.html goes\.log/cp page.mjs atlas.src.html far.log/, 2);
} elsif ($ARGV =~ /where\/README/) {
  must(s/(## The answer\n\n)/$1> **Run 108 (`..\/far\/README.md`) takes up what is missing here.** How far two places are is how many facts lie between them. So near is a question of what is written.\n\n/, 3);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Next:\*\* what makes places near; why do new things come in\?)/- **Near is taken up by run 108:** far is the number of facts between.\n$1/, 4);
} else {
  must(s/thirty-second to hundred-and-seventh runs/thirty-second to hundred-and-eighth runs/, 5);
  must(s/\*\*The questions to force now are: what makes places near, and why do new things come in\?\*\*/**How far is how many facts lie between (108, `closure\/far\/README.md`).** Who goes from p to q must rewrite the record of each fact that holds one of the two and not the other. Their number is a distance. Where nothing is written nothing is far, and no place can be told from another. The least world in which facts tell all places apart has three cells, eight places and three facts, and it is a cube: going is an edge, a fact is a face, and there are three directions. In a large world facts can be walls, and if these lie evenly in all directions, far is the straight distance with Pythagoras. Where more is written it is farther, and by the Pusey session's step 518 things would fall there. Only what has a record counts, not all that follows. Read into it: that facts and records still agree after somebody has gone. **The questions to force now are: why should there be facts at very many places (walls), and why do new things come in?**/, 6);
  must(s/(\| \| \| 107 \| `closure\/where\/README\.md` \|\n)/$1| | | 108 | `closure\/far\/README.md` |\n/, 7);
}
