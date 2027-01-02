if ($ARGV =~ /kinds/) {
  $_ .= <<'E';
// How little must be singled out? Begin with all items other to each other, and make some pairs silent. What is the least number of silent pairs for three sides, and which ways are there?
for (let n = 5; n <= 9; n++) { const P = []; for (let i = 0; i < n; i++) for (let j = i + 1; j < n; j++) P.push([i, j]); const full = Array.from({ length: n }, (_, i) => (1 << n) - 1 ^ 1 << i); let found = false;
  for (let k = 1; k <= 4 && !found; k++) { const shapes = new Map(); let all = 0; const go = (from, cut) => { if (cut.length === k) { const A = [...full]; for (const [i, j] of cut) { A[i] ^= 1 << j; A[j] ^= 1 << i } all++; const deg = Array(n).fill(0); cut.flat().forEach(i => deg[i]++); const shape = deg.filter(x => x).sort((a, b) => b - a).join(''); if (!shapes.has(shape)) shapes.set(shape, [0, 0]); const s = shapes.get(shape); s[1]++; if (three(A)) s[0]++; return } for (let i = from; i < P.length; i++) go(i + 1, [...cut, P[i]]) }; go(0, []);
    const yes = [...shapes].filter(([, [a]]) => a); if (yes.length) { found = true; console.log(`${n} items, all other to each other but for ${k} silent pairs: ${yes.reduce((s, [, [a]]) => s + a, 0)} of ${all} ways join three sides (silent partners of each item: ${yes.map(([s, [a, b]]) => s.split('').join(' ') + (a < b ? ' in part' : '')).join('; ')}); with fewer silent pairs none does`) } }
  if (!found) console.log(`${n} items, all other to each other but for up to 4 silent pairs: none joins three sides`) }
E
} else {
  s/const \[D, ONE, TOP\] = process\.argv\.slice\(2\)\.map\(Number\); let a32 = 99991 \+ 7919 \* D \+ 31 \* ONE;/const [D, ONE, TOP, SEED = 0] = process.argv.slice(2).map(Number); let a32 = 99991 + 7919 * D + 31 * ONE + 1000003 * SEED;/ or die 1;
  s/node mix\.mjs D ONE_IN TOP   \(ONE_IN = 0: links only\)/node mix.mjs D ONE_IN TOP [SEED]   (ONE_IN = 0: links only)/ or die 2;
}
