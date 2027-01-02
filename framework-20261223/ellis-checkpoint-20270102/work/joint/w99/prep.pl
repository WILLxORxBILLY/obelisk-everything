# run 99: replay from that of run 93; notes and mends in run 98, shared ledger, short list; chosen by name of the file
sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /replay/) {
  must(s/Replay of run 93/Replay of run 99/, 1); s/for f in rounds rules star goes/for f in shared/g; s/minus_obl/shared_obl/g; s/G20/G27/g; s/PLATE-24-minus/PLATE-30-share/g; s/Minus\.lean/Shared.lean/g; s/Minus\.log/Shared.log/g; must(s/cp page\.mjs atlas\.src\.html goes\.log/cp page.mjs atlas.src.html shared.log/, 2);
} elsif ($ARGV =~ /corner\/README/) {
  must(s/(## The answer\n\n)/$1> **Run 99 (`..\/share\/README.md`) joins the times.** All times that one reader is sure of are one. One fact with many copies gives one time to all who miss at least one copy.\n\n/, 3);
  must(s/\*\*So no record, no time\.\*\*/**So with nothing sure there is no time.** (A first version said "no record, no time". That was too strong: one sure thing is enough to mark a corner in two of the six fives.)\n\n**One limit, up here and not only in section 7.** "Just one" holds once a set of five is chosen. A record's place has six such sets. In two the sure one is the thing, in two the record, and in two "they agree". So one record offers three times. (Counted by the Finster session for all 90 records.) Two things bring it back to one. As long as nobody has read the answer, only "they agree" is sure (run 99). And if thing and record may change places, only "they agree" stays (Finster)./, 4);
  must(s/(- \*\*Which five\.\*\*)/- **That thing and record may change places.** One of them was written first.\n$1/, 5);
  must(s/one and two among the three ways\./one and two among the three ways; that each time belongs to three records, one for each way of space./, 6);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Next:\*\* why is there one time for all\?)/- **Limit:** one record offers three times, one for each of thing, record and "they agree", by the choice of the five (Finster). As long as the answer is not read, only "they agree" is sure (run 99).\n- **Settled by run 99:** facts do not clash, and one fact for all gives one time.\n$1/, 7);
  must(s/- \*\*Nothing marked, no time\*\*/- **Nothing marked, no time** (not "no record, no time": one sure thing can mark a corner)/, 8);
} else {
  must(s/thirty-second to ninety-eighth runs/thirty-second to ninety-ninth runs/, 9);
  must(s/Without a record nothing is marked, and there is no time\./With nothing sure nothing is marked, and there is no time./, 10);
  must(s/\*\*The question to force now is: why is there one time for all\?\*\*/**There is one time because facts do not clash (99, `closure\/share\/README.md`).** Two times would need two sure things that are other to each other, and nobody can have them. So all times that one reader is sure of are one. Blindly this does not carry over from reader to reader. But one fact with many copies gives one time to all who miss at least one copy. Only one who reaches all copies, and is sure of what holds them together, stands outside: Wigner before the box. What is shared is the axis, not the hour. Each record keeps three ways of space for itself. Read into it: that there is a fact for all. **The question to force now is: why is there one space for all?**/, 11);
  must(s/(\| \| \| 98 \| `closure\/corner\/README\.md` \|\n)/$1| | | 99 | `closure\/share\/README.md` |\n/, 12);
}
