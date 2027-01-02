sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /join\/README/) {
  must(s/(\*\*Where to press\*\* \(Finster session\): can a law tell before from after at all\? If nothing compares differently with the two sorts of ties, they are alike\.)/**Can a law tell the two sorts of ties apart?** The Lincoln session says yes, since they are not of one kind: the one is an act, and the other a fact. A law then tells *across* from *along*, but not which way is before. So in the weave ties are of two sorts, and nothing forces four kinds there.

### Two nets, two jobs

*This is where it stands at the end of the day. The name and the proposal are the Finster session's.*

The Pusey session has found a record that one place keeps by itself (step 618). In a net of places with straight ways its three sides go straight through the place, one along each direction. So it needs three directions at least. But **two such records that stand at one moment share no fact.** A fact "straight through" belongs to two places, and these have just one middle. So the ties of this run, which are facts that two records share, can not lie within one moment there.

| | The net of places | The net of records (this run) |
|---|---|---|
| What it does | it stands, and is written over | it is the history of what was written there |
| Its directions | of space. Three is the least in which a place can keep a record by itself (Pusey session) | those of the places, and time |
| On a flat net of places | | four kinds, three directions: **two and one** |
| On places with three directions | | six kinds, three against three: **three and one** |

**Then nothing is wrong with "two and one". It is the history on a flat net.** And the question "why three directions of space" belongs to the net of places, and not to this run.

**How many places can keep a record at once? One in six.** Records at places just two steps apart get in each other's way, and no others. [Program: 10 for each side, in three directions] So of two places that keep a record at one moment, either they are neighbours, or they are three steps apart or more. A pair of neighbours then needs twelve places for itself. This is the most, and it is reached: number each place by x + 3y + 5z and count in twelves. All places with 0 and 1 can keep a record at once. [Program; the bound by hand, by the framework session too]

What is open is the first column: why do places form a net with straight ways at all?/, 1);
  must(s/- \*\*Before and after\.\*\* Can a law tell them apart\? If so, ties are of two sorts, and the number of directions of places is free\. Then what makes it three\?/- **The places.** Why do they form a net with straight ways? And why should a place keep its record by itself?/, 2);
  must(s/- \*\*The Finster session:\*\* the question whether/- **The Finster session:** two nets with two jobs, and that records at one moment share no fact (5b); the question whether/, 3);
  must(s/all of section 5a, and the net as places and moments \(5b\)/all of section 5a, the record at one place, and the net as places and moments (5b)/, 4);
  must(s/# Joined records make a net of three directions, and what these are is open\n/# Joined records make a net: the history of what was written at places\n/, 5);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(So "two and one" is forced by neither\.\n>\n)/$1> **Two nets, two jobs (Finster session's proposal, taken):** the net of places stands and is written over, and its directions are of space. The net of records is the history of what was written there, with the directions of the places and time. On a flat net that is two and one, and on places with three directions it is six kinds, three against three, and three and one. Records that stand at one moment share no fact, and at most one place in six can keep one at once. That is reached (x + 3y + 5z counted in twelves, places with 0 and 1). Why three directions of space belongs to the net of places (Pusey session, 618 and 622).\n>\n/, 10);
} else {
  must(s/\*\*Joined records make a net of three directions, and what these are is open \(109/**Joined records make a net: the history of what was written at places (109/, 20);
  must(s/(and runs 103 and 104 speak for kept \(Finster session's question\)\.)/$1 Where it stands: two nets with two jobs (Finster session). The net of places stands and is written over. The net of records is the history there, with the directions of the places and time. So why space has three directions belongs to the net of places, where a place can keep a record by itself only with three or more (Pusey session, 618), and weak light can hold things only with three or fewer (622). At most one place in six can keep a record at once, and that is reached./, 21);
  must(s/can a law tell before from after, and if so, what makes the directions of places three; who picks/why do places form a net with straight ways, and why should a place keep its record by itself; who picks/, 22);
}
