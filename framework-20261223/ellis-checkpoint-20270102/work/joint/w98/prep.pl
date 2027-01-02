# run 98: replay from that of run 93; notes in run 97, shared ledger, short list; chosen by name of the file
if ($ARGV =~ /replay/) {
  s/Replay of run 93/Replay of run 98/; s/for f in rounds rules star goes/for f in corner/g; s/minus_obl/corner_obl/g; s/G20/G26/g; s/PLATE-24-minus/PLATE-29-corner/g; s/Minus\.lean/Corner.lean/g; s/Minus\.log/Corner.log/g; s/cp page\.mjs atlas\.src\.html goes\.log/cp page.mjs atlas.src.html corner.log/ or die 1;
} elsif ($ARGV =~ /keep\/README/) {
  s/(## The answer\n\n)/$1> **Run 98 (`..\/corner\/README.md`) finds the time.** A record makes just one of the five sure. The four that stay open span three ways. The way between them and the sure one is time.\n\n/ or die 2;
} elsif ($ARGV =~ /SHARED/) {
  s/(- \*\*Next:\*\* which of the four is time\?)/- **Settled by run 98:** none by itself. It is the way between the sure corner and the four open ones.\n$1/ or die 3;
} else {
  s/thirty-second to ninety-seventh runs/thirty-second to ninety-eighth runs/ or die 4;
  s/\*\*The question to force now is: which of the four is time\?\*\*/**Time is the way between sure and open (98, `closure\/corner\/README.md`).** A record makes just one of the five sure, in every world. The four others stay open and span three ways: space. They are the three ways to pair the four, and these are the three words of one cell, x, y and z of step 27. The way between them and the sure one is time. Without a record nothing is marked, and there is no time. With seven things in place of five a full record can miss. The minus sign does not come from counting. It comes if no share is below nothing, or if news stays small, or if each link to the sure corner is a ray of light. Read into it: ways are directions. **The question to force now is: why is there one time for all?**/ or die 5;
  s/(\| \| \| 97 \| `closure\/keep\/README\.md` \|\n)/$1| | | 98 | `closure\/corner\/README.md` |\n/ or die 6;
}
