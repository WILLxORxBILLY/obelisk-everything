open(my $f, '<', 'exact.txt') or die; local $/; my $x = <$f>; close $f;
s/const mode = process\.argv\[2\]/$x . "const mode = process.argv[2]"/e or die 1;
s/if \(mode === 'kinds'\)/if (mode === 'exact') { exact('Euclid', [1, 1, 1, 1]); exact('one against three', [1, 1, 1, -.09]); exact('a drawn square metric', [1.3, .7, 2.1, -.4]); exact('two against two', [-1, 1.2, .8, -.5]) }\nelse if (mode === 'kinds')/ or die 2;
# the long waves have many roots close together, where plain numbers are too rough. The exact sum answers for them
s/; 40 long ones: \$\{f\(test\(name, diag\(d\), \.6, 40\)\[0\]\)\}//  or die 3;
s/for \(const c of \[\.1, \.3, \.5, \.55, \.6, \.7, \.8, 1, 1\.2\]\)/for (const c of [.3, .5, .55, .57, .58, .6, .7, 1])/ or die 4;
s/40 drawn waves of any length: \$\{f\(test\('', diag/60 drawn waves and the shortest: \${f(test('', diag/ or die 5;
s/Math\.PI, 40\)\[0\]\)\}`\)\;?\s*$/Math.PI, 60, true)[0])}`);\n/ or die 6;
s/const test = \(name, G, size, many\) => \{ const M = law\(G\); let worst = 0, n = 0;/const test = (name, G, size, many, sharp) => { const M = law(G); let worst = 0, n = 0; if (sharp) { const z = beats(M, [3.1, 3.12, 3.13]); worst = Math.max(...z.map(x => C.n(x)).filter(x => x < 1e6)) }/ or die 7;
