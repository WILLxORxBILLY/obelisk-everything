sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /join\/README/) {
  must(s/\*\*So "every pair or none" picks the flat world with its before and after, and not ours\.\*\* And my own doubt/**But one can not have both, the reason for four kinds and this reading.** (Finster session) In the weave a knot has ties of *two sorts*: two along its own place, to before and after, and one over a link. So of the six pairs of kinds four are of the one sort and two of the other. Who tells the sorts apart has singled something out, and then "every pair or none" does not hold.

| | All ties alike | Ties of two sorts |
|---|---|---|
| Kinds | four, forced | 2d, with d directions of places. d is free |
| Directions | three, all alike. **None of them is time** | d of places and one of before and after |
| Three of places and one of time | no | **allowed, and not forced** |

**So "two of space and one of time" is forced by neither.** It is what this net *can* be. And my own doubt/, 1);
  must(s/\*\*So my own earlier runs speak for the first reading\.\*\* With finite room facts must be written over, and then the second is possible\./**So my own earlier runs speak for the first reading.** But then the ties are of two sorts, and nothing forces four kinds. With finite room facts must be written over, and then the second is possible. **Where to press** (Finster session): can a law tell before from after at all? If nothing compares differently with the two sorts of ties, they are alike./, 2);
  must(s/- \*\*Six kinds\.\*\* Places in three directions have six kinds of knots, three against three\. What would pick that, and not four\?/- **Before and after.** Can a law tell them apart? If so, ties are of two sorts, and the number of directions of places is free. Then what makes it three?/, 3);
  must(s/# Joined records make a net of three directions, and these may be two of space and one of time\n/# Joined records make a net of three directions, and what these are is open\n/, 4);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(Places in three directions with their moments are six kinds of knots, three against three, and four directions\.\n>\n)/$1> **And not both at once (Finster session):** if all ties are alike, there are four kinds, and none of the three directions is time. If ties along a place and ties over a link are told apart, nothing forces four kinds, and d directions of places give 2d kinds and d + 1 directions, with d free. So "two and one" is forced by neither.\n>\n/, 10);
} else {
  must(s/So the run does not show why space has three directions\./So the run does not show why space has three directions. And if before and after are told apart from the other ties, nothing forces four kinds, and the number of directions of places is free (Finster session)./, 20);
  must(s/\*\*Joined records make a net of three directions, and these may be two of space and one of time \(109/**Joined records make a net of three directions, and what these are is open (109/, 21);
  must(s/what would pick six kinds and not four, who picks/can a law tell before from after, and if so, what makes the directions of places three; who picks/, 22);
}
