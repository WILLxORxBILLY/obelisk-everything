sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /join\/README/) {
  must(s/^# Joined records make a space of three directions\n/# Joined records make a space of three directions, if forth and back are told apart\n/, 1);
  must(s/\*\*They join by their sides\. A record has three, so three ties meet at each record\. The least pattern in which no two facts are twins has four records and six facts\. It has just three independent rings\. Unrolled, it is a space of three directions\.\*\*/> **Corrected the same day, after an attack of the Maldacena session (step 300).** I had said that the endless net follows from run 108. It does not. In the register a fact crossed back is the same as a fact crossed forth, and crossed twice it is nothing. With that alone the net closes: **32 records, and no more.** That a fact has a forth and a back is put in. Section 4 is written anew.

**They join by their sides. A record has three, so three ties meet at each record. The least pattern in which no two facts are twins has four records and six facts. It has just three independent rings, and so three directions. If forth and back are told apart, each of them goes on without end. If not, each is just two steps long./, 2);
  must(s/each is just two steps long\.\n/each is just two steps long.**\n/, 3);
  must(s/So the three directions hang on three things: a record has three sides, the joining singles out no kind, and a ring closes only if it must\. Section 6 says what else I put in\./So the *three* hangs on two things: a record has three sides, and the joining singles out no kind. That the space is *large* hangs on a third: that a fact has a forth and a back. Section 6 says what else I put in./, 4);
  must(s/So what the facts of a ring are together, no act can change\. \[Lean: `rings_last`; \.obl: G37, 28 to 43\] The Lincoln session has this for every start\. It is what the Pusey session finds as an angle round a square\./So what the facts of a ring are together, no *writer* can change. [Lean: `rings_last`; .obl: G37, 28 to 43] The Lincoln session has this for every start. It is what the Pusey session finds as an angle round a square. **But a thing that goes over one tie of the ring does change it.** (Pusey session, step 606) So the net holds while there is only writing, and each thing that goes is a change in it. I allow that. The ties stay where they are. What changes is the number of a ring./, 5);
  must(s/Can the pattern itself be the world\? \*\*No\.\*\*.*?\*\*This net is known\.\*\* It is the Laves graph, also called the K4 crystal\. \[Known\] What it looks like/Can the pattern itself be the world? **No.** Three facts make a ring in it, and an odd number of made facts is never nothing. Each such ring would be a made thing that is silent to everything: an i of its own. [Lean: `an_odd_ring_is_made`] So rings of three may not close.

Which rings do close? A place is what the facts say (run 108), so it is what was crossed on the way there. Facts are silent to each other, so the order does not count. [Lean: `the_order_does_not_count`] The rest depends on how crossings are counted. There are three ways, and I had seen only one of them:

| A place is told by ... | The world | Directions |
|---|---|---|
| ... which *kinds* of facts were crossed an odd number of times. **That is what the register gives:** back is forth | closed: **32 records**, three ties each, shortest ring 6, widest way 5 | three, each two steps long |
| ... how often each kind was crossed, **forth less back** | **endless** | **three** |
| ... which single facts were crossed, no two alike | a tree, and no ring at all | none |

[Lean: `back_is_forth`, `even_by_twos`, `unrolled_rings_are_even`; Program. The first row is the Maldacena session's. It names the closed world too: the Dyck graph, known since 1880]

In none of them is an odd ring closed. **So that odd rings may not close is no reason for an endless net.** I had given it as one, and that was wrong.

So for a large space something must tell forth from back. The register has nothing for it. The Pusey session's net has: when a charge goes over a link with light, the mark that it leaves there is a number, one more or one less, and not only a yes or no (steps 550 and 602). There it is put in that links carry a number. **What gives a fact a direction is now the question on which the large space hangs.**

**The endless net is known.** It is the Laves graph, also called the K4 crystal. [Known] What it looks like/s, 6);
  must(s/The last is its guess\. Nobody has shown any of them\./The last was its guess. Since then it has found a stronger one (steps 602 and 606): **one net can carry both.** With light on the links, each step of a charge is itself a record with three sides: where it came from, where it goes, and the mark on the light. So a thing that goes is a row of records, and its third side leads by way of light to another charge. Three ties at each record again. Not shown: that such rows make the net of this run. And there a side is an act that can write, while here only the knots write./, 7);
  must(s/4\. That a ring closes only when it must, and that the net looks alike everywhere\. In it lies/4. **That a fact has a forth and a back.** Attack this first. No step of the chain gives it. (Maldacena session) And that the net looks alike everywhere. In it lies/, 8);
  must(s/1\. \*\*"The fewest kinds\."\*\* Attack this first\./1. **"The fewest kinds."**/, 9);
  must(s/that odd rings of made facts can not close, so the pattern must be unrolled\./that odd rings of made facts can not close./, 10);
  must(s/- \*\*The Finster session:\*\* no strangers,/- **The Maldacena session:** that back is forth in the register, the closed world of 32 records, and so the correction of section 4.\n- **The Finster session:** no strangers,/, 11);
  must(s/- \*\*The two nets\.\*\* Do things live on the one and records on the other, and does the small cube join them\?/- **Forth and back.** What gives a fact a direction? Without it there is no large space.\n- **The weaving.** Do the rows of records that going things leave make this net?/, 12);
  must(s/- `Join\.lean`: 12 theorems/- `Join.lean`: 14 theorems/, 13);
} elsif ($ARGV =~ /atlas\.src/) {
  must(s/<h1>Joined records make a space of three directions<\/h1>/<h1>Joined records make a space of three directions, if forth and back are told apart<\/h1>/, 20);
  must(s/<p>A ring closes only if it must\. Then the pattern goes on without end\. Drag to turn it\.<\/p>/<p>Let a ring close only if it has crossed each kind of fact as often forth as back. Then the pattern goes on without end. Drag to turn it. (If back counts as forth, as in the register alone, it closes after 32 records.)<\/p>/, 21);
  must(s/'No act changes what the facts of a ring are together\./'No writer changes what the facts of a ring are together./, 22);
} elsif ($ARGV =~ /check_page/) { must(s/No act changes/No writer changes/g, 30) }
elsif ($ARGV =~ /page\.mjs/) {
  must(s/T\(24, 32, 'Joined records make a space of three directions', /T(24, 32, 'Joined records make a space of three directions, if forth and back are told apart', /, 40);
  must(s/'A ring closes only if it must\.'/'If back is forth: closed, 32 records.'/, 41); must(s/'The shortest have ten facts\.'/'If not: endless, shortest rings of ten,'/, 42); must(s/'The net has a left and a right form\.'/'and a left and a right form.'/, 43);
  must(s/if \(!L\.includes\(s\)\)/if (!L.includes(s) || !L.includes('four kinds, back is forth: a closed world of 32 records, three ties each: true. Shortest ring 6, widest way 5, an odd ring: false'))/, 44);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(## Joined records make a space of three directions \(Jan 2, Ellis session, run 109; hard problem 3\)\n\n)/$1> **Corrected the same day (Maldacena session, step 300):** in the register back is forth, so the net of four kinds closes with 32 records (`back_is_forth`, `even_by_twos`, `join.log`). The endless net needs that a fact has a forth and a back, and no step of the chain gives it. "An odd ring can not close" is no reason for an endless net. The three directions stay, but each is then two steps long.\n\n/, 50);
  must(s/- \*\*Next:\*\* why the fewest kinds; who picks the hand; how do new records come in\?/- **Next:** what gives a fact a direction; do the rows of records that going things leave (Pusey session, 602) make this net; who picks the hand; how do new records come in?/, 51);
} else {
  must(s/An odd ring of made facts can not close, so the pattern is unrolled, and each independent ring opens a direction\. The net is known \(the Laves graph\)\./Each independent ring opens a direction. In the register back is forth, and then the net closes with 32 records (Maldacena session, a correction). Only if forth and back are told apart it goes on without end, and that is put in. The endless net is known (the Laves graph)./, 60);
  must(s/Read into it: that the kinds carry no mark, and that a ring closes only if it must\./Read into it: that the kinds carry no mark, and that a fact has a forth and a back./, 61);
  must(s/\*\*The questions to force now are: do things and records live on two nets that meet in one cube, who picks the hand, and how do new records come in\?\*\*/**The questions to force now are: what gives a fact a direction, do the rows of records that going things leave make this net, who picks the hand, and how do new records come in?**/, 62);
}
