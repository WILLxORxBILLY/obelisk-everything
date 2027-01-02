s/facts move at most one cell outwards, if there is room\./facts move one cell outwards, if there is room. In a world filled everywhere all places are alike, so moving is of no help, and they stay./ or die 1;
s/for \(let r = L - 1; r >= 0; r--\) \{ const m/if (open) for (let r = L - 1; r >= 0; r--) { const m/ or die 2;
s/let R = 0; while \(run\(\{ D, R: R \+ 1, w, rounds: 1000 \}\)\.first === null\) R\+\+;/let R = Math.floor(.7 * D \/ w); while (run({ D, R: R + 1, w, rounds: 1000 }).first === null) R++;/ or die 3;
s/\[\.2, \.1, \.05, \.03\]/[.2, .1, .05]/ or die 4;
