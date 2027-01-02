BEGIN { local $/; open my $f, '<', 'six.txt' or die; $r = <$f>; chomp $r }
s/\/-- next to each other, in a net/$r/ or die 1;
$_ .= "#print axioms Answer.told_alone\n#print axioms Answer.six\n";
