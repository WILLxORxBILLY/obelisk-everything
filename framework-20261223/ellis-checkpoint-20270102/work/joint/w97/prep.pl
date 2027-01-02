# run 97: replay from that of run 93; notes in runs 95 and 96, shared ledger, short list; chosen by name of the file
if ($ARGV =~ /replay/) {
  s/Replay of run 93/Replay of run 97/; s/for f in rounds rules star goes/for f in keep own/g; s/minus_obl/keep_obl/g; s/G20/G25/g; s/PLATE-24-minus/PLATE-28-keep/g; s/Minus\.lean/Keep.lean/g; s/Minus\.log/Keep.log/g; s/cp page\.mjs atlas\.src\.html goes\.log/cp page.mjs atlas.src.html keep.mjs keep.log/ or die 1;
} elsif ($ARGV =~ /onei\/README/) {
  s/(## The answer\n\n)/$1> **Run 97 (`..\/keep\/README.md`) takes the one bit away.** The world need not have an i. Whoever keeps a made thing has one, and can not tell whether something far away is other to it.\n\n/ or die 2;
} elsif ($ARGV =~ /SHARED/) {
  s/(- \*\*Next:\*\* why does the world have an i\?)/- **Settled by run 97:** it need not. Whoever keeps a made thing has one.\n$1/ or die 3;
} else {
  s/thirty-second to ninety-sixth runs/thirty-second to ninety-seventh runs/ or die 4;
  s/\*\*The question to force now is: why does the world have an i\?\*\*/**The world need not have an i: whoever keeps something has one (97, `closure\/keep\/README.md`).** So whoever is sure of anything has an i, and can not tell whether something far away is other to it. Every record, in every world, brings three cells of its own: thing, record, judge. The judge keeps one thing. Beside it, in those three, two cells are left, with five things each two other and four ways, and the five together are the kept thing. So four comes with keeping a record. Read into it: that the judge keeps one thing, looks at the record's own part, and that ways are directions. **The question to force now is: which of the four is time?**/ or die 5;
  s/(\| \| \| 96 \| `closure\/onei\/README\.md` \|\n)/$1| | | 97 | `closure\/keep\/README.md` |\n/ or die 6;
}
