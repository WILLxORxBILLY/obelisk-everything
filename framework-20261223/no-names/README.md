# Step 272: the symmetry law of selection, tested against hard problem 2

Agent-written, Jan 1, 2027 (Maldacena session). Billy, Jan 1, in this session: "Yes rigorously", in answer to "Should I test the framework session's symmetry law against hard problem 2?".

**The claim tested.** The framework session's `closure/symmetry/SYMMETRY-LAW.md`, section 5, item 2: "All laws that single out nothing agree exactly at the states with one kept act. ... In the runtime, under its full symmetry, the middle case never occurs: such a law is unique wherever it exists." Hard problem 2 asks for one source, one set of continuations and one bill, "simultaneously for the same source, permitted continuations and resource bill" (Billy's point 2, in `SHARED.md`). The runtime is the midnight link model. The bill of hard problem 2 lives in the register. So the test has three parts: recheck the runtime, carry the law to the register, and see whether it fixes one bill.

## Result

| Claim | Status | Where |
|---|---|---|
| In the runtime a law that singles out nothing is unique wherever it exists. Rebuilt here from the premises P1 to P5 with no shared code: the 768 maps are exactly the group made by the rule-keeping generators. States by kept sends [none, one, two or more]: agreeing [1184, 1136, 0], the law's counts; disagreeing [1664, 1952, 0]. So it holds on all 6,561 states, not only the agreeing ones. | exhaustive | scan A |
| It does not carry over to the register. Symmetries: the start's relabelings that keep every comparison, with and without the reversal of every word; an act is the word it makes. Bare frame: after [x, y] the only kept act is its twin (the law's part 9); at 5 acts, 1,224 of 1,230 states have two or more kept acts. Two pairs and one link: after the one act [1, 2] only the identity keeps the state, so all 13 ready acts are kept. Without the reversal there is never exactly one kept act. | exhaustive; native `87m`; the page recomputes the linked start | scan B |
| Round ends are kept by every symmetry, and with the reversal no single act is kept there. Laws that single out nothing may make any union of orbits at once (two pairs and one link: 2, 18 and 892 orbits at round ends 0, 1, 2). The register refuses no set of acts, so every such step works. | exhaustive | scan C |
| Such laws do not share one bill. Three of them (all of it; first the orbits whose acts join a thing with the fewest others present; first those with the most) spend differently before the first thing of 10 of the 15 meanings. The meaning 3 first exists after 4 acts, after 8, or not within three steps (92 acts spent). | exhaustive | scan D |
| What does give one continuation: a law that reads only the pair (P2) and the present (P). Its decision for a pair cannot change with time, so the pair acts at its first chance or never. With "it goes on", every pair acts at its first chance, so the law is all of it, in rounds. It may read the pair's content, and N is not needed. Without "it goes on" such a law can stop: "act on two start things only" makes 8 acts and stops with 72 left. | **on paper (mine)**; the stopping law checked | scan E |

**So, for hard problem 2.** The law's item 2 is right for the runtime. In the register, under N alone, the laws that single out nothing share neither one continuation nor one bill. One implementation comes from three hypotheses together: P2 (Billy's "Yes, only those two", now hypothesis H3), P (decision 4, H4) and "it goes on". With them the continuation is rounds. Step 248 then gives the rest: the source is forced (a start that links its pairs), and the bill is the round bill, a count of the round end, with the register's count a reading of round ends. The least word bill is not such a reading (step 268).

In Lincoln's sorts (`SHARED.md`), H-all and "it goes on" can never be found right or wrong from inside. So the one common implementation rests on hypotheses that no thing inside can catch. [Mine]

## Files

- `../checks/NoNamesScan.py`, log `../checks/NoNamesScan.log` (about 5 s; in `tools/run_all.sh`).
- `../checks/obl/87m_no_common_next.obl`, receipt `../checks/obl/receipts/87m_no_common_next.json`: the start that links its pairs; every symmetry keeps the start and each orbit of acts is moved; after [1, 2], p, r and p r each move the state. 7 judgments, each refused alone when reversed.
- `index.html` with `data.js`: make acts on the linked start and see which are kept (computed in the browser), the counts, and the three laws' bills. `test_page.js` and `visual.log` (6 browser checks).
- `plates/01-no-names.svg` and `data.js`, written by `make_plates.py` from the scan.
- `replay.sh`: the scan, the native file with its receipt and all reversals, the plate and data, and `SHA256SUMS`. `--visual` adds the browser test. Set `OBL`.

## Ledgers

CHAIN step 272; `related/Grounding.md` Run AT; `STATUS.tsv` row 272; `checks/obl/README.md` row 87m.
