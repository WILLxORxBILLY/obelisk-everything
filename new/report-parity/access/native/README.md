# Reading a named bit by old interactions

[Inside.obl](Inside.obl) uses only A,B,C,D,E. Each pair of different starting names compares positively. A positive product adds the seed masks by XOR. The attained masks are precisely the five singletons and ten pairs. Every pair is made directly, and this list is closed under positive products.

**Four successive turns on one target recover the whole initial mask.** The experiment uses the old comparison bits, including silent outcomes. For a prescribed subset $M$ of the five names, its cut is the parity of the target's coefficients in $M$. Thus all 32 cuts are readable. Exactly the 16 even-sized choices are comparisons with a single old XOR expression.

## Four fixed actors

Turn the target by A,B,C,D in that order, recording each comparison just before its turn. In each native case row, the next term spells out the preceding turns again. The [bridge](InsideRows.lean) checks that this is the same target trajectory. A silent turn holds the target.

Every earlier firing toggles the comparison with the next distinct actor. The original answers at A through D are therefore the four successive prefix XORs of the record. Their XOR gives the answer at E because the total of the five answers is zero.

On a singleton the original row has weight four, with zero at that singleton. On a pair the row has weight two, with ones at the two members. Hence at least three ones in the first four answers identify the singleton case. The native `single` computes this threshold with `other` and `change`. XOR it into each answer to recover the five coefficients `gA` through `gE`. These recover even the missing linear direction. The all-ones mask is the nonzero radical mask, so every old comparison has even parity over the five seeds. A cut selecting C alone has odd parity there.

## A shorter test for C alone

If already reached products may act, take AB and then C. The table specifies a conditional test using their two recorded answers.

| Record | Next actor | Answer for the initial C coefficient |
|---|---|---|
| 00 | AD | Complement of the comparison |
| 01 | A | Comparison |
| 10 | Stop | Zero |
| 11 | D | Comparison |

The native columns evaluate the alternatives and select the corresponding bit. The branch that stops pads its record with zero. This is a test plan, with no claim that the system selects or stores it autonomously. Counts concern interactions with the target. Making AB and AD available is a separate prerequisite.

The [Python check](inside.py) tests all 3,375 triples of reached actors including repetitions. No fixed triple suffices for C. It also searches conditional choices on each surviving set of target and answer pairs. The worst-case minimum is three with all reached actors and four with only the five seeds. These bounds allow only the fired bits as outcomes, with the target updated by each turn. The complete mask needs at least four binary outcomes even with conditional choices, since there are fifteen possibilities.

## Which bit has been specified?

Swapping C and D preserves the table and the witnessed ordered pair A,B. The targets C and D agree against A, B and even E. Their C coefficients differ. A label-independent request with only A,B distinguished cannot select the C cut. The choice of C, the ability to use specified actors and the retention of the answers are explicit here.

The all-ones cut is different. It is exactly `single`, invariant under all permutations. Even that answer is absent from comparisons with A and B alone, since C and AB both answer one at both. Among these 32 cuts only zero and `single` are invariant under all permutations. Fixing A and B leaves eight invariant choices.

## Verification

With Lean 4.36.0 on PATH, the archived dictionary directory containing `ForceDictionary.olean` and the Rust executable, run

```sh
python3 -IB -u inside.py /path/to/kernel-directory /path/to/obelisk-lang | diff -u inside.log -
```

The [shared runner](../../six/native/replay.py) checks the [receipt](Inside.json), all 19 judgments and each individual reversal. Raw `certify` exits 2 on the missing `StandardComplexity` module. The runner removes only that unused import. It checks the [certificate](Inside.cert.lean), the Lean bridge and their axiom reports. The [log](inside.log) also records the independent mask, symmetry and schedule checks.
