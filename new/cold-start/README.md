# Can one silent pair reveal every future answer?

**Yes, under the stated turn menu. And even perfect recovery leaves the identity of the source open.**

[Proof](Proof.md) · [Typeset proof](plates/Proof.pdf) · [Offline interactive experiment](index.html) · [Six scientific plates](plates/Cold-start.pdf) · [STEP data model](plates/Reading-60.step) · [Joint ledger](LEDGER.md) · [Verified replay](Replay.md)

The [previous result](../continuation/README.md) let us learn the observable state once we knew a pair that compared positively. Remove that starting point. Give the controller just one fixed pair that reads zero, the number of current roles and the ability to request directed turns. Every hit inside a command stays private. The controller can now decide whether **any** future word could make the pair positive, learn the exact state needed to predict **every** future reply, and undo all its requests.

The key is that a failed comparison can test a whole direction. On a fixed interior bank, record the cumulative changes to the first endpoint as binary vectors. A sequence of zeros rules out all routes exactly when the sampled changes span every reachable direction. One tape can enforce this condition simultaneously across all hidden banks.

| Allowed operations | What can be learned | Proven cost |
|---|---|---|
| Current-role turns, hidden table | Exact observable component, or permanent silence | Polynomial online at every size with an exponential size-only compiler |
| Same turns, eight roles | Same target on all 134,217,728 cold tables | At most 60 reads and 262 forward turns for discovery. At most 93 reads and 800 total turns for full acquisition with undo |
| One-sided search, known interior and starting column | Whether a route exists, from an all-zero branch | Exact remaining sample count equals the rank deficit. Exact next delay is one plus a graph distance |
| Hidden path or disconnection, fixed interiors | Whether a route exists | Two restored trials of forward depth at most ⌊(k²+1)/2⌋ for k interiors. Leading constant sharp among polynomially many trials |
| Ordered braids, exchange even on a miss | Every entry, including disconnected components | Exactly n(n−1)/2 bits on unrestricted inputs. One fewer if the first bit is known |
| Both menus, value readings only | Whether the same individual returned | Undetermined even with a complete table after every step |

## See the distinction

Open the experiment locally. Start on **The last bit**, go back one sample and switch to the tap-only view. Both histories agree. Advance once. Only one bank answers 1. In **3D evidence** the two selected rows match through column 59 and differ in the last column. The STEP model encodes those actual sampled changes. It makes no assertion of physical shape.

Across all cold eight-role inputs, 4,677,904 are disconnected. Exactly nine connected tables evade the first 59 readings. Each of the 60 readings is indispensable for the published selection. No assertion of global minimum for that schedule is made. [Certificates](data/cert.json) include one deletion witness per sample. The [native control](native/Omission.obl) executes a pair of these histories.

Switch between **Turn recovery** and **Braid recovery** on the Islands fixture. Under turns, all observations remain zero forever. Exchanging two current positions even on a miss is the extra operation that allows the braid scan to recover both islands.

## The boundary

The learner needs a faithfully enacted transition on the comparison relation. Fresh occupants can realize that transition at every step. No transcript in either menu forces retention of a physical individual. [Three native ports](native/Individuals.obl) already separate the positive partner question from the source question. The broad unresolved computational problem is efficient deterministic generation of the turn-only tape at arbitrary size. The braid scan has a direct uniform algorithm under its own contract.
