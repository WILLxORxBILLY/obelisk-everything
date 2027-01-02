# run 100: replay from that of run 93; notes in runs 98 and 99, shared ledger, short list; chosen by name of the file
sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /replay/) {
  must(s/Replay of run 93/Replay of run 100/, 1); s/for f in rounds rules star goes/for f in rest/g; s/minus_obl/rest_obl/g; s/G20/G28/g; s/PLATE-24-minus/PLATE-31-rest/g; s/Minus\.lean/Rest.lean/g; s/Minus\.log/Rest.log/g; must(s/cp page\.mjs atlas\.src\.html goes\.log/cp page.mjs atlas.src.html rest.mjs rest.log/, 2);
} elsif ($ARGV =~ /share\/README/) {
  must(s/(## The answer\n\n)/$1> **Run 100 (`..\/rest\/README.md`) answers the last question.** Space can not be copied as time is. What each cell has for its space is the rest of the world.\n\n/, 3);
} elsif ($ARGV =~ /corner\/README/) {
  must(s/(- \*\*The Lincoln session:\*\*)/- **The fourth run here** (Dec 26, `related\/ELLIS-frame.md`) already had the cone from shares, and that the kept act gives the sign. I had forgotten it, and found it again.\n$1/, 4);
  must(s/(- \*\*The Lincoln session:\*\* no corner of the four[^\n]*\n)/$1- **After this run,** from the Finster and Lincoln sessions: an act that touches a record leaves just one of its three sure things alone. So "time is what stays sure through an act, and space is before, act and after" (Finster, `Stays.lean`; told to me). That tells time from the way that was read, as soon as something is done.\n/, 5);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Next:\*\* why is there one space for all\?)/- **Settled by run 100:** space can not be copied. Each cell has the rest of the world for its space.\n$1/, 6);
} else {
  must(s/thirty-second to ninety-ninth runs/thirty-second to hundredth runs/, 7);
  must(s/\*\*The question to force now is: why is there one space for all\?\*\*/**Time can be copied, space can not (100, `closure\/rest\/README.md`).** Time is sure, and sure things have any number of copies. The ways of space are open, and who holds all three of a cell leaves nothing for others. What each cell has for its space is the rest of the world. In a settled world the rest holds all three ways, truly and just once. One single way can be shared by all. Nothing sure ever speaks against one naming for all. In a blind world it takes more than half of the others, in a net three or four near ones. So near is who holds your space. Read into it: that the world is settled. **The question to force now is: why is there a near and a far?**/, 8);
  must(s/(\| \| \| 99 \| `closure\/share\/README\.md` \|\n)/$1| | | 100 | `closure\/rest\/README.md` |\n/, 9);
}
