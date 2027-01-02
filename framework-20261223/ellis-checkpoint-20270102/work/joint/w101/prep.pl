# run 101: replay from that of run 93; notes in runs 99 and 100, shared ledger, short list; chosen by name of the file
sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /replay/) {
  must(s/Replay of run 93/Replay of run 101/, 1); s/for f in rounds rules star goes/for f in near/g; s/minus_obl/near_obl/g; s/G20/G29/g; s/PLATE-24-minus/PLATE-32-near/g; s/Minus\.lean/Near.lean/g; s/Minus\.log/Near.log/g; must(s/cp page\.mjs atlas\.src\.html goes\.log/cp page.mjs atlas.src.html near.mjs near.log/, 2);
} elsif ($ARGV =~ /rest\/README/) {
  must(s/(## The answer\n\n)/$1> **Run 101 (`..\/nearby\/README.md`) answers the last question.** Facts make the near. If things are read often enough, a few others hold the space of a cell, however large the world is, and with blind meetings.\n\n/, 3);
} elsif ($ARGV =~ /share\/README/) {
  must(s/(- \*\*The Lincoln session:\*\* axis and direction;)/- **After this run,** from the same two sessions: no time but that of the kept thing lasts through every act (Lincoln), and the time of each act stays in step with it (Finster, `Lasts.lean`). So "a keeper's time is what it keeps". (Told to me)\n$1/, 4);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Next:\*\* why is there a near and a far\?)/- **Settled by run 101:** facts make a near.\n$1/, 5);
} else {
  must(s/thirty-second to hundredth runs/thirty-second to hundred-and-first runs/, 6);
  must(s/\*\*The question to force now is: why is there a near and a far\?\*\*/**Facts make a near (101, `closure\/nearby\/README.md`).** Acts spread what a cell shares, and after a few rounds nearly half of the world holds its space. Reading cuts: what was just read shares no open way with anything. So what a cell shares goes only along chains of meetings with no reading on the way. If things are read more than about half as often as they meet, two or three others hold the space of a cell, however large the world is. No net is put in, and who meets whom is blind. Read into it: how often things are read. **The question to force now is: why do near ones stay near?**/, 7);
  must(s/(\| \| \| 100 \| `closure\/rest\/README\.md` \|\n)/$1| | | 101 | `closure\/nearby\/README.md` |\n/, 8);
}
