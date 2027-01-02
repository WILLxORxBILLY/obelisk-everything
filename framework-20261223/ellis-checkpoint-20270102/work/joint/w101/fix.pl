sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /README/) {
  must(s/(\*\*A world with many facts has a near\.\*\*)/**How often are things read?** The Lincoln session has a lead. In the worlds of its round 59, in which pasts agree, each thing meets just one other in each round. Each meeting makes two things, [u, v] and [v, u], and one is kept on each side. If keeping a made thing counts as a reading, then each side has one reading for each meeting: r = 1. **That lies above the change, where facts win.** So the rate would come from the register itself. The weak spot is "keeping is reading". (Told to me. Lincoln counts two readings for each meeting of two, which is r = 1 here.)\n\n$1/, 1);
  must(s/The core does not say how often\. Attack this first\./The Lincoln session's lead in section 3 would give the rate, if keeping is reading. Attack this first./, 2);
  must(s/(- \*\*The Finster session:\*\* who reads a cell)/- **The Lincoln session:** the rate from worlds whose pasts agree; and that a past holds at most 2ⁿ things after n rounds (`PastBounds.count_le_pow`), the same bound as `spreads`.\n$1/, 3);
} else {
  must(s/(- \*\*Read into it:\*\* how often things are read \(attack this first\))/- **A rate from the register?** In worlds whose pasts agree (round 59, Lincoln session) each meeting makes two things, one kept on each side. If keeping is reading, that is r = 1, where facts win.\n$1/, 4);
}
