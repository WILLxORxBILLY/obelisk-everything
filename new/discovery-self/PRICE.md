# Literal display has an exact exponential reversibility price

[Construction and tests](finite.py) · [All results](finite/sizes.json) · [Explicit permutations at rank two and horizon six](finite/permutations.json) · [Decoder table](finite/decoders.json)

Use the [same fusion interface](DECODER.md) with N=2^r profiles, including zero. Start at a single reset, profile zero and display zero. Each command acts by a permutation of a finite internal state set. At every positive step through horizon T the **current** display must equal the last answer B(x,a), with x the pre-command profile. No stored display before the step is available to the observer. No demand is made after T. Neither the terminal profile nor the profile at reset is required as a separate output.

The exact minimum number of internal states is

    1                       T = 0 or 1
    3N/2                    T = 2
    (3N−1) · 2^(T−3)        T ≥ 3.

By contrast, with two consecutive samples and XOR, 2N states suffice forever. The comparison here concerns internal reversibility and the display interface. A direct transition output with uncharged disposal of the old answer changes the question. An external previous-bit register, if used, also has a cost.

## Lower bound

For t < T, two histories of length at most t reaching different profiles cannot share an internal state. A single further argument separates them. Different current bits also require distinct states. Write m_t(x) for the number of distinct internal states reached at profile x through t, ignoring the bit. At t=1 each profile occurs with bit zero. The reset can share its state with the zero command result.

Fix a destination y and a displayed bit b. For each source x satisfying B(x,y)=b the command a=x+y sends **all** m_t(x) states injectively into that destination and bit, because B(x,x+y)=B(x,y). Consequently the lower bound on that bucket is the maximum of the source counts over x, taking zero for an empty set. There is no sum across different commands. Within one command the destination profile determines the source uniquely.

Starting with one per profile this gives, for 2 ≤ t < T,

    m_t(0) ≥ 2^(t−2)
    m_t(y) ≥ 2^(t−1) for y nonzero.

For nonzero y both buckets can use a nonzero source (y itself for zero, a positive partner for one). For zero only the zero bucket occurs. These bounds double at each subsequent step.

At the final step count just displayed bits. Zero input maps every internal state reached through T−1 injectively into bit zero. A fixed nonzero input maps the N/2 positive source profiles injectively into bit one. They are nonzero and carry the larger count. Adding gives N+N/2 for T=2, and (N−1/2+N/2)·2^(T−2) thereafter.

## Matching upper bound

Allocate nested pools by profile and displayed bit through T−1. At each enlargement keep the injections assigned in earlier rounds. For one command, inputs of a given destination profile have just one source profile. Each destination bucket can therefore be enlarged to the maximum above and unused slots assigned injectively. Other commands can reuse these slots. The counts are nondecreasing and every newly needed slot is reached by a maximizing command. The initial zero profile slot can be the reset state itself.

At T pool by bit alone. The maximizing zero demand is the full previous population. The maximizing one demand is half the profile space times the larger count, specifically (N/2)·2^(T−2) for T≥3. These capacities contain the earlier slots of each bit. Extend each partial command injection to the new sources within each target bit pool. Finally biject unused domains with unused images per command. This gives permutations, with no need for a time-dependent controller.

The [archived capacity theorem][cap] counts lifts with a visible-state interface and preparation for each visible state. Here there is one reset and the last layer exposes only a bit. The formula above is proved directly for these quantifiers. It is a mathematical argument with executable witnesses, not a new Lean check of the closed form.

## Reproduction

The implementation exhausts the 16 two-sample truth tables on four profiles by eliminating impossible history states. Four work, two permit an onto zero command, and self-silence selects table 6 (XOR). The sufficiency of the surviving reversible decoders follows from their explicit lifts. [Native force and derive](finite/Decode.obl) check the last selection. Swift repair confirms the two needed criteria in the offered vocabulary. The code constructs permutations for 28 rank/horizon settings, checks bijectivity and propagates every reachable (internal state, reference profile) pair at each depth. The [sizes](finite/sizes.json) order is N, horizon, literal minimum, unbounded relative-state count. At r=2 and T=12 the counts are 5,632 and 8, or 13 and 3 internal bits respectively.

Use the [same exports](REUSE.md#native-replay) and run

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B finite.py
diff -r finite "$tmp"
```

Exit 0 on CPython 3.12.14. A symbolic state count is not execution time.

[cap]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/checks/lean/Chain.lean#L2970-L2982
