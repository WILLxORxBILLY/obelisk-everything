BEGIN { local $/; open my $f, '<', 'own.txt' or die; $r = <$f> }
s/end Keep\n/$r/ or die 1;
$_ .= "#print axioms Keep.own_three_cells\n";
