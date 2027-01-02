# run 109: replay from that of run 93; note in run 108, shared ledger, short list; chosen by name of the file
sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /replay/) {
  must(s/Replay of run 93/Replay of run 109/, 1); s/for f in rounds rules star goes/for f in join/g; s/minus_obl/join_obl/g; s/G20/G37/g; s/PLATE-24-minus/PLATE-41-join/g; s/Minus\.lean/Join.lean/g; s/Minus\.log/Join.log/g; must(s/cp page\.mjs atlas\.src\.html goes\.log/cp page.mjs atlas.src.html join.log/, 2);
} elsif ($ARGV =~ /far\/README/) {
  must(s/(So a large space must come from many records, each counted by itself\.)/$1 **Run 109 (`..\/join\/README.md`) takes this up:** joined by their sides, records make a net, and the least one has three directions./, 3);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Next:\*\* how do the axes of many records join; why should there be walls; why do new things come in\?)/- **The joining is taken up by run 109:** the least net of joined records has three directions.\n$1/, 4);
} else {
  must(s/thirty-second to hundred-and-eighth runs/thirty-second to hundred-and-ninth runs/, 5);
  must(s/\*\*The questions to force now are: why should there be facts at very many places \(walls\), and why do new things come in\?\*\*/**Joined records make a space of three directions (109, `closure\/join\/README.md`).** A record has three sides, and each side is a fact that it has in common with one other record. So records are a net with three ties at each. If two facts that join the same two kinds of records are one, there are four kinds or more, and with four there is just one pattern: each with each other, six facts, three independent rings. An odd ring of made facts can not close, so the pattern is unrolled, and each independent ring opens a direction. The net is known (the Laves graph). Waves on it run nearly round, and it has a left and a right form. Read into it: the fewest kinds, no twins among kinds, and that a ring closes only if it must. **The questions to force now are: why the fewest kinds, who picks the hand, and how do new records come in?**/, 6);
  must(s/(\| \| \| 108 \| `closure\/far\/README\.md` \|\n)/$1| | | 109 | `closure\/join\/README.md` |\n/, 7);
}
