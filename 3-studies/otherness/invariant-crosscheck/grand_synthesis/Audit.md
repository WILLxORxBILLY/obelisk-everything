# Coverage and verification

[Grand synthesis](README.md) · [Chronological reader](Ledger.html#turns) · [Coverage by line](coverage.tsv) · [New results](Four.md)

## Sources

The two parent conversations were selected by full thread ID. BACKREACTION starts on December 11, 2026 at 22:59 UTC. PORTS starts on December 12 at 00:39 UTC. BACKREACTION is included through the archive answer at 13:59 UTC on December 18. PORTS is included through the request for this synthesis at 13:52 UTC. The archive answer completed while the synthesis was being prepared.

| Count | BACKREACTION | PORTS |
|---|---|---|
| Task starts | 55 | 55 |
| Substantive user messages | 54 | 56 |
| Assistant progress messages | 345 | 360 |
| Final answers | 54 | 52 |
| Interrupted attempts | 1 | 2 |
| Synthesis request | 0 | 1 |

The 110 entries count task starts. B50 stopped and B51 resumed without a new user message. P52 and P53 stopped. P54 answered the subsequent graph question. P06 and P09 each include a mid-turn user message. P55 is the request itself. Administrative environment and instruction messages are excluded from the displayed dialogue. Nested tool traces, hidden reasoning, background worker conversations and other linked threads are outside this two-thread account.

The complete user and assistant text for these turns was processed programmatically, including the B01 pasted referee decision. The summaries use condensed and full-text views of the turns, with closer inspection of the arguments that support the new results. Expand each entry for the source dialogue. The reader omits memory citation trailers, leaves historical mathematical markup as text, and does not load images or follow links automatically. Summaries and cross-links are editorial. The original dialogue may include overstatements that were corrected later. Its verification claims are historical reports.

## What was checked here

- [Cross.lean](Cross.lean) proves eight declarations, including existence of a pair of graph witnesses, detection, the universal common-channel criterion and sharpness for the initially positive query class. It imports the existing ladder of cached results starting with Ladder.lean. [Lean output](cross.log)
- [Tags.lean](Tags.lean) proves four declarations for arbitrary reading types given the derived collision relation, including the sharp six-value protected tag and the tag-free subcode. [Lean output](tags.log)
- Both files use Lean 4.36.0, one job and warnings as errors. All new axiom reports use only propext, Classical.choice and Quot.sound or a subset. The collision and decoding theorems use Obelisk.recovery_iff_constant_on_fibres directly. No new native kernel run, fixture replay, Lake build or independent rebuild of the historical sessions was performed.
- [certificate.py](certificate.py) computes all 15 index quartets, the finite square tests that settle the infinite collision graph, both damaged examples, the regression through 300 and a separate finite incidence check. [Output](certificate.log)
- [comparison.py](comparison.py) adds cross-route commutation tests to the decoded values saved in two B55 series. It evaluates exact rational matrices for every role. [Output and input fingerprints](comparison.log)
- The projective reduction, four-comparison deduction, sharp transport split, unbounded anonymous codes and marked-vertex budget are written arguments. The exact code is a mathematical construction for the rational model. It offers no runtime bound for an arbitrary infinite graph oracle.
- The diagram illustrates X={∞,0}, P={−1,1}, Q={−2,2}. Keep the partner route fixed. Shift A sends z to (2z+1)/(z+2), shift B to (4z+1)/(z+1), and shift C to z+1. These are rational projectivities. Checking the image of X against P and Q gives respectively yes/no, no/yes, no/no. With the unchanged route both pass. The diagram uses a rotatable layout for incidence and transport, without assigning a physical distance to the displayed coordinates.

## Reproduction in this workspace

    sh check.sh Cross
    sh check.sh Tags
    python3 -B certificate.py
    python3 -B comparison.py
    node ui.cjs
    python3 -B ingest.py
    python3 -B compile.py
    node ledger-test.cjs

The archive includes the reader, written proofs, Lean sources and the exact arithmetic checks with two copied input series. The compilation scripts use the original local session logs. The inline two-neighbor diagram and its check remain in the workspace. The Lean commands rely on the existing compiled sibling studies and the read-only v7 cache. The reader and arithmetic require no external service. The reader includes historical local paths and user messages, so treat it as a private research record. The manifest identifies the exact byte prefixes compiled. Later conversation activity does not change them.
