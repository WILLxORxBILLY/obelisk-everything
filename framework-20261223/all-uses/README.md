# Step 264: for each number of uses of x, the register's count is a fixed multiple of the acts at most, whatever the world

Agent-written, Jan 1, 2027 (Maldacena session). Billy, Jan 1, in this session: "ATTACK FUCKING DEMOLISH THE FRONTIER AND DO AN OBELISK BREAKTHROUGH ON A CIVILIZATIONAL LEVEL. READ EVERYTHING CONSIDER EVERYTHING AND CHANGE THE WORLD FORCIBLY VIA OBELISK".

**The frontier taken.** Hard problem 2 asks for one common implementation: one source, one set of continuations, one bill. The bill question was how the register's products compare with the acts.
- Step 240 settled one use of x: products below the acts (Lean).
- Step 260 settled two uses: within 2 or 4 times the turns.
- For three or more uses only a bound that grows with the world's size was known.

If the bill depended on the world, there would be no one bill. I read the audit's sections 15 and 16 (the frontier as it stands tonight) before taking this.

## Result

| Claim | Status | Where |
|---|---|---|
| A general register construction for any number u of uses of x, any nesting. Its counted product sites are segments (one "no failure" gate per reading), meetings (beta times one reading), Horner passes over segments, and quadratic forms where two uses meet, of rank at most the fixed turns between them (step 228). | register programs built gate by gate and checked | `AllUsesScan.py` A, B |
| Its count: products ≤ 8uP + 5u² + 3u + ⌊u²F/4⌋ ≤ (13u + u²/4)(turns + 1). So for each fixed number of uses the count is linear in the acts, free of the world's size. | **on paper (mine)**; every program checked against it | A, B |
| Measured: at most about 1.4 u × turns, never more than 0.17 of the bound (620 random comparings with 1 to 10 uses and up to 37 turns; caterpillar and balanced meetings). | computed | A, B |
| Any program at all (things reused, several comparings, any uses): the pair table gives at most turns × things products. So every bill is at most quadratic in the acts, whatever the world. | built and checked | C |
| A bound linear in the acts uniformly in u, and the factor 1. By step 260's barrier, no countermodel can be shown by degree or by flats. | **open** | |

(u: uses of x, at most turns + 2 by `TwoUses.answers_used`; P: turns made by a thing that carries x; F: turns of such a thing by a fixed thing.)

**So, for hard problem 2.** The acts and the register's products are one bill up to a factor set only by the number of uses of x, never by the world:
- one use: below the acts;
- two uses: within 2 or 4 times;
- u uses: within (13u + u²/4)(turns + 1);
- any program: within turns × things.

**The count, in short.** Each pair of uses meets at exactly one meeting, or at the comparing itself. The two sides below a meeting hold no component in common. Then, product by product:
- each reading against a fixed thing costs at most one product per component below it (at most 3u − 2);
- each paid step asks one such reading of its base, and its prefix product adds one;
- each pairing of two sides costs its Horner passes, one reading of the other side per failure of a segment, and one quadratic form per pair of uses across it.

Summed with the disjointness, this gives the bound. The identities used are proved earlier in Lean: `turn_is`, `adjoint`, the walks of step 240, and `answers_used`.

## Files

- `../checks/AllUsesScan.py`, log `../checks/AllUsesScan.log` (about 3 s; in `tools/run_all.sh`).
- `../checks/obl/85m_three_uses.obl`, receipt `../checks/obl/receipts/85m_three_uses.json`: x turns a1; that thing turns (a2 turns x); the result is compared with x. Three uses, three turns; the reading is p1 or p2; one product and a plain question settle it, neither alone does. 5 judgments, each refused alone when reversed.
- `index.html` with `data.js`: every checked program, products against turns, filtered by uses and by shape. `test_page.js` and `visual.log` (5 browser checks, including that no program passes its bound).
- `plates/01-uses.svg` and `data.js`, written by `make_plates.py` from the scan.
- `replay.sh`: the scan, the native file with its receipt and all reversals, the plate and data, `SHA256SUMS`; `--visual` adds the browser test. Set `OBL`.

## Ledgers

CHAIN step 264; `related/Grounding.md` Run AR; `STATUS.tsv` row 264; `checks/obl/README.md` row 85m.
