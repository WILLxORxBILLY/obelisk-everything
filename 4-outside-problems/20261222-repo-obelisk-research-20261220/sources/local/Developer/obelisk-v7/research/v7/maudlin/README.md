# Does the GHZ sign select an order of influence?

[Retention, composition and the cost of a forgotten label](Retention.md) · [Other sessions](Sessions.md)

[Unordered networks, circular order and distance](Network.md) · [Two experiments and the sharp quantum bound](History.md) · [One-bit no-signalling comparison](Retained.md)

Written deduction and executable study, separate from the guarded registry.

[Maudlin, The Great Rift in Physics](https://arxiv.org/pdf/2503.20067), pp. 23–27, especially predictions 1 and 2 and Fig. 4, assumes independent settings and argues from perfect three-lab correlations against causal locality. His further conclusion concerns relativity. Here we isolate what the correlations determine about direction in a specified classical simulation. [Tessier et al.](https://arxiv.org/abs/quant-ph/0503047) already give the n−2 communication result for GHZ Pauli products. Our question concerns all minimizing directed graphs under the one-round restriction below. No priority claim.

## The correspondence

Write Z = 0, X = 1 for settings and U = 0, D = 1 for outcomes. Maudlin's odd U at ZZZ means even D. On the four even-weight settings the required XOR of outcomes is

    x       000  011  101  110
    q(x)     0    1    1    1

Obelisk's signed product ZZZ · ZXX · XZX · XXZ is −I. The middle cell contributes XZXZ, the other two square away. The four operators commute in pairs. In a scalar local assignment every factor occurs twice, giving +1. The same sign appears as the XOR of the four target bits. This is the obstruction to splitting the target into three functions of the respective local records. A shared random seed independent of settings cannot help. Each perfect equation holds on a set of seeds of probability one, hence so does their finite intersection. This also covers factorizable stochastic responses by including local random tapes.

For a concrete decoder set A and C outputs to zero. At B, 000 and 101 have identical local record and opposite targets. Either remote setting repairs this collision. With A's bit, B returns A OR B on the promised inputs. The separate SAT calculation allows all three functions to vary. It counts zero local tables and 16 per directed link (four freely chosen entries across the two send-free response functions, then four forced entries at the receiver).

## Which directed graphs work at minimum cost?

Choose n ≥ 3, one simultaneous round, a fixed graph and one raw setting bit per arrow. Each lab sees its own setting, its incoming settings and the shared seed. No relay. Extend the table to all even-weight inputs by q(x) = floor(weight/2) mod 2. Equivalently q is the XOR of all pair products, since binomial(w,2) has this parity.

**Claim.** Minimum graphs consist of two disjoint stars, each pointing into its center. A singleton counts as a star. There are binomial(n,2) times 2^(n−2) labeled possibilities.

1. With fewer than n−2 edges there are at least three weak components. Vary one setting in each of three components, fixing the rest to zero. Each component's total output sees at most one varied bit. This gives the impossible three-lab table.
2. At n−2 edges a solution therefore has two components, both trees. Write their output parities as F(u), G(v) and input parities as p(u), p(v). On the promise p(u)=p(v), the cross terms in q equal p(u)p(v)=p(u). Thus F(u) XOR q(u) depends only on p(u), by fixing one v of each parity. The same holds for G. A function of one parity bit is affine, so every pair within either component has mixed binary difference one in its component output (XOR the four values obtained by varying that pair). Some lab must see both bits. Adjacent vertices in a tree can only meet at one endpoint. Vertices at distance two must both send to their common neighbor. Larger distances are impossible. This forces inward stars, including either orientation for a two-vertex tree.
3. Conversely the first center returns q(u) XOR p(u), the second q(v), and all leaves zero. Choose two centers and assign each remaining vertex to either one. This proves the count.

The count is sensitive to timing assumptions. For a fixed total order with every arrow forward, partition the labs into two nonempty unlabeled blocks and take the latest lab in each as center. Exactly 2^(n−1)−1 minimum graphs remain for **every** order. For an even split of six labs the busiest receiver needs only two incoming bits. A single receiver plus an isolated lab needs four.

## The whole distribution and what it hides

Choose the usual GHZ plus state in a rotated basis, (|+Y⟩^⊗n + |−Y⟩^⊗n)/√2, with |±Y⟩ = (|0⟩ ± i|1⟩)/√2. Z interchanges these states and X interchanges them with phases ±i. Every nonempty proper product has zero expectation by orthogonality at an untouched site and a touched site. The full expectation is cos(π weight/2). Expanding the outcome projectors gives

    P(y|x) = 2^(−n) [1 + (−1)^weight(y) cos(π weight(x)/2)].

For every graph above add to the outputs a shared uniform even-parity mask and XOR each output with its own setting times a single shared independent fair bit. The mask makes each parity class uniform. The extra bit randomizes parity exactly on odd inputs. This gives the entire law for this two-setting menu, including the contexts Maudlin sets aside. All proper marginals are uniform.

Thus even the full probability table identifies neither a link nor a preferred order. This is a second Obelisk recovery question with graphs as states, the table as record and the graph as target. Every minimum graph lies in one fibre. A proposed additional probe in the simulator is to invert a particular wire before decoding. For three labs using the OR decoder, inverting the actual wire reverses the required parity precisely when the receiver chose Z, on two of four promised inputs. An absent wire has no effect. This intervention requires access to the simulator's internals. It is no laboratory operation supplied by GHZ theory. The result concerns identifiability within these completions and leaves Maudlin's spacetime argument separate.

## Replay

Run `python3 check.py` here with the local frozen Obelisk Core executable, or supply its absolute path as argument. The native word, SAT and finite steps returned receipt `5fae2e33d61eebb1fb93b83ec5290ebed1e749a2cb72dc0d56ccbb9df7d93967`. Independent binary elimination over unrestricted local truth tables found exactly 6, 24, 80 and 240 minimizing graphs for n = 3 through 6 and no cheaper graphs. The script checks every constructed parity table through six and every masked distribution at three.
