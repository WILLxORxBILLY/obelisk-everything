/^end Reader/ { while ((getline l < f) > 0) print l }
{ print }
/^#print axioms Reader.acts_once_are_ways/ { print "#print axioms Reader.orders_free" }
