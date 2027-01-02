open(my $f, '<', 'tilt.txt') or die; my $x; { local $/; $x = <$f>; } close $f;
s/const mode = process\.argv\[2\]/$x . "const mode = process.argv[2]"/e or die 1;
s/if \(mode === 'five'\)/if (mode === 'tilt') for (const K of [1, 2]) { tilt(K, [1, 0, 0], 'a face axis'); tilt(K, [1, 1, 0], 'between two'); tilt(K, [1, 2, 3], '(1, 2, 3)'); tilt(K, [-1, 2, 3], '(-1, 2, 3)'); tilt(K, [1, 1, 1], 'a step of the grid') }\nelse if (mode === 'five')/ or die 2;
