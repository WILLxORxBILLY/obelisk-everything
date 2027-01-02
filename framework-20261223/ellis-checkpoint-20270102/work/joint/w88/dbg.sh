#!/bin/bash
# looks into the time test: how large are the coefficients of the determinant?
cd /tmp/claude-0/s/918595366302/scratchpad/joint/w88 || exit 1
sed 's/^const mode = process.*$/const M = law(diag([1,1,1,-.09])); console.log(M.length, keep.length, M.slice(0,3)); { const k=[.5,.7,-.3], N=32; const f=[...Array(N)].map((_, j) => { const A = keep.map(() => keep.map(() => [0, 0])); for (const [a, b, t, v] of M) { const i = keep.indexOf(a), l = keep.indexOf(b); if (i < 0 || l < 0) continue; const ph = C.m(C.e(k[0] * t[0] + k[1] * t[1] + k[2] * t[2]), C.e(2 * Math.PI * (j + .5) \/ N * t[3])); A[i][l] = C.p(A[i][l], [v * ph[0], v * ph[1]]) } return det(A) }); console.log(f.slice(0,4)); console.log(rings[0].r, rings.length); console.log(beats(M,k)); } process.exit(0);/' beat.mjs > dbg.mjs
timeout 40 node dbg.mjs | head -60
