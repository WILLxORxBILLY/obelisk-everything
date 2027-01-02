sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /far\/README/) {
  must(s/(\| If facts lie evenly in all directions \|[^\n]*\n)/$1| **If only facts that are made count** (added the same day) | **no choice is left: three axes to go along, and one of who writes** |\n/, 1);
  must(s/\*\*Then things fall to where more is written\.\*\* That would be a reason for a mass to be a source: it is a place with many facts\. \[Mine\. I have asked the Pusey session whether the sign is right, and have no answer yet\]/**Then light is pulled to where more is written.** That would be a reason for a mass to be a source: it is a place with many facts. [Mine] The Pusey session says: the sign is right, *but for a thing at rest this is only half*. It falls only if clocks are slow there too, and both halves together make Einstein's factor of two. So one thing more must be shown: where much is written, clocks go slow. Perhaps a beat on the spot has to rewrite records as well. Nobody has tried it./, 2);
  must(s/(The two meet: both rest on which cells there are\. And that is fixed by the start and by what was disclosed since\.\n)/$1
## 6a. Since then: who writes, picks the places

*Added the same day, after an answer of the Finster session.* It has a third ground, and it needs no choice. **Count only the facts that are made.** That a thing is made shows in its charge, and everybody can tell it. In the least world with records, 36 of the 63 things are made. Of the seven sure things of a full set just four are made, always, and together they are nothing. Between six places it finds two or four of them: an octahedron, with three axes.

I have looked at all eight places with this rule.

> **Theorem.** Let four facts, together nothing, tell eight places apart. Then each place has just one opposite, four facts away, and six near ones, two facts away. So the eight lie on **four axes**. [Lean: `four_axes`]

**And the four are not alike.** [Program: all 30 full sets that tell the places apart]

| | Three axes | One axis |
|---|---|---|
| Places | six, the Finster session's octahedron | the two that are left |
| Going | made links join each of the six with each other | the two are joined by one thing, c |
| From one kind to the other | no made link | no made link |
| What it crosses | two facts or four | c is other to all four. It is the act that writes them |

**So there are three axes along which one goes, and one which is only the writing itself.** That three and one are of different kinds is what run 98 had from another side: three ways of space among what is open, and time as the way to what is sure. [Mine: the likeness. I do not say that the fourth axis is time]

**And c picks the places.** Run 107 left 36 choices of places open in a world of three cells, and said that something must pick. There are 36 made things. Each choice has just one made link that stands alone, and for the 36 choices these are the 36 made things, each once. [Program] **So whoever writes has thereby said what the places are.** Nothing else needs to be given.

What becomes of the cube? It is right if its three facts are what was written. But its edges are then partly links that nobody makes: only 16 of the 28 are made. (Finster session) **So the octahedron and its axis are what the core itself marks, and the cube rests on a choice.** Both have three directions.

What is not shown: how the axes of many records join into one large space. The Finster session calls it the whole question of far, and it is right.
/, 3);
  must(s/- \*\*The Finster session:\*\* two places for going, four for writing\./- **The Finster session:** two places for going, four for writing; the rule to count only made facts, the octahedron of six places, and that only 16 links are made (section 6a)./, 4);
  must(s/- \*\*New here, as far as I know:\*\* far as the number/- **New here, as far as I know:** that the eight places lie on four axes, three to go along and one of who writes, and that the 36 made things pick the 36 choices of places; far as the number/, 5);
  must(s/- \*\*The walls\.\*\* Why should there be facts at very many places\?/- **The walls.** Why should there be facts at very many places? Or: how do the axes of many records join?\n- **The clocks.** Are they slow where much is written?/, 6);
  must(s/- `Far\.lean`: 11 theorems/- `Far.lean`: 12 theorems/, 7);
  must(s/\| `far\.mjs`, `far\.log` \| Sections 3 and 4 \|\n/| `far.mjs`, `far.log` | Sections 3 and 4 |\n| `made.mjs`, `made.log`, `PLATE-40-axes.svg` | Section 6a |\n/, 8);
  must(s/\[Plate\]\(PLATE-39-far\.svg\)/[Plate](PLATE-39-far.svg) · [Second plate](PLATE-40-axes.svg)/, 9);
  must(s/\| `Far\.lean`, `Far\.log` \| Sections 1, 3, 6 and 8 \|/| `Far.lean`, `Far.log` | Sections 1, 3, 6, 6a and 8 |/, 10);
} elsif ($ARGV =~ /far\/replay/) {
  must(s/for f in far; do/for f in far made; do/g, 11); must(s/cp page\.mjs atlas\.src\.html far\.log "/cp page.mjs atlas.src.html far.log made.log "/, 12); must(s/for f in atlas\.html PLATE-39-far\.svg; do/for f in atlas.html PLATE-39-far.svg PLATE-40-axes.svg; do/, 13);
} elsif ($ARGV =~ /where\/README/) {
  must(s/(So near is a question of what is written\.)/$1 And who picks the places: in the least world with records the 36 choices belong to the 36 made things, each to one. Whoever writes, picks (there, section 6a)./, 14);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Next:\*\* why should there be walls; why do new things come in\?)/- **Added the same day, on the Finster session's rule to count only made facts:** eight places lie on four axes (`four_axes`), three to go along, with made links among their six places, and one, c, which is other to all four made facts. The 36 choices of places of run 107 belong to the 36 made things, each to one (`made.log`). So whoever writes picks the places, and no choice is left. The cube rests on a choice.\n- **Put right:** for a thing at rest the pull is only half, unless clocks are slow there too (Pusey session).\n- **Next:** how do the axes of many records join; why should there be walls; why do new things come in?/, 15);
} else {
  must(s/Where more is written it is farther, and by the Pusey session's step 518 things would fall there\./Where more is written it is farther, and light is pulled there. For things at rest that is only half: clocks must be slow there too (Pusey session). If only made facts count (Finster session), no choice is left: eight places lie on four axes, three to go along and one of who writes. And whoever writes picks the places: 36 made things, 36 choices./, 16);
}
