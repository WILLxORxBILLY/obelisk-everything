# run 93: replay from that of run 92; count against step 26b; notes in run 92, shared ledger, short list; chosen by name of the file
if ($ARGV =~ /goes\.mjs/) {
  s/(reps = \[\.\.\.next\.values\(\)\]; const c = new Map\(\);)/$1 let agree = 0;/ or die 1;
  s/const r = told\(A\), M = new Set/const r = told(A), L = made(A), S = L.map(x => answer(A, x)), sil = (i, j) => !par(L[i] & S[j]), loose = L.some((_, i) => L.some((_, j) => sil(i, j) && L.some((_, k) => sil(j, k) && !sil(i, k)))), M = new Set/ or die 2;
  s/c\.set\(k, \(c\.get\(k\) \|\| 0\) \+ 1\) \}/c.set(k, (c.get(k) || 0) + 1); agree += loose === r.goes }/ or die 3;
  s/\.join\(' \| '\)\}`\) \} \}\s*$/.join(' | ')}. In two goes it is as step 26b says (silence does not pass on) in \${agree} of \${reps.length}`) } }\n/ or die 4;
} elsif ($ARGV =~ /minus\/README/) {
  s/\[Program: `rounds\.log`, ten worlds\]/[Program: `rounds.log`, in each of the six worlds with rounds]/ or die 5;
  s/and the last column agrees with it\./and the last column is as it says in all 142 nets. [Program: `goes.log`]/ or die 6;
} elsif ($ARGV =~ /replay/) {
  s/Replay of run 92/Replay of run 93/; s/node alike\.mjs > "\$T\/alike\.log"; same "\$T\/alike\.log" alike\.log "[^"]*"/for f in rounds rules star goes; do node --max-old-space-size=6000 \$f.mjs > "\$T\/\$f.log" & done; wait; for f in rounds rules star goes; do same "\$T\/\$f.log" \$f.log "\$f.log"; done/ or die 7;
  s/who_obl/minus_obl/g; s/G19/G20/g; s/PLATE-23-who/PLATE-24-minus/g; s/Who\.lean/Minus.lean/g; s/Who\.log/Minus.log/g; s/cp page\.mjs alike\.mjs atlas\.src\.html alike\.log/cp page.mjs atlas.src.html goes.log/ or die 8;
} elsif ($ARGV =~ /who\/README/) {
  s/(## The answer\n\n)/$1> **Run 93 (`..\/minus\/README.md`) settles the line on plus and minus.** That of one finished thing is no fact, so nobody lacks it. The minus between x y and y x is a fact, and five rounds of asking show it, from inside. The three photons need no more than that.\n\n/ or die 9;
} elsif ($ARGV =~ /SHARED/) {
  s/(- \*\*Next:\*\* who sees plus or minus\?)/- **Settled by run 93:** the minus of order can be seen from inside, and that of one thing is no fact.\n$1/ or die 10;
} else {
  s/thirty-second to ninety-second runs/thirty-second to ninety-third runs/ or die 11;
  s/\*\*The question to force now is: who sees plus or minus\?\*\*/**The minus needs no view from outside (93, `closure\/minus\/README.md`).** Whether one finished thing is plus or minus is a name and no fact. Whether y x is the opposite of x y is a fact, one bit for the whole world, and anyone who asks five rounds of things sees it. To see it at once takes a start that joins three sides. In two goes five points are enough, if an answer lasts. So it does not force the branch. What stays supplied is that an asking gives an answer. **The question to force now is: why does an asking give an answer?**/ or die 12;
  s/(\| \| \| 92 \| `closure\/who\/README\.md` \|\n)/$1| | | 93 | `closure\/minus\/README.md` |\n/ or die 13;
}
