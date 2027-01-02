open(my $f, '<', 'exact2.txt') or die; my $x; { local $/; $x = <$f>; } close $f;
s/\/\/ the exact beat\. Guess:.*?(?=const mode = process)/$x/s or die 1;
s/exact\('Euclid', \[1, 1, 1, 1\]\); exact\('one against three', \[1, 1, 1, -\.09\]\); exact\('a drawn square metric', \[1\.3, \.7, 2\.1, -\.4\]\); exact\('two against two', \[-1, 1\.2, \.8, -\.5\]\)/exact('all alike', [1, 1, 1, 1]); exact('one against three', [100, 100, 100, -9]); exact('one against three, drawn', [13, 7, 21, -4]); exact('two against two', [-10, 12, 8, -5])/ or die 2;
