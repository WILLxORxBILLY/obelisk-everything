# What supplies another station visit?

The earlier “repeat” is a quantified offer sequence. In the native unroll the **author** picked each copy of the station term. The interpreter evaluates that finite program when called. Repeating forever needs a continuing source of offers. No agent has to deliberate at each visit for the sequence to be a counterexample to a claim about **all offered sequences**. It is inadequate evidence for a claim that the installation generates such a sequence by itself.

## A fixed sequence theorem for named graph turns

Fix a checked program's syntax tree, including names, call arities, declarations and judgment forms. Allow comparison data or scalar literals to vary while preserving the tree structure and the order of boundary declarations. In each successful evaluation pass the **ordered list of operand name pairs of all original-boundary `turn(a,b,G)` evaluations is constant**, including multiplicity. Actual changes to the graphs can differ.

Proof by induction on term formation and then declaration order, using the pinned [checker](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/checker.rs) and [engine](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs). Line numbers below refer to this [source manifest](../../blueprint-dec21/archive/engine.sha256).

1. Checking a declaration consults the old names, rejects redefinition and only then installs the new binding (checker 154–179, 257–271, 453–466). The only origins of the **static type** `Port` are the boundary names, the static port declarations and `port(u,v)`, plus names copying such terms (78, 165–179, 275 ff., 539–550). The first two have fixed IDs. Anonymous construction allocates outside the original range regardless of coordinates (engine 489–515, 1110–1128, 3508–3520). A three-argument turn requires two statically typed ports (checker 745–775). Thus any participating original name has fixed identity. The distinction between static type and runtime value matters below.
2. At evaluation a name retrieves a value without calling the defining expression again. Lists and arguments evaluate each child once in source order (engine 1057–1079, 1103–1109). Branch takes already evaluated arguments (1315–1340). Its data can change the output without changing these visits. No word recursively invokes the term evaluator on a newly chosen source. Judgment arguments are evaluated in fixed order, with a separate fixed pair for compose (1955–1991). Declarations and judgments each have one outer pass in that order (3495–3507, 3622–3633). Combining the two inductions proves the claim.
3. `run` calls the compiler and evaluator ([main](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/main.rs) 201–212). The deterministic check makes **two** fresh passes, compares values and hyperedges and returns the first (engine 3495–3499, 3698–3706). No post from the first is the start of the second. The report's occurrence counts count source leaves (checker 455–458, engine 3665–3668, 3682–3685).

In particular, if each of k distinct ordered named pairs must occur on some input, at least k explicit graph-turn evaluations per pass are necessary. Listing each once attains the **coverage** bound. A contract demanding exactly one evaluated pair, different on different inputs, is impossible for k > 1. This bound concerns evaluated named graph turns, not the number of positive changes, inferred profiles, conditional query values or real physical contacts. A graph turn clones the specified graph and returns an updated value (engine 1353–1377). No physical port acquisition follows from a name.

## The closest actual dispatch

[GraphE](GraphE.obl) and [GraphU](GraphU.obl) differ only in their eight comparison rows. `hot = compare(p5,p0)` is 0 on E and 1 on U. Each evaluates the same four graph turns. Two copies on the initial graph agree, and explicitly feeding the changed graph to the third restores the initial adjacency. The fourth changes only U.

~~~text
request = read([p1,p2],hot)
case panel = [p0,p1,p2,p3,p4,p5,p6,p7]
read answers = compare(request,panel)
~~~

This **does** select an actual panel probe. Both list values and their ordering are supplied. Engine 1198–1212 clones the indexed value even when tagged Port. Checker 632–637 accepts comparison against a CaseDomain and engine 1214 ff. projects that probe. The answers pack to row 41 of E (p1) and row 185 of U (p2). But checker 624–630 assigns `Reading` to this lookup. Both [graph](reject/readgraph.obl) and [profile](reject/readprofile.obl) turn applications reject it. This is an observed property of the pinned interpreter, with no proposed typing rule. The lookup is a supplied association and the compare line is a supplied occurrence.

Other potential issuers resolve to computations on given inputs. Curried turn describes a transform and binary turn computes a profile (1341–1352). `compile` realizes a declared family and checks totality, `reuse` tests enabledness and observations, `enact` handles signed-word operations (1511–1589, 2393–2551). `decide` and `perp_inf` can run an explicitly clocked machine internally (2788–2861, 3354–3389). These internal steps do not re-enter the declaration stream. The theorem places no constant bound on the arithmetic or search inside a word.

## The ring term under explicit repeated supply

[SlotsE1](SlotsE1.obl) and [SlotsU1](SlotsU1.obl) end after the first slot. [SlotsE6](SlotsE6.obl) and [SlotsU6](SlotsU6.obl) keep that entire prefix, add five writes of the same term with explicit prior output, then probe station 2 under the two possible attachments **from the first post**. Those two counterfactuals are independent. They are not consecutive events. The setup copies the prefixes of Blueprint 37 StationE/U. Each slot computes two profile turns, one binary product, two profile differences and four diagnostic comparisons. The eight-slot panels each have 16 turns and 8 products plus 12 E or 11 U setup products per pass. The products include cold evaluations. The repeated appearances of the same grade are explicit costs.

| Input and command | Inner turn hot | Product hot | Final turn hot | Age |
|---|---:|---:|---:|---:|
| Launch at 1 | 1 | 0 | 1 | 0 |
| Repeat at 1 | 1 | 1 | 0 | 1 |
| Shared 2 after 1 | 0 | 1 | 1 | 1 |
| Split 2 after 1 | 1 | 0 | 1 | 0 |

For a repeat, z = x + d, B(d,z) = 1 and B(v,z) = 0. The inner turn returns x. The intermediate w = v + x is hot to z, so the product gives d + v, the actor is v, and the last turn fixes z. This algebra proves the fixed **outgoing** value for every finite number of copies. Its intermediates are real evaluations. This does not certify that a fresh station term will be issued, or that every elementary operation in the term is silent.

The finite `covers` collision and free `force` verdict compare the same first response with two explicitly offered next commands. `derive` reconstructs the final hit after the command bit is supplied. The two station-2 probes also agree in final hit and output grade while disagreeing in age. The replay checks every prefix value, both ranks, both alternatives, 16 single-judgment inversions and [eight rejected commands](reject), including an eager unused operand. See [log](check.log) and [driver](check.py). From the study directory with `OBL` exported, run `python3 -B engine/check.py | diff - engine/check.log`.

## December 21 context

The recovered [T02 OCR](../../../recovery-20261228/reports/RECOVERED-THREADS.md.parts/0001.part) records the host's question and wiring (5980–5991), separate forward and reverse laws (7507–7513), local selection without a global scheduler (7828–7835), and a distinction between availability and enactment under specified dynamics (8159–8165, 9191–9199). These passages motivate separating the obligations. The interpreter proof above is independent of OCR and any reconstruction of missing chronology.
