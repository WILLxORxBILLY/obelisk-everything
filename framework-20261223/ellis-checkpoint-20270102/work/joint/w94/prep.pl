# run 94: replay from that of run 93; notes in run 93, shared ledger, short list; chosen by name of the file
if ($ARGV =~ /replay/) {
  s/Replay of run 93/Replay of run 94/; s/for f in rounds rules star goes/for f in share generic/g; s/minus_obl/answer_obl/g; s/G20/G21/g; s/PLATE-24-minus/PLATE-25-answer/g; s/Minus\.lean/Answer.lean/g; s/Minus\.log/Answer.log/g; s/atlas\.src\.html goes\.log/atlas.src.html generic.log/ or die 1;
} elsif ($ARGV =~ /minus\/README/) {
  s/(## The answer\n\n)/$1> **Run 94 (`..\/answer\/README.md`) takes the last supplied line away.** An answer is an agreement that acts make. And it gives the branch a ground that this run could not find: a record that can be read and is still there needs a thing with three sides.\n\n/ or die 2;
} elsif ($ARGV =~ /SHARED/) {
  s/(- \*\*Next:\*\* why does an asking give an answer\?)/- **Settled by run 94:** an answer is an agreement, and a record that stays forces the branch.\n$1/ or die 3;
} else {
  s/thirty-second to ninety-third runs/thirty-second to ninety-fourth runs/ or die 4;
  s/\*\*The question to force now is: why does an asking give an answer\?\*\*/**An answer is an agreement, and facts force the shape of the world (94, `closure\/answer\/README.md`).** Things can share an answer that was open just when one made thing is other to all of them. So a record that can be read and is still there needs a thing with three sides: thing, record, reader. A world of links has none. The least start with one holds six things, two for each who shares. Places in two directions have room for any number of readers. And nearly every start keeps records, drawn blindly. "One answer came" is how it looks to all who do not reach every one that shares it. So one demand takes the place of four supplied lines: something open can be written down, read by any number, and is still there. That this is asked inside the world is my step. **The question to force now is: do all who share also agree on what happened?**/ or die 5;
  s/(\| \| \| 93 \| `closure\/minus\/README\.md` \|\n)/$1| | | 94 | `closure\/answer\/README.md` |\n/ or die 6;
}
