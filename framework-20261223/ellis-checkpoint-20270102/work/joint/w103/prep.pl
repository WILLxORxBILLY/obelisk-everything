# run 103: replay from that of run 93; notes in runs 101 and 102, shared ledger, short list; chosen by name of the file
sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /replay/) {
  must(s/Replay of run 93/Replay of run 103/, 1); s/for f in rounds rules star goes/for f in forget keep/g; s/minus_obl/hold_obl/g; s/G20/G31/g; s/PLATE-24-minus/PLATE-34-hold/g; s/Minus\.lean/Hold.lean/g; s/Minus\.log/Hold.log/g; must(s/cp page\.mjs atlas\.src\.html goes\.log/cp page.mjs atlas.src.html forget.mjs keep.mjs forget.log keep.log/, 2);
} elsif ($ARGV =~ /staynear\/README/) {
  must(s/(## The answer\n\n)/$1> **Run 103 (`..\/hold\/README.md`) answers the last question.** What holds the world together is that what was written down is not undone. Section 5 here had left out that agreement carries over (run 94). With it a world that forgets still falls into twos, or is stirred. A world that forgets nothing holds, and keeps its near.\n\n/, 3);
} elsif ($ARGV =~ /nearby\/README/) {
  must(s/(\*\*Two edges\.\*\*)/**The mean hides much.** (Also Finster.) The numbers above are means over the cells that are open. The typical cell stands alone. Below the edge there is one large piece, and above it are mostly single cells. A near of middle size does not show up in either.\n\n$1/, 4);
  must(s/The weak spot is "keeping is reading"\./The weak spot is "keeping is reading". The Finster session has sharpened it: if a kept thing is a fact for the whole world, hardly any space is left. If it is sure only for its keeper, it cuts nothing. So some kept things must become facts for all, and some not./, 5);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Next:\*\* what holds the world together\?)/- **Settled by run 103:** that what was written down is not undone.\n$1/, 6);
} else {
  must(s/thirty-second to hundred-and-second runs/thirty-second to hundred-and-third runs/, 7);
  must(s/\*\*The question to force now is: what holds the world together\?\*\*/**The past holds the world together (103, `closure\/hold\/README.md`).** Agreement carries over, so a tie is a group: all who hold a copy of one fact. If old facts are overwritten, the world falls into twos, or it holds and everything is stirred. If nothing is undone, what is joined stays joined, and the shares of the near ones come to rest. But a world of n cells holds at most n facts at once. So to keep its past a world must grow. Read into it: that each fact gets new cells, and that the world was joined at the start. **The question to force now is: where does the new room come from?**/, 8);
  must(s/(\| \| \| 102 \| `closure\/staynear\/README\.md` \|\n)/$1| | | 103 | `closure\/hold\/README.md` |\n/, 9);
}
