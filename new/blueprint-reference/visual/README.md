# Blueprint 13 · Execution, undo and nominal access

Open [index.html](index.html) directly. Everything is embedded, including the exact register program. The optional register replay requires a browser with `DecompressionStream`. The page makes no network requests.

## Suggested experiment

1. Apply packet 11,089 with actors 1 and 20. The literal path runs through 10, 11 and 15. The two turns carry end 15 to 14 and then to 26. Click **Run register verification**.
2. Change the private reply from zero to one. The same pulse changes tag 90 to 91 and restores 90. The handoff still says 26. The protected receipt changes from 26 to 90 and B’s second request moves to 27. Switch the ingress to see receipt 218.
3. In **Reuse**, inspect the active column and its two endpoints. Switch only the receiver installation to separate the old captured reply from a new observation. This is a separate receiver experiment. The packed schedule always uses the sender’s installed bank throughout.
4. In **History**, submit a matching copy of the receipt. Equality cannot show that the acknowledgment was physically produced. Compare the two occurrence histories at their third act.
5. Try packet 11,090. Its junction changes to 14 while its end and routed recipient agree. Try a destination in **Limits** to inspect and apply one of the ordered actor pairs producing it.
6. Under **Limits**, inspect the extra probes needed to reconstruct the routing function. For the default example U(15) = 26, the single probe U(2) = 3 gives the unordered actors {1, 20}. For the equal-site and positive cases, five probes complete a basis. Full output observation on arbitrary probes is additional access. The independent checks of all 63 outputs are outside the recovery algorithm.
7. The packet form refuses padding and preserves the last valid example. **Use the padding control** separately sends the all-ones input through the packed verifier and checks the idle response and reversal.

The installation fixes the sum of the first seven tags to 64. When changing one of those seven private bits the atlas also balances a second such tag. The site 26 experiment changes only the requested private bit. The visual controls explore possible inputs. They never issue program instructions to the native implementation.

## Verification

From this directory in the replay tree run

```sh
python3 -B check.py
python3 -B check.py --browser
```

The first command regenerates the four plates and the page in memory, checks exact bytes and parses every SVG. It requires Python, the enclosing issuer, consumer, ledger, policy tables and the neighboring Blueprint literal sources used by the issuer. `python3 -B build.py` writes the assets. For byte comparison use the same zlib implementation for the compressed program.

The second command also requires Python Playwright and Chromium. Add `--snapshots DIRECTORY` to save the inspected panels. It exercises all 258,048 input-end and actor combinations, 16,257,024 recovered destinations, 256 callback cases, 42 distinct unordered endpoint pairs, three typed-to-literal examples, the policy counts, eight packed traces including padding, interactions and page bounds at eight widths. No native evaluator runs in the browser.

The JavaScript verifier replays the issuer’s 862,786 fixed register updates. It checks route, contact, acknowledgment, handoff, two callbacks, output and reversal against an independent model. It verifies complete slot restoration to the calibrated, loaded image. The model separately evaluates nominal incidence. The actual named operations, access restrictions and rejected casts are checked in the enclosing study’s native controls.

The policy panel recomputes 13,888 nondegenerate alternating laws, filters them by five hits to 424, then checks the published issuer trees on compatible plus charts. One law with seven chart contexts remains. This inference uses the choice of requests. It does not authenticate an occurrence.

## Static plates

- [One packet, three distinguishable executions](journey.svg)
- [Named lines and the generated profile](interface.svg)
- [The information carried by the choice of a question](evidence.svg)
- [Ordered actor multiplicities](routes.svg)

`literal.js` is the unchanged packet codec from Blueprint 12. `model.js` holds the finite checks. `tape.js` replays register updates. `view.js` renders the experiment. `build.py` inserts their sources and all data into the offline page.
