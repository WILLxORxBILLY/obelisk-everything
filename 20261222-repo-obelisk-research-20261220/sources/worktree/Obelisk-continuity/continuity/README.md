# Can the present recognize its own continuity?

[Interactive laboratory](Index.html) · [Verifier](check.py) · [Results](results.log) · [Four complete replays](records.json) · [Cost distribution](costs.json)

**The original eight-role graph cannot. An augmented graph can retain the origin of each role by actively repairing four relationships after each contact.** No sequence of past snapshots is supplied to the readout or the repair rule. The preparation, update policy, ability to inspect the current graph and opportunity to finish a repair are supplied. This is a constructive sufficiency result. The system has no demonstrated motivation or autonomous machinery to choose the policy.

The question is which initial structural position led to a given final position. It differs from asking whether a material carrier stayed intact, whether an agent feels continuous, or which entire path it followed. In the selected test suite one route per permutation is used. An external party with that catalogue could look up the chosen route. The record mechanism itself keeps the permutation. For instance, inserting two identical legal contacts in succession with completed repairs restores the address assignment without preserving their occurrence in the addresses.

## The Lost Route Theorem

Use the [76-contact construction](../relational-identity/README.md#the-equal-horizon-theorem). The initial graph G and final graph H each have eight positions and no nontrivial automorphism. Seven certified three-contact loops exchange positions along a spanning tree. After realignment by the graph shape these exchanges generate all 40,320 permutations. Padding and a fixed last eight contacts give the same total length, the same H and no starting core charge at the end. [Input certificate](routes.json)

A test given only H, even at a specified final structural position, has the same input in every history. Every possible next legal action and resulting graph depends only on that input. Induction applies to every adaptive continuation. Randomness independent of the history cannot separate identical input laws. At a fixed terminal position each origin occurs 5,040 times. No future experiment confined to this model can recover the lost answer. Access to external charge coordinates or a participant with an extra memory would change the premise.

A stronger control adds any number of passive vertices with a fixed preparation. Only the core acts on the core. When a acts on b, b's whole row of links to outsiders gains a's row modulo two. Three actions a→b, b→a, a→b exchange those rows, just as they exchange core charges. Realign by the initial shape and **all passive links return to their original places**. Links solely among outsiders never changed. The two-step padding cancels. The five-step padding is chosen by permutation parity. Thus at most two passive endpoint graphs occur in this suite, even with arbitrarily many passive references. This bit comes from the padding convention. It is not an unavoidable trace of an exchange.

Our prepared passive control gives exactly two graphs, with first three probe masks (10,220,181) and (232,62,181) in H order. Each class has 20,160 routes. Each possible origin still occurs 2,520 times at a specified position in each class. Even perfect knowledge of that parity leaves every origin possible.

## The Internal Address Theorem

Any report distinguishing all origin assignments on this suite needs at least 40,320 possible values, requiring at least 16 bits in a fixed-width binary representation. Reading one role from its own binary links to ordered probes requires at least three links for eight possibilities. These bounds concern different readout tasks. The following construction uses three data probes plus a separate fault indicator. It does not minimize total graph size.

Represent every relation by an edge. A legal directed action a→b requires a link between them. Toggle b's links to every other neighbor of a. This is the same rule for ordinary interactions, initial calibration and writing.

The calibrated network has 27 vertices.

* Eight core positions execute the original protocol. Their starting adjacency rows, low bit first by position, are 138, 41, 112, 195, 196, 198, 188, 121.
* One helper initially links to core position 6 in the nine-position frame.
* Four probes initially link to every frame position. The probes have two, three, four and five private leaves respectively, making their roles distinguishable without permanent names. Fourteen leaves are a supplied structural convention.
* The first three probes have weights 1, 2 and 4. The last is a flag. The code at a core position is the sum of the weights of its linked data probes. A valid checkpoint has codes 0 through 7 exactly once and every core position linked to the flag.

The initial graph is rigid on the eight core positions. Using the known G template therefore determines a unique initial role numbering. Other conventions yield relabeled answers. All eight data rows initially agree. Twelve legal actions from the frame onto the probes calibrate the codes to that numbering. The certificate lists the actions. The helper and recording apparatus never target the core. A probe update can change links among probes, which the decoder ignores. The original core evolution is unaffected. [Calibration](setup.svg)

## The Fourth Probe Theorem

After one legal core action a→b only b's data row changes, by XOR with a's row. Correspondingly the flag at b changes from one to zero. It is the only zero flag among core positions. The present graph therefore locates b. Each data column initially has weight four among the eight roles. A current weight of three or five means the bit at b must be toggled. A weight of four means leave it alone. The algorithm requires neither the name of a nor a stored pre-contact graph. It restores the flag last. [Repair](repair.svg)

For comparison, [three.py](three.py) implements a variant with the changed target supplied. The three data columns alone cannot locate every error under the promise of an arbitrary permutation of codes. For instance let the acting code be 1 and two candidate targets have codes 2 and 3. If 2 changes to 3, both now read 3. Interchanging their prior assignments and changing the other 2 instead gives the identical data. An all-zero actor even leaves the data unchanged. This ambiguity concerns the data array alone. No lower bound on all possible graph decoders is inferred.

The repair routine rediscovers its roles from the current graph. Locate the four probes by their private leaf counts. Other vertices have at most one leaf neighbor at these boundaries. The core is connected and every core vertex has at least one probe link even just after a fault. In particular, the one vertex missing its flag has nonzero data because the two input codes were distinct. The helper retains at least one core neighbor. After removing probes and their private leaves, the nine-position frame remains.

Identify the helper by minimum frame degree. For a tie at degree one prefer the larger neighbor degree sum, otherwise prefer the smaller sum. This finite rule is specific to these graphs. The verifier checks uniqueness on every one of the 31 structural frame prefixes, including the padding and all seven exchange loops. Renaming preserves the rule. Internal probe writes do not change the frame. At the final frame the helper is the unique leaf. Hence the address readout itself can use the unnamed present graph.

## The Writable Relations Theorem

Locating a bad bit does not yet give a legal means of changing it. During a repair, fix the frame adjacency matrix A. The links of a probe to the frame form a binary column u. Only a frame vertex i with u_i=1 can act on this probe. Its action replaces u by u XOR row i of A. This rule is its own inverse. A breadth-first search of this finite graph finds allowed repairs. The final helper bit is free. The other eight bits are specified.

Without the helper, the original eight-vertex G has three components of possible columns with sizes 1, 119 and 136. The 70 balanced columns split 0, 34 and 36. No single component reaches all 70 by fixed-frame writes. Even interleaving core moves cannot bypass this obstruction for the exchange part of the protocol. A core basis replacement transports columns by the same row addition. In the original coordinates its replacement generator is the conjugate of the old target generator by the actor generator, since the two are adjacent. Thus the generated action group stays the same. Upon realignment each exchange restores the basis. Every balanced pattern would be needed in that frame for a fixed probe to encode a given bit of all eight-role permutations. This obstruction applies to the specified writes and checkpoints, not all encoding schemes.

With the helper attached at 6 the four component sizes become 1, 256, 119 and 136. The 256 component projects bijectively onto all eight-bit data patterns, including the all-ones flag. Calibration starts inside this component. For clarity, under an elementary core basis update E adding row a to b, the frame becomes E A Eᵀ and the probe column becomes E u. The new generators in old coordinates equal the old generators except that direction b becomes b+a. Write the old column operations as S_i. The operation for b+a is S_a S_b S_a, by expansion and A_ab=1. The old generator is recovered by conjugating again. Thus the column components are transported bijectively. The unique 256 component stays the unique one of this size. Its full projection survives since E acts invertibly on the first eight entries and leaves the helper coordinate alone.

In a repair, each probe is addressed separately. An action on one probe does not change another probe's links to the frame. The desired eight-bit column can therefore always be restored by legal actions. The checker tests 36 elementary contact occurrences across the building blocks, each on 70 balanced patterns and the flag. All 2,556 cases pass. The longest single-column repair used 10 actions. A chosen sequence uses temporary planning space and must execute without an intervening core contact. No claim of asynchronous self-stabilization is made.

## The Internal Continuity Theorem

At every completed repair each continuing core participant has the same three data relationships it had at calibration. The preceding two theorems give the induction step. Consequently if the route carries initial role i to structural position p(i), the final code there reads i. The linked code survives while the original core charges all disappear. The graph decoder does not take the route, position permutation, clock, previous graph or action names as input. The current graph and the fixed protocol suffice. Matching the final core to H is needed only to express the full result in the common endpoint coordinates. [Readout](read.svg)

The original 76 steps count core contacts. Each tested protocol also pays 12 calibration actions and between 203 and 1,689 repair actions, with median 862. These are achieved counts for the chosen tree words and shortest column repairs. They do not bound the cost of every possible implementation. No energy or thermodynamic conclusion follows.

The repair controller is an algorithm inspecting the current graph and scheduling legal interactions. It is not derived from the bare encounter law, and its own computing resources are outside the count. The model demonstrates storage inside the graph and recovery from that graph. It does not demonstrate spontaneous observer formation, an entirely local decoder or a subjective sense of continuity.

## Replay

Run `python3 -B check.py` and compare with [results.log](results.log). All 40,320 permutations and their repair costs are checked by composing certified local column actions. Four full 27-vertex replays, also repeated with fresh vertex renamings before each repair, test the implementation directly. The [replay data](records.json) includes intermediate instructions for visualization and audit. The decoder never reads this log. Run `python3 -B three.py` for the separate target-supplied variant. Both use Python's standard library.

Run `node browser.cjs` with Chrome and Playwright to rebuild the SVG and 16,000 × 12,160 PNG exports and exercise the laboratory at phone and desktop widths. It checks 304 repaired checkpoints and all eight endpoint readings on each of four routes at both widths. Dot coordinates are for layout. Edges show actual eligible encounters. The proofs are written mathematical arguments with finite computations. No scientific priority or proof-assistant certification is claimed.
