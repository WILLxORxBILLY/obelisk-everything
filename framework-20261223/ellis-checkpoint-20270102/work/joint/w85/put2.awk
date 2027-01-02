/^end row/ { while ((getline l < f) > 0) print l }
{ print }
/^#print axioms Place.two_ends/ { print "#print axioms Place.ends_and_way"; print "#print axioms Place.far" }
