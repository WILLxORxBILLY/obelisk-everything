# run 107: replay from that of run 93; notes in runs 104 and 106, shared ledger, short list; chosen by name of the file
sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /replay/) {
  must(s/Replay of run 93/Replay of run 107/, 1); s/for f in rounds rules star goes/for f in where/g; s/minus_obl/where_obl/g; s/G20/G35/g; s/PLATE-24-minus/PLATE-38-where/g; s/Minus\.lean/Where.lean/g; s/Minus\.log/Where.log/g; must(s/cp page\.mjs atlas\.src\.html goes\.log/cp page.mjs atlas.src.html where.log/, 2);
} elsif ($ARGV =~ /once\/README/) {
  must(s/(## The answer\n\n)/$1> **Run 107 (`..\/where\/README.md`) takes up the weakest point.** Places need not be given: every world has them, as things that are each two other. Then who surely takes a link stays where they are, and only the open act carries over. But which places are near is not given by the core, and at a place any number of links can meet. So the three stays in the cell of who moves.\n\n/, 3);
} elsif ($ARGV =~ /room\/README/) {
  must(s/(## The answer\n\n)/$1> **Run 107 (`..\/where\/README.md`): the new room is new places.** Each new cell opens one place into three.\n\n/, 4);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Next:\*\* where do places come from; why do new things come in\?)/- **Places are settled by run 107,** near is not.\n$1/, 5);
} else {
  must(s/thirty-second to hundred-and-sixth runs/thirty-second to hundred-and-seventh runs/, 6);
  must(s/\*\*The questions to force now are: where do places come from, and why do new things come in\?\*\*/**Places come out of the core (107, `closure\/where\/README.md`).** Every world has places: things, each two other, such that every thing is the sum of the places which it is other to. Two things are other just if they share an odd number of places. If going moves nobody else, every two places must be other, also the farthest. Two cells have six places without any choice, and from three cells on something must pick. A new cell opens a place into three, so new room is new places. Who surely takes a link stays. An act that writes a record takes who is at a place to no place (Finster session). Only in one cell is a direction the same thing at every place, and there are three. Read into it: that a place is what one can go to by one act without moving others. **The questions to force now are: what makes places near, and why do new things come in?**/, 7);
  must(s/(\| \| \| 106 \| `closure\/once\/README\.md` \|\n)/$1| | | 107 | `closure\/where\/README.md` |\n/, 8);
}
