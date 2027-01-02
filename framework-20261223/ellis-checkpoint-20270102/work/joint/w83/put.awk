/^\/-- \*\*5\. So counts of ring signs/ { while ((getline l < f) > 0) print l }
{ print }
/^#print axioms Rings.closed_is_plus/ { print "#print axioms Rings.not_alone" }
