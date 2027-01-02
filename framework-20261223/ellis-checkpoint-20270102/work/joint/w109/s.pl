sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /join\/README/) {
  must(s/In a net of places with straight ways its three sides go straight through the place, one along each direction\. So it needs three directions at least\. But/In a net of places with straight ways its three sides go straight through the place. So it needs six different neighbours. But/, 1);
  must(s/\| Its directions \| of space\. Three is the least in which a place can keep a record by itself \(Pusey session\) \| those of the places, and time \|/| Its directions | of space (why three: below) | those of the places, and time |/, 2);
  must(s/What is open is the first column: why do places form a net with straight ways at all\?/### Why three directions of space? Where the others stand

*None of this is mine. I give it as it was passed on to me, each step checked again by the framework session, to say what this run does not show.*

- **Straight ways** (Pusey session, 630). On the net with six links, what goes round a corner cancels, and what goes straight on is left.
- **Six neighbours do not need three directions** (Finster session). A flat net of triangles has them too. So "a place keeps a record by itself" does not give three, as I had written here before. The triangles fall for another reason: a ring with an odd number of steps would tell forth from back, and these are names.
- **Three from below** (Pusey session, 642). A charge can be alone only if its light gets out through every box round it. With one or two open directions that costs without end, with three it does not. A direction that is rolled up does not help.
- **Three from above** (Pusey session, 634 and 622). Each open direction more costs ways to go. And with four or more, weak light holds nothing together.

The Finster session calls it the first ground that gives three from both sides, and that it can not break in its own terms. **It rests on two things that are put in:** that a charge can be alone, and that a world weighs as its ways. Why must a charge be able to be alone? That is open./, 3);
  must(s/- \*\*The places\.\*\* Why do they form a net with straight ways\? And why should a place keep its record by itself\?/- **The lone charge.** Why must a charge be able to be alone? The three directions of space hang on it (5b)./, 4);
} elsif ($ARGV =~ /SHARED/) {
  must(s/Why three directions of space belongs to the net of places \(Pusey session, 618 and 622\)\./Why three directions of space belongs to the net of places. There it stands so: a place that keeps a record by itself needs six neighbours, and not three directions (Finster session, against 618); a charge can be alone only with three open directions or more (Pusey session, 642), and each more costs ways (634). Put in: that a charge can be alone, and that a world weighs as its ways./, 10);
} else {
  must(s/So why space has three directions belongs to the net of places, where a place can keep a record by itself only with three or more \(Pusey session, 618\), and weak light can hold things only with three or fewer \(622\)\./So why space has three directions belongs to the net of places. There a charge can be alone only with three open directions or more (Pusey session, 642), and each more costs ways to go (634). Put in: that a charge can be alone, and that a world weighs as its ways./, 20);
  must(s/why do places form a net with straight ways, and why should a place keep its record by itself; who picks/why must a charge be able to be alone; who picks/, 21);
}
