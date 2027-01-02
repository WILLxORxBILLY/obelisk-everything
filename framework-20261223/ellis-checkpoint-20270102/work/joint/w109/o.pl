sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /join\/README/) {
  must(s/^# Joined records make a space of three directions, if forth and back are told apart\n/# Joined records make a net of three directions, and these may be two of space and one of time\n/, 1);
  must(s/(> \*\*Corrected the same day, after an attack of the Maldacena session \(step 300\)\.\*\*)/> **Corrected twice the same day. The second time by the Pusey session (step 614), and it changes what this run means.** I had called the net a *space*. But the very same net, knot for knot, is a **flat net of squares with its moments**: two directions of places, and one of before and after. From the net alone nobody can tell. **So this run does not show why space has three directions.** What it does show is in section 5b: places in three directions, with their moments, are the pattern of *six* kinds. It has four directions.\n>\n$1/, 2);
  must(s/It has just three independent rings, and so three directions\./It has just three independent rings, and so the net has three directions./, 3);
  must(s/\| Kinds of records \| Patterns \| Facts \| Directions \|\n\|---\|---\|---\|---\|\n\| 2 \| none without twins \| \| \|\n\| \*\*4\*\* \| \*\*1\*\* \| \*\*6\*\* \| \*\*3\*\* \|\n\| 6 \| 2 \| 9 \| 4 \|\n\| 8 \| 5 \| 12 \| 5 \|/| Kinds of records | Patterns | Facts | Directions | The same net as ... (Pusey session) |\n|---|---|---|---|---|\n| 2 | none without twins | | (2) | places in a row, and their moments |\n| **4** | **1** | **6** | **3** | **places in a flat net, and their moments** |\n| 6 | 2 | 9 | 4 | for one of the two: places in *three* directions, and their moments |\n| 8 | 5 | 12 | 5 | |/, 4);
  must(s/## 5b\. A moment, or a history\?\n\n\*Added the same day\.\*/## 5b. What the three directions are\n\n*Added the same day, and then changed.*/, 5);
  must(s/\*\*The Finster session has a way out, and I take it: this net is not a history\. It is one moment\.\*\*/**The Pusey session has found the history that makes just this net** (step 614). Take places in a flat net of squares. Two links that meet at a place are other, so they can not act at once. So they take turns: forth along the one direction, forth along the other, back along the one, back along the other. Let a knot be *a place at one of its moments*. It has three ties: to itself a moment before, to itself a moment after, and over the link that acts just then. These knots are of four kinds, each joined to each other one. **It is the net of this run, knot for knot.** I have counted it again: the same number of records at each distance up to twelve. [Program]

| Places in ... | Kinds of knots | Directions of the net |
|---|---|---|
| a row | 2 | 2 |
| a flat net | 4, each with each | 3 |
| **three directions** | **6, three against three** | **4** |

**So "every pair or none" picks the flat world with its before and after, and not ours.** And my own doubt, that six kinds give four directions, has a meaning now: three of places, and one of before and after. Why there are three directions of places is open again. What is put in there is the net of places, and the order in which the links take turns.

**The Finster session reads the net in another way: it is no history, but one moment.** I had taken that as a way out. Now I leave it open, since the same net has both readings./, 6);
  must(s/\*\*What it rests on:\*\* that \*all\* facts/**What that reading rests on:** that *all* facts/, 7);
  must(s/- That our space is this net\. It is the least net of joined records, and no more\.\n/- **That space has three directions.** See section 5b. This is the least net of joined records, and no more.\n/, 8);
  must(s/- \*\*The Lincoln session:\*\* every pair or none; rings last\. \*\*The Pusey session:\*\* all of section 5a;/- **The Lincoln session:** every pair or none; rings last. **The Pusey session:** all of section 5a, and the net as places and moments (5b), which takes back what I had claimed for space;/, 9);
  must(s/- \*\*The weaving\.\*\* Do the steps of many going things, cut at one moment, make this net\?\n/- **Six kinds.** Places in three directions have six kinds of knots, three against three. What would pick that, and not four?\n/, 10);
  must(s/Here the shape is not given from above\. It comes from how many sides a record has\./Here the shape is not given from above. It comes from how many sides a record has. And space and time come out of one net, as Ellis, too, has them grow together./, 11);
  must(s/The framework session has unrolled all patterns again by a program of its own\./The framework session has unrolled all patterns again, and the Pusey session's weaves too, by programs of its own./, 12);
} elsif ($ARGV =~ /atlas\.src/) {
  must(s/<title>.*?<\/title>/<title>Joined records make a net of three directions<\/title>/, 20);
  must(s/<h1>.*?<\/h1>/<h1>Joined records make a net of three directions<\/h1>/, 21);
  must(s/(<div class="wide"><table id="t"><\/table><\/div>)/$1<p>What are these directions? They need not all be of space. The Pusey session has shown that the net of four kinds is the same as <b>a flat net of places with its moments<\/b>: two directions of places, and one of before and after. Places in three directions, with their moments, have six kinds of knots and four directions.<\/p>/, 22);
} elsif ($ARGV =~ /page\.mjs/) {
  must(s/'Joined records make a space of three directions, if forth and back are told apart'/'Joined records make a net of three directions'/, 30);
  must(s/T\(486, 290, 'If back is forth: closed, 32 records\.', \{ size: 12 \}\) \+ T\(486, 308, 'If not: endless, shortest rings of ten,', \{ size: 12 \}\) \+ T\(486, 326, 'and a left and a right form\.', \{ size: 12 \}\)/T(486, 290, 'The same net: places in a flat net,', { size: 12 }) + T(486, 308, 'with their moments. So two of space', { size: 12 }) + T(486, 326, 'and one of time (Pusey session).', { size: 12 })/, 31);
  must(s/'A record has three sides\. Each side is a fact that it has in common with one other record\.'/'A record has three sides. Each is a fact that it has in common with one other record.'/, 32);
  must(s/(\|\| !L\.includes\('four kinds, back is forth)/|| !L.includes('The same as the net of four kinds: true') $1/, 33);
} elsif ($ARGV =~ /SHARED/) {
  must(s/## Joined records make a space of three directions \(Jan 2, Ellis session, run 109; hard problem 3\)\n\n/## Joined records make a net of three directions (Jan 2, Ellis session, run 109; hard problem 3)\n\n> **Corrected again (Pusey session, step 614): the net is no space by itself.** The very same net is a flat net of squares with its moments: two directions of places, and one of before and after. So this run does not show why space has three directions. Places in three directions with their moments are six kinds of knots, three against three, and four directions.\n>\n/, 40);
  must(s/The Finster session's way out is taken: the net is what is sure at once/The Finster session reads the net as one moment, and that is left open: the net is what is sure at once/, 41);
} else {
  must(s/\*\*Joined records make a space of three directions \(109, `closure\/join\/README\.md`\)\.\*\*/**Joined records make a net of three directions, and these may be two of space and one of time (109, `closure\/join\/README.md`).**/, 50);
  must(s/The net is one moment and not a history: all its facts are sure at once, and time is the row of writings \(Finster session\)\./The very same net is a flat net of places with its moments (Pusey session, step 614). So the run does not show why space has three directions. Places in three directions with their moments are six kinds, three against three, and four directions. The Finster session reads the net as one moment, and that is open./, 51);
  must(s/do the rows of records that going things leave make this net, who picks/what would pick six kinds and not four, who picks/, 52);
}
