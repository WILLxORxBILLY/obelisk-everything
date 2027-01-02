# run 106: replay from that of run 93; notes in runs 81 and 105, shared ledger, short list; chosen by name of the file
sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /replay/) {
  must(s/Replay of run 93/Replay of run 106/, 1); s/for f in rounds rules star goes/for f in once/g; s/minus_obl/once_obl/g; s/G20/G34/g; s/PLATE-24-minus/PLATE-37-once/g; s/Minus\.lean/Once.lean/g; s/Minus\.log/Once.log/g; must(s/cp page\.mjs atlas\.src\.html goes\.log/cp page.mjs atlas.src.html once.log/, 2);
} elsif ($ARGV =~ /three\/README/) {
  must(s/(## The answer\n\n)/$1> **Run 106 (`..\/once\/README.md`) takes up the weakest point.** A step that is taken for sure turns only signs, and then any number of directions is fine (Finster session). A step is one act just if staying and going each count once. And after a whole round of such steps a direction is still a direction only for one or for three.\n\n/, 3);
  must(s/three as the least for rest \(498\); and in its own way three as the most \(506\)\./three as the least for rest (498). Its "three at the most" for nets (506) it has taken back since, after an objection of the Finster session: nets of four directions run too./, 4);
} elsif ($ARGV =~ /ways\/README/) {
  must(s/(- That each way counts once\.)/$1 (Run 106, `..\/once\/README.md`: for a step this is the same as "a step is one act". And with three directions in one cell it follows, if each step is a single step again after a round.)/, 5);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Next:\*\* why is a step one act; why do new things come in\?)/- **Settled by run 106:** a step is one act just if staying and going each count once.\n$1/, 6);
} else {
  must(s/thirty-second to hundred-and-fifth runs/thirty-second to hundred-and-sixth runs/, 7);
  must(s/\*\*The questions to force now are: why is a step one act, and why do new things come in\?\*\*/**Stay or go, each way once (106, `closure\/once\/README.md`).** Two acts are none, and a step that is taken for sure turns only signs, so nobody can tell it. A step is one act just if staying and going each count once. So "one act" and "each way counts once" are one premise. In a whole round, stay or go any way, a direction stays a direction only for one or for three that close, and a single step only if each way counts once. Then x becomes y, y becomes z and z becomes x. If nothing picks out its steps, what moves is just one cell. A mass does pick them. Read into it: that it shows in what things mean that a step was taken, and not only in a place that was given beforehand. **The questions to force now are: where do places come from, and why do new things come in?**/, 8);
  must(s/(\| \| \| 105 \| `closure\/three\/README\.md` \|\n)/$1| | | 106 | `closure\/once\/README.md` |\n/, 9);
}
