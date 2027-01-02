# run 96: replay from that of run 93; notes and a correction in run 95, shared ledger, short list; chosen by name of the file
if ($ARGV =~ /replay/) {
  s/Replay of run 93/Replay of run 96/; s/for f in rounds rules star goes/for f in places/g; s/minus_obl/onei_obl/g; s/G20/G24/g; s/PLATE-24-minus/PLATE-27-onei/g; s/Minus\.lean/OneI.lean/g; s/Minus\.log/OneI.log/g; s/atlas\.src\.html goes\.log/atlas.src.html places.log/ or die 1;
} elsif ($ARGV =~ /judge\/README/) {
  s/(## The answer\n\n)/$1> **Run 96 (`..\/onei\/README.md`) makes the second line of section 5 one bit.** A place is complete just when it has an i (the Finster session). If each place keeps its i, there is one i for the world, and then any two cells make a complete place.\n\n/ or die 2;
  s/But if the whole world were one complete place, there would be no room for a judge anywhere\. So the world is not one complete place\. \[Mine\]/So the world is not one *place*. (Corrected by run 96: it may well be complete, with many cells. I had written that it can not.) [Mine]/ or die 3;
} elsif ($ARGV =~ /SHARED/) {
  s/- \*\*Next:\*\* why should a place be complete\?/- **Settled by run 96:** complete means to have an i (the Finster session), and that is one bit for the whole start.\n- **Next:** why should a place be complete?/ or die 4;
} else {
  s/thirty-second to ninety-fifth runs/thirty-second to ninety-sixth runs/ or die 5;
  s/\*\*The question to force now is: why should a place be complete\?\*\*/**A place is complete just when it has an i, and there is one i for all places (96, `closure\/onei\/README.md`).** The first is the Finster session's. If each place keeps its i, whatever acts, then no comparing tells one i from another. With three places or more there is no other way for them to agree for good. And if the world has one odd sum that is silent to everything, any two cells make a complete place. So completeness is one bit of the start. **The question to force now is: why does the world have an i?**/ or die 6;
  s/(\| \| \| 95 \| `closure\/judge\/README\.md` \|\n)/$1| | | 96 | `closure\/onei\/README.md` |\n/ or die 7;
}
