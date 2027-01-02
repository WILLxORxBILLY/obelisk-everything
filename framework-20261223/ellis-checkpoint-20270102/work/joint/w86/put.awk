/^end Grain/ { while ((getline l < f) > 0) print l }
{ print }
/^#print axioms Grain.above_the_grain/ { print "#print axioms Grain.shortest_has_most"; print "#print axioms Grain.small_again" }
