# What a closed repair can regenerate

**Every port can be replaced. Every port relationship that distinguishes the legal inputs can disappear at once. A difference that the network will use again must still be present somewhere among the dependencies of that use.**

That last qualification includes control flow. I built a repair where the port values at an intermediate stage are literally identical across six rival histories. Its controller is in six distinguishable conditions. At the next storage boundary only port values are retained. A second test discards the controller distinction too. The six required continuations then have identical inputs. No deterministic exchange program can produce them.

[Kernel proofs](Probe.lean) · [Unordered cuts](Cuts.lean) · [Minimum readouts](Minimum.lean) · [Executable law](banks.py) · [Checks and limits](Checks.md)

## The Persistent Distinction Theorem

A **cut** is the information passed from one part of the actual computation to another, including branch choices, in-flight messages and the effective wiring if it differs. To check completeness start at a later operation and follow its inputs back to sources. Require the same gates on the two runs, or include the differing program choices in the sources. The term constructor in [Probe.lean](Probe.lean#L16) admits arbitrary functions of already constructed wires.

If two legal histories agree at a complete cut, then every subsequent result constructed from it agrees. At a source this is the hypothesis. At a gate it follows by substituting equal inputs into its actual function. A fresh external signal correlated with an erased history would be another source.

Now take just a sequence of decisions the network actually makes. Write o(x,n) for the decision on the nth application starting at history x. This comparison of histories is a proof technique. The network receives neither a time counter nor a comparison between runs.

Define x ≈ y when the decision sequences eventually agree at every corresponding application. Let C(x) be the equivalence class of x. Then, for every fact F,

    F can be recovered from every suffix of decisions
        ⇔ F can be recovered from C.

In one direction, if x ≈ y then some suffixes coincide, so F must agree. In the other, equal suffixes put the two inputs in the same class. Both directions apply [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7) on the attained records. C itself attains the bound. A pair of distinct classes requires different records at **every** complete cut capable of generating the subsequent decisions. Discarding a finite prefix does not change the equality relation on classes.

For a deterministic update U,

    C(Ux) = C(Uy)   ⇔   C(x) = C(y).

This is the invariant. The values of C can move. The induced update on classes is injective. It is a permutation when the class set is finite. No inverse dynamics were supplied. The theorem makes no claim of invertibility on the raw states, and a nonconstant class set requires an actual recurring distinction. A reset that sends every input to one state shows why closure alone cannot force such a distinction. [Lean proof](Probe.lean#L55)

## The Chain Theorem

No clock or ordered family of stages is needed for the more general statement. For any collection of cuts, connect two histories if at least one cut identifies them. Join these links into chains. Two histories are separable by a fact readable at every cut **if and only if no chain connects them**.

A common fact must agree along each link and hence along each chain. Conversely the component containing a history can be decoded from every cut. This is an exact construction of the finest common information from the readings. If the cut identity is also unavailable, use the disjoint union of inputs with the stage tag stripped from each reading. The equality test must then cover pairs from different stages too. [Lean proof](Cuts.lean)

A useful failure case is the two projections of a freely varying pair of bits. Both are nonconstant. Following first one projection and then the other connects every pair of states. There is no nonconstant common fact. This explains why counting active references at each stage cannot settle the question.

## The Disagreement Circuit Theorem

Suppose the network is given as simultaneous local repair equations, with no time variable. Each site i is determined by a function of its declared predecessors. For two legal solutions, if i differs, then **one of its predecessors differs**. Otherwise substitution forces i to agree. Repeat backward. With arbitrarily many sites we get an unending dependency path. With N sites the first N+1 visited sites already repeat one, yielding a closed walk of disagreements. The walk may depend on the competing solutions. It need not be unique, and a loop in the wiring alone guarantees no surviving distinction.

In particular a set meeting every directed cycle determines a finite solution if it is known to exist. Actual equations can require fewer sites. This argument concerns simultaneous equations. An evolving system uses the cut argument, or time-expanded dependencies, unless it is independently known to be periodic. [Lean proof](Probe.lean#L106)

## The Three-Port Theorem

The guarded port axiom gives a direct example of local replaceability. For distinct a,b,c let d = S(a,b,c). Then S(a,b,d) = c, S(c,d,a) = b and S(c,d,b) = a. Every member can be reconstructed using the other three, including the apparent references. These four equations do not choose the original triple from nothing. [Guarded derivation](Probe.lean#L141)

With at most two distinct live ports and no port constants, guarded exchanges cannot produce a third. Equal anchors return the payload. Distinct anchors fix each available payload. Arbitrary discrete choices among such expressions do not help. With three distinct ports, the rational harmonic model can generate every rational point in their frame. Thus three ports are necessary and sufficient for the geometry in the construction below, with control information costed separately. The lower bound is universal for guarded port terms. The rational construction supplies attainment.

## The Moving Memory Theorem

The [machine](banks.py) has two banks of six indexed positions. Each carries one of four marked rational configurations, up to projective transformation. The values in proof coordinates are

    X_n(i) = i(i+n),    i = 0,…,5,    n = 0,1,2,3.

Exactly one bank carries label 0. The other carries 1, 2 or 3. All initial charts are legal independently, including the same chart. Allow a single arbitrary replacement anywhere in the twelve inputs. Forward updates repair the input, discard the unneeded corruption and require no subsequent disturbance. The construction is deterministic and need not be reversible.

### Repair without trusted ports

For four ordered indices a<b<c<d, use the unique chart taking the first three points to ∞,0,1. The fourth coordinate is

    (d−b)(c−a)       ⎛        (b−a)(d−c)         ⎞
    ───────────  ×   ⎜ 1 − ────────────────────  ⎟ .
    (d−a)(c−b)       ⎝     (n+a+d)(n+b+c)       ⎠

This follows by cancelling the factors of X_n(j)−X_n(i) = (j−i)(n+j+i). It increases strictly with n. All fifteen quadruples distinguish the four labels. A five-position candidate is accepted only if its five quadruples give the same label. At least one candidate is correct. Any alternative would agree on four intact positions, which force the label and the projective chart, hence every remaining position. A real discrepancy is the unique possible omission. If there is none, all six omissions work.

The program never extracts a numerical coordinate from a live port. It generates the candidate value as an exchange word on the three input handles and tests equality. In a chart with pole p, origin z and unit u, opposite sign is reflection about z. For different a and b, S(a,b,p) gives the midpoint. Reflect z about it to add. For equal a,b reflect z about a. Exchanging with anchors 1 and −1 takes a nonzero finite value to its reciprocal. These instructions generate any required rational, including the missing symbol. The template and arithmetic of constant indices are supplied wiring. Every live handle can be the damaged one.

### The actual handoff

Each bank sends to the other. Label 0 stays 0. The active label follows 1 → 2 → 3 → 1. The third case executes the reset branch. The two banks use identical rules. Calling the sides A and B for bookkeeping, the cycle is

    A1 → B2 → A3 → B1 → A2 → B3 → A1.

The [independent-chart implementation](banks.py#L61) rebuilds each outgoing position from a repaired triple avoiding the corresponding input position. The [three-port implementation](banks.py#L78) deliberately discards both old configurations. From the **repaired** neutral bank it generates a local triple. At this cut it passes only that triple and the two decoded labels, of which exactly six ordered combinations are legal.

In the neutral chart write T(x) = 256 + 1/(2+x). Emit the next neutral bank at T(X_0(i)) and the active one at T(64+X_next(i)). The old charts are discarded. The constants make the replacements easy to inspect. On the illustrated orbit the initial set is in [0,104] and T maps that interval strictly above 256. Distinct storage times cannot share even a single port value. An equality between times can be pulled back by injectivity to the initial interval meeting a positive iterate of itself, which is impossible. This argument survives projective relabeling. There is no metric input to the machine.

For all six rivals choose the same initial neutral chart. The triple at the cut is exactly (∞,0,1) in all six. I deleted the previous handle table and ran the second half against a new table containing only those three values and the retained control choice. Every successor was correct, including trials where a reference used in the triple was damaged. An ordered triple with three distinct values has no further projective information. Reusing the same chart in these rivals strengthens the lower bound even for an evaluator that can inspect the absolute values.

### What persists

A reset occurs every third application. Recording only whether either bank resets gives three possible futures. Recording which one resets gives six. Two consecutive unmarked answers determine the three-way state. Three consecutive marked answers determine the six-way state. All phases recur, so this remains true after every finite prefix. The only information used here comes from decisions the controller already makes.

No nonconstant scalar on the six logical states remains unchanged under the update. Following the cycle visits them all. Yet two distinct phases always have different indexed futures. If independent shifts of the starting application are declared indistinguishable, this single cycle has one orbit. The result does not furnish an absolute origin.

## The Exact Cut Theorem

All lower and upper bounds below use [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7). The cost depends on the permitted record.

| Reading and target | Minimum | Lower bound and attainment |
|---|---:|---|
| Three-port cut, future identifying the resetting bank | 6 control states | Identical triple and six different futures. The six ordered tags attain it. Three binary registers suffice. |
| Same cut, future ignoring bank names | 3 states | Three reset phases. The active label attains it. This only predicts the unmarked future. |
| Fixed storage positions, clean input, active label | 8 of 12 | Four on each side suffice. For fewer, one possible active side exposes at most three points. Two charts can make them identical. |
| Fixed positions, one unknown substitution, any nonconstant fact of the active label | 12 of 12 | Every omission admits a collision for each pair of different labels. Full repair attains the bound. |

For the last row omit position j and put the active record in its bank. Among the five remaining positions, align any three across two different labels by a projectivity. The two other positions differ. Substitute the rival value at one position in the first history and at the other in the second. The two legal damaged inputs now agree everywhere except j. Their neutral banks are identical. This works for any two labels, so **even one nonconstant yes/no fact about the active label requires all twelve fixed positions**. The bound is over the declared full input class with independent charts, fixed sensors and unknown damage. After the narrow controller rewrites both banks into related charts, its restricted future orbit alone is a smaller class.

[Lean bounds](Minimum.lean) · [Native conflict graph](native/conflicts.json) · [Finite search](search.log) · [All 4,096 masks](audit.log)

## What was supplied

The exchange law does not require a network to carry any message. The example supplies a finite code, wiring, two roles per bank operation, an update and an error class. No particular port or untouchable external chart is supplied. The neutral role is recognized internally. The result applies to distinctions with different subsequent uses. An unused coincidence can disappear and be recreated by the fixed law. If two possible pasts become identical across every live input, control and dependency, the machine can never again act differently *because of that past difference*.

[Verification details and relation to BACKREACTION](Checks.md)
