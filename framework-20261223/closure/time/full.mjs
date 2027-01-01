// Things and meanings, layer after layer. n starts in a row, each other to the next one. A thing of the next depth: what u becomes when v acts on it. Meanings are kept as bits.
// How many things can there be up to each depth, and how many meanings? From which depth on is nothing new meant? Node, whole numbers.
for (const n of [2, 3, 4, 5, 6, 8, 10, 12]) {
  const nb = [...Array(n)].map((_, i) => (i ? 1 << i - 1 : 0) | (i < n - 1 ? 1 << i + 1 : 0)), par = x => { let c = 0; while (x) { c ^= 1; x &= x - 1 } return c }, row = x => { let r = 0; for (let i = 0; i < n; i++) if (x >> i & 1) r ^= nb[i]; return r };
  let all = new Set([...Array(n)].map((_, i) => 1 << i)), things = BigInt(n), line = [`${n}/${n}`], d = 0;
  for (; ;) { const l = [...all], next = new Set(all); for (const v of l) { const r = row(v); for (const u of l) if (par(r & u)) next.add(u ^ v) } d++; things = BigInt(n) + things * things; if (next.size === all.size) break; all = next; line.push(`${things < 10n ** 6n ? things : '10^' + (things.toString().length - 1)}/${all.size}`) }
  console.log(`${n} starts: things/meanings up to depth 0, 1, ..: ${line.join(', ')}. Nothing new from depth ${d} on: ${all.size} of ${2 ** n} meanings, while the things go on without end`);
}
