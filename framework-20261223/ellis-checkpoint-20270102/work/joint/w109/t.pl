sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /join\/README/) {
  must(s/- \*\*Three from above\*\* \(Pusey session, 634 and 622\)\. Each open direction more costs ways to go\. And with four or more, weak light holds nothing together\.\n\nThe Finster session calls it the first ground that gives three from both sides, and that it can not break in its own terms\. \*\*It rests on two things that are put in:\*\* that a charge can be alone, and that a world weighs as its ways\. Why must a charge be able to be alone\? That is open\./- **Three from above** (Pusey session, 622). With four directions or more, weak light holds no charge to another.

The Pusey session has taken back a second reason from above, that each more direction costs ways to go (step 646). With three links and three partners at each place a fourth costs next to nothing. And by the count of ways its own net is not the best one: a flat net of triangles has more, and so has the net of this run with partners. So what picks the net with six links is open again.

**So "three" rests on two demands, and both are on charges: one can be alone, and two can be held by weak light.** Both are put in. Why must it be so? That is open./, 1);
} elsif ($ARGV =~ /SHARED/) {
  must(s/a charge can be alone only with three open directions or more \(Pusey session, 642\), and each more costs ways \(634\)\. Put in: that a charge can be alone, and that a world weighs as its ways\./a charge can be alone only with three open directions or more (Pusey session, 642), and weak light holds two together only with three or fewer (622). The count of ways is no ground for "not more than three" and does not pick the net with six links (646). Put in: that a charge can be alone, and that weak light can hold two./, 10);
} else {
  must(s/There a charge can be alone only with three open directions or more \(Pusey session, 642\), and each more costs ways to go \(634\)\. Put in: that a charge can be alone, and that a world weighs as its ways\./There a charge can be alone only with three open directions or more (Pusey session, 642), and weak light can hold two together only with three or fewer (622). Put in: both demands./, 20);
}
