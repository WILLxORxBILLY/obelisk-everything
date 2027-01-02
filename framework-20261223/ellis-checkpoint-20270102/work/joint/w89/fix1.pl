# the other start: a sampler whose cost is linear in the size, so that larger pasts can be drawn
my $new = <<'E';
else {
  // a thing: used = all places behind it, means = what is left when pairs cancel. A pair of things counts once for each shift at which an odd number of their places are next to each other.
  // So: draw p and q in the measure of their number of places, one place of each and one direction; this puts them next to each other there. If m pairs of places are then next to each other, keep it with chance 1/m if m is odd, and never if m is even.
  let pool = [{ used: new Int32Array(D), means: new Int32Array(D) }];
  for (let k = 1; k <= TOP; k++) { const M = k >= 9 ? 250 : 600, next = [], cum = []; let t = 0; for (const p of pool) { t += p.means.length; cum.push(t) } const pick = () => { const u = rnd() * t; let lo = 0, hi = cum.length - 1; while (lo < hi) { const m = lo + hi >> 1; if (cum[m] > u) hi = m; else lo = m + 1 } return pool[lo] };
    while (next.length < M) { const p = pick(), q = pick(), a = D * Math.floor(rnd() * p.means.length / D), b = D * Math.floor(rnd() * q.means.length / D), d = Math.floor(rnd() * D), sg = rnd() < .5 ? 1 : -1, sh = new Int32Array(D), z = new Int32Array(D); for (let e = 0; e < D; e++) sh[e] = p.means[a + e] - q.means[b + e] + (e === d ? sg : 0);
      for (let i = 0; i < p.means.length; i += D) put(key(p.means, i, zero), 1); let m = 0; for (let i = 0; i < q.means.length; i += D) for (let e = 0; e < D; e++) for (const g of [1, -1]) { z.set(sh); z[e] += g; if (keys[slot(key(q.means, i, z))] !== -1) m++ }
      if (m % 2 === 0 || rnd() * m >= 1) { wipe(); continue }
      for (let i = 0; i < q.means.length; i += D) { const kk = key(q.means, i, sh), h = slot(kk); if (keys[h] === -1) put(kk, 1); else val[h] ^= 1 } const out = []; for (const h of usedAt) if (val[h]) { let r = keys[h]; for (let e = 0; e < D; e++) { out.push(r % BITS - H); r = Math.floor(r / BITS) } } wipe();
      const used = new Int32Array(p.used.length + q.used.length); used.set(p.used); q.used.forEach((v, i) => used[p.used.length + i] = v + sh[i % D]); const c = center(used).map(Math.round); next.push({ used: used.map((v, i) => v - c[i % D]), means: Int32Array.from(out).map((v, i) => v - c[i % D]) }) }
    pool = next; if (k >= 2 && k % 2 === 0) report(k, pool.map(x => x.used), k >= 10 ? 4000 : 10000, true) }
}
E
s/else \{\n  \/\/ a thing: used = all places.*\z/$new/s or die 1;
s/ Drawn from a pool, so nearly even\./ Drawn from a pool of some hundreds at each depth, so nearly even./ or die 2;
s/let s = 88172645463325252n & 0xffffffffn; //;
