# run 95: replay from that of run 93 (one proof file, one native file); notes in run 94, shared ledger, short list; chosen by name of the file
if ($ARGV =~ /replay/) {
  s/Replay of run 93/Replay of run 95/; s/for f in rounds rules star goes/for f in judge/g; s/minus_obl/judge_obl/g; s/G20/G23/g; s/PLATE-24-minus/PLATE-26-judge/g; s/Minus\.lean/Judge.lean/g; s/Minus\.log/Judge.log/g; s/atlas\.src\.html goes\.log/atlas.src.html judge.log/ or die 1;
} elsif ($ARGV =~ /answer\/README/) {
  s/(## The answer\n\n)/$1> **Run 95 (`..\/judge\/README.md`) takes up the weakest place of this run.** D7 calls `recover` external. It is: outside the *place*, and inside the *world*. And said of a complete place, that gives two cells, and so four directions.\n\n/ or die 2;
} elsif ($ARGV =~ /SHARED/) {
  s/(- \*\*Next:\*\* does the judging, D7's `recover`, have to come inside\?)/- **Settled by run 95:** the judge is outside the place and inside the world.\n$1/ or die 3;
} else {
  s/thirty-second to ninety-fourth runs/thirty-second to ninety-fifth runs/ or die 4;
  s/\*\*The question to force now is: does the judging have to come inside\?\*\*/**The judge is outside the place, and inside the world (95, `closure\/judge\/README.md`).** Then a place has room for a thing and its record, and not for the one who judges. If every question about a place is carried by a thing of it, the place has two cells, at most five things there are each two other, and four ways lead on from each. So the foundations' own sentence, said of a place, gives four. Put in: that it may be said of a place, that a place is complete (the Finster session), and what one place is. **The question to force now is: why should a place be complete?**/ or die 5;
  s/(\| \| \| 94 \| `closure\/answer\/README\.md` \|\n)/$1| | | 95 | `closure\/judge\/README.md` |\n/ or die 6;
}
