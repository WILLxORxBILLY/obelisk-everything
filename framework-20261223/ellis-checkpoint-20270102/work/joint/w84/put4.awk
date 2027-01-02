/^end Reader/ { while ((getline l < f) > 0) print l }
{ print }
/^#print axioms Reader.orders_free/ { print "#print axioms Reader.at_most_copies"; print "#print axioms Reader.copies_give" }
