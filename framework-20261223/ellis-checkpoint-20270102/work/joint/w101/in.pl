s/let open = 0, seen = 0; for/let open = 0, seen = 0; const id0 = 0; for/ or die 1;
s/C\.push\(mean\(sizes\(w\.chains\(\)\)\)\); for \(let k = 0; k < 16; k\+\+\) \{ const g = w\.near\(Math\.floor\(w\.rnd\(\) \* N\)\); seen\+\+; if \(g\) \{ open\+\+; H\.push\(g\.length\) \} \}/const ch = w.chains(); C.push(mean(sizes(ch))); for (let k = 0; k < 16; k++) { const c = Math.floor(w.rnd() * N), g = w.near(c); seen++; if (g) { open++; H.push(g.length); all += g.length; inside += g.filter(d => ch[d] === ch[c]).length } }/ or die 2;
s/const out = \[\]; for \(const N of \[16, 32, 64, 128\]\) \{ const w = new World\(N, rng\(Math/const out = []; let all = 0, inside = 0; for (const N of [16, 32, 64, 128]) { const w = new World(N, rng(Math/ or die 3;
s/open cell: \$\{out\.join\('; '\)\}`/open cell: \${out.join('; ')}. Near ones joined by a chain: \${inside} of \${all}`/ or die 4;
s/ const id0 = 0;//;
