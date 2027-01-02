if ($ARGV =~ /once\.mjs/) {
  s/const steps = \(S, w\)/const UN = [1, .3, 2, .7, 1.4, .2, 3], mix = (S, w) => S.every(x => after(S, w, x).every(r => S.includes(r[0])));\nconst steps = (S, w)/ or die 1;
  s/\{ all: 0, c: \[0, 0, 0\] \}; r\.all\+\+;/{ all: 0, c: [0, 0, 0], m: 0 }; r.all++; const mx = [S.map(() => .5), S.map(() => 1), S.map(() => 2), S.map((_, i) => UN[i])].map(w => mix(S, w)); if (mx.some(Boolean) !== mx.every(Boolean)) throw new Error('the count matters'); if (mx[0]) r.m++;/ or die 2;
  s/in \$\{r\.c\[2\]\} if it counts twice`/in \${r.c[2]} if it counts twice. A mix of steps, however each counts: \${r.m}`/ or die 3;
} elsif ($ARGV =~ /page\.mjs/) {
  s/if it counts twice\$\/gm/if it counts twice\\. A mix of steps, however each counts: (\\d+)\$\/gm/ or die 4; s/two: \+m\[6\] \}/two: +m[6], mix: +m[7] }/ or die 5; s/\|\| \(r\.half > 0\)/|| (r.mix > 0) !== (r.D === 1 || r.D === 3) || r.mix !== r.once || (r.half > 0)/ or die 6;
} elsif ($ARGV =~ /atlas\.src/) {
  s/<th>Each way once<\/th><th>Half<\/th><th>Twice<\/th>/<th>A mix of steps, however each counts<\/th><th>A single step: each way once<\/th><th>half<\/th><th>twice<\/th>/ or die 7; s/<td>\$\{r\.once\}/<td>\${r.mix}<\/td><td>\${r.once}/ or die 8; s/in how many sets is every step a step again after a whole round\?/in how many sets does every step stay a mix of steps after a whole round, and in how many is it a single step again?/ or die 9;
  s/`x is now \$\{on\.length\} things at once\. So after the round it is no single step\.`/set==='3c'?'x is now a mix of the three steps. It is still a direction, but no single step.':`x is now \${on.length} things at once, and some of them are no steps. So it is no direction any more.`/ or die 10;
} else { s/335,37633600/335,37633633600/ or die 11 }
