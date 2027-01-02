# run 104: replay from that of run 93; note in run 103, shared ledger, short list; chosen by name of the file
sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /replay/) {
  must(s/Replay of run 93/Replay of run 104/, 1); s/for f in rounds rules star goes/for f in room/g; s/minus_obl/room_obl/g; s/G20/G32/g; s/PLATE-24-minus/PLATE-35-room/g; s/Minus\.lean/Room.lean/g; s/Minus\.log/Room.log/g; must(s/cp page\.mjs atlas\.src\.html goes\.log/cp page.mjs atlas.src.html room.mjs room.log/, 2);
} elsif ($ARGV =~ /hold\/README/) {
  must(s/(## The answer\n\n)/$1> **Run 104 (`..\/room\/README.md`) answers the last question.** Acts make no room. In a world that is filled everywhere new room must come in everywhere, at least one cell for each new fact.\n\n/, 3);
  must(s/If cells are used again, the past is overwritten, and section 2 holds\./If cells are used again, the past is overwritten, and section 2 holds. And old cells must be left alone. The Finster session has counted it, and the framework session again: if copies are read again in a blind way, a fact is passed on in one case of three, and below one in two every fact dies, even with new readers without end. The Pusey session adds: while all act, no made thing stays readable. Only certain sums that are at rest do./, 4);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Next:\*\* where does the new room come from\?)/- **Left alone** (Finster session, counted twice): if copies are read again blindly, one in three passed on, every fact dies. The edge is one in two.\n- **Settled by run 104:** it must come in everywhere.\n$1/, 5);
} else {
  must(s/thirty-second to hundred-and-third runs/thirty-second to hundred-and-fourth runs/, 6);
  must(s/\*\*The question to force now is: where does the new room come from\?\*\*/**New room must come in everywhere (104, `closure\/room\/README.md`).** Acts make no room: all that is made is a sum of start things. A body in a void can send its facts away, up to a size of directions times speed, divided by what it writes. In a world that is filled everywhere that does not help, and a world without end does not either. There at least one new cell must come in for each new fact, at every place. It is the argument of the dark night sky. A new cell has two halves: what tells twins apart, which acts bring, and one who reads it, who must be new (step 59). Why new things come in, the core does not say. Read into it: that nothing is undone. **The questions to force now are: why just three directions, and why do new things come in?**/, 7);
  must(s/(\| \| \| 103 \| `closure\/hold\/README\.md` \|\n)/$1| | | 104 | `closure\/room\/README.md` |\n/, 8);
}
