sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /share\/README/) {
  must(s/As long as nobody has read the answer, only "they agree" is sure\. \[Mine\]/As long as nobody has read the answer, only "they agree" is sure. [Mine]\n\n**And nothing tells the thing from its record.** Take any made thing v that is other to both, a way across. Let v act, and then h + r + v. Now the thing is where its record was, and the record where the thing was. What is kept stays, "they agree" stays, and so does all that is silent to v and to h + r. This holds in any world. [Lean: `change_places`; Program: 3,240 of 3,240 in the least world] Such a v lies in the record's own three cells, so nothing outside them is touched. [Mine, by run 97] Of the three only "they agree" stays where it is. So of the three times it is the one that needs no name. (Found by the Finster session, asked as a test by the Lincoln session.) Which of the two was written first is a fact of how they were made, and nobody reads that. (Run 92)/, 1);
  must(s/`Shared\.lean`: 9 theorems/`Shared.lean`: 10 theorems/, 2);
  must(s/- \*\*The Finster session:\*\* the attack in section 1, `one_ray` and `leads_out`; three times for one record\./- **The Finster session:** the attack in section 1, `one_ray` and `leads_out`; three times for one record, and that exchange picks one./, 3);
} elsif ($ARGV =~ /corner\/README/) {
  must(s/And if thing and record may change places, only "they agree" stays \(Finster\)\./And two acts make thing and record change places, in any world. Only "they agree" stays (Finster; Lean: `Shared.change_places`, run 99)./, 4);
  must(s/- \*\*That thing and record may change places\.\*\* One of them was written first\.\n//, 5);
} elsif ($ARGV =~ /SHARED/) {
  must(s/As long as the answer is not read, only "they agree" is sure \(run 99\)\./As long as the answer is not read, only "they agree" is sure. And two acts make thing and record change places in any world, and keep "they agree" (`Shared.change_places`, run 99; asked by the Lincoln session)./, 6);
}
