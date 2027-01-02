# run 105: replay from that of run 93; notes in runs 98 and 104, shared ledger, short list; chosen by name of the file
sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /replay/) {
  must(s/Replay of run 93/Replay of run 105/, 1); s/for f in rounds rules star goes/for f in three/g; s/minus_obl/three_obl/g; s/G20/G33/g; s/PLATE-24-minus/PLATE-36-three/g; s/Minus\.lean/Three.lean/g; s/Minus\.log/Three.log/g; must(s/cp page\.mjs atlas\.src\.html goes\.log/cp page.mjs atlas.src.html three.log/, 2);
} elsif ($ARGV =~ /room\/README/) {
  must(s/(1\. \*\*That nothing is undone\.\*\* From run 103\. If the world may forget, no room is needed\. Attack this first\.)/$1 The Lincoln session has sharpened it: the core keeps all that was *made*, and that needs no room. But a *fact* is undone by any act that is other to it. So room is needed only for what every act leaves alone, one cell for each. How many such things there are is open. By the Finster and Lincoln sessions it is the kept thing alone, in a complete place. What has left as light is out of reach of acts (section 2)./, 3);
} elsif ($ARGV =~ /corner\/README/) {
  must(s/(1\. \*\*Ways are directions\.\*\*)/0. **Run 105 (`..\/three\/README.md`) gets the three without this.** If a step is an act, and the same steps are there after a step, there are just three.\n$1/, 4);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Next:\*\* why just three directions; why do new things come in\?)/- **Sharper** (Lincoln session): the core keeps what was made, and that needs no room. Facts are undone by acts other to them. Room is needed only for what every act leaves alone.\n- **The three are settled by run 105,** if a step is one act and the same steps are there after it.\n$1/, 5);
} else {
  must(s/thirty-second to hundred-and-fourth runs/thirty-second to hundred-and-fifth runs/, 6);
  must(s/\*\*The questions to force now are: why just three directions, and why do new things come in\?\*\*/**One or three, never two and never four (105, `closure\/three\/README.md`).** A step is an act, and acts turn each other: a step along y makes x into x + y. If after a step the same steps are there, x + y is a step too, and a fourth has no place. Different directions are other just if lengths add as by Pythagoras. And only with an odd number of directions, all together nothing, can there be things that never get a mass. In one cell that is three. A mass is other to what is kept. Read into it: that a step is one act, and that after it the same steps are there. **The questions to force now are: why is a step one act, and why do new things come in?**/, 7);
  must(s/(\| \| \| 104 \| `closure\/room\/README\.md` \|\n)/$1| | | 105 | `closure\/three\/README.md` |\n/, 8);
}
