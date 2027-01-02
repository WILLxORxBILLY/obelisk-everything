# 5. Exactly when can an observation be forced?

## The time and access contract

There are $n$ roles and $m$ totally ordered opportunities indexed $0,\dots,m-1$. At opportunity $t$ a declared pair $(i,j)$ can be compared. The only report is agreement or discrepancy, with no independent absolute-phase test. All views start old. A split resident receives one pulse at an unknown gap $r_i\in[l_i,h_i]\subseteq[0,m]$. Gap $m$ follows all opportunities. All combinations within these bounds are admitted. A common resident always supplies two equal versions in one matched comparison. The bounds constrain the substitute. They do not demand two different pulse times of one shared resident.

Selections are passive. Each selected comparison must use simultaneous versions, or an equivalent stable pair of accesses as in the two-turn collector. For the split trajectory define $b_{it}=[r_i\le t]$. The F18 calculation gives report $b_{it}+b_{jt}$ over the binary field. Nothing in F18 mandates this opportunity order or the one-pulse discipline.

## Theorem 5.1 · Path or explicit evasion

Build a directed graph with one vertex $(i,t)$ per site and opportunity and two terminals $s,z$. For each $i$ add the following free implications.

* Add $(i,t)\to(i,t+1)$ while there is a next opportunity.
* If $h_i<m$, add $s\to(i,h_i)$. If $l_i>0$, add $(i,l_i-1)\to z$.
* Each selected contact adds both directions between its two vertices at that time.

**Silence excludes a split exactly when $s$ reaches $z$.** The source is true and the sink false. Saturating implications cannot turn a true value into a false value. Conversely if the sink is unreachable set exactly the reachable vertices true. Along each site these form a suffix. Its first index, or $m$ for empty, is a legal pulse gap, and both endpoints of every selected pair agree. This constructs the entire evasion. The implication result is proved abstractly in [Relay.lean](lean/Relay.lean).

Give contact arcs length one. A shortest path minimizes the number of selected contacts. It never needs to revisit a physical site, since the intervening segment can be replaced by forward waiting at that site. Its contacts therefore form a simple chronological chain starting after one site's guaranteed pulse and ending before another's earliest pulse. The lower bound also holds for noiseless adaptive selection in the worst case. Follow the all-zero shared branch. Its selected opportunities must already contain such a path, or their evading schedule reproduces exactly that adaptive transcript. A connected undirected graph without the requisite order can fail.

## Theorem 5.2 · Exact error budget and minimum cost

For a fixed selection let $\delta$ be the minimum number of actual discrepancies over admitted split schedules. Give each selected contact unit capacity **in each direction** and each implication capacity $m+1$. Then $\delta$ is exactly the minimum directed cut. Any legal schedule defines a cut by its true set, paying one per unequal pair. A minimum cut has capacity at most $m$ by any legal schedule. It cannot cut a free implication, so its true set gives a legal schedule as above, paying precisely the cut value.

With at most $f$ flipped readouts on either hypothesis, identification is possible iff $\delta\ge 2f+1$. In that case report split iff more than $f$ replies are one. Otherwise split the differing coordinates of a lightest split word between the two error sets. The resulting transcript is attainable on both sides. This is a binary verdict, with no recovery obligation for the schedule, error positions or individual raw signals.

To minimize **fixed** read count, permit all contacts, cost one on each contact arc and zero on other arcs. Send $2f+1$ units of minimum-cost integral flow. If impossible, residual reachability supplies an explicit evasion or low-weight split. Otherwise the optimum uses neither cycles nor opposite flows on the same contact, since cancellation lowers cost. The support attains the requested distance by the cut bound. Conversely any sufficient selection carries that much integral flow by max-flow/min-cut, with cost bounded by its size after cancellation. These prove equality. Different paths may share waiting resources. This is a passive sensor theorem. Multiple destructive uses of a site by separate active paths need a separate interference proof.

[temporal.py](temporal.py) produces the schedule or oriented paths, flow and node potentials. Feasibility and nonnegative reduced costs on all residual arcs certify optimal cost because any cheaper fixed-value flow would give a negative residual circulation. There are $V=nm+2$ vertices and $E=O(nm+n+m)$ arcs. Reject $2f+1>m$ immediately, or stop at the first failed augmentation. With $D=\min(m,2f+1)$, successive shortest residual paths by Bellman–Ford use $O((D+1)VE)$ word operations including certificate extraction and $O(V+E)$ working words besides the output. Unit costs, distances, capacities and addresses take $O(\log(V+E+2))$ bits per word, with separate reading of binary input bounds. A conservative bit bound multiplies the word bound by the square of this width on a bit-cost random-access machine. The opportunity list is explicit. No compressed time horizon is being expanded for free.

## A five-role end-to-end test

Take the ordered pairs $(0,1),(0,2),(0,3),(1,4),(2,4),(3,4)$. Role 0 goes first, role 4 last, and each middle site has seven gap choices. Each branch pair of reports is 10, 01 or 11. There are $7^3=343$ split schedules but $3^3=27$ clean split words. The shared word is all zero. Any one whole path suffices noiselessly, giving three two-probe optima. For one bad reading all six are necessary. Reversing the opportunities permits a completely silent split at gaps $(0,5,4,3,6)$. Two errors already admit ambiguity, since $0\oplus3=7\oplus4$ with bit zero the first report.

Swift finite repair finds 2 and 6 on the actual promise. [Repair.obl](native/Repair.obl) derives the 196-row verdict on the 28 clean outcomes times seven channel choices. [RelayE.obl](native/RelayE.obl) and [RelayU.obl](native/RelayU.obl) then compute the six values from actual operand turns, apply the injected errors, evaluate the derived expression and a smaller circuit, and reverse the grade histories. Separate target columns serve the judgments only. Rust uses the uncollapsed schedule space. Additional checks compare the flow optimum to every subset of the six opportunities for every ordering of the complete four-site graph at distances one through four.

## Theorem 5.3 · Four changes are optimal

In the Boolean output stage, allow arbitrary affine logic for free and count binary `change` products. The raw derived tree has 56 products and 112 XORs. Form each path's OR by $p=u+v+uv$. Output
$$p_0+(p_0+p_1)(p_0+p_2).$$
This majority vote is correct because at most one branch can be corrupted. It costs **four products and nine XORs**, excluding the six XORs injecting errors. These products differ from positive profile `produce` calls.

Here is a small exhaustive lower-bound certificate, independent of the synthesis strategy. Of 64 report words, 61 are attained. The missing integers are 9, 18 and 36. Complete the truth table in those positions with the three low-to-high bits of $j=0,\ldots,7$. The algebraic degrees are respectively
$$4,\ 6,\ 6,\ 5,\ 6,\ 5,\ 5,\ 6.$$
For the unique degree-four completion, **every one of the 126 affine hyperplane restrictions has degree four**. The [certificate procedure](compiler.py) in `minimal` computes these numbers by the binary Möbius transform. For each nonzero six-bit normal and either constant, solve for its lowest set bit. Increasing point order then coincides with increasing order of the remaining five free bits, so the restricted transform uses genuine affine coordinates.

A circuit with $k$ binary products has degree at most $k+1$. Substitute its gate variables in reverse topological order, reducing squares to first powers on the Boolean cube. Each substitution replaces at most one occurrence per monomial by a quadratic, raising degree at most one. Thus a three-product circuit would have to realize the degree-four completion. Remove constant-input products. Setting one nonconstant affine input of the first product to zero on its hyperplane leaves at most two products and hence degree at most three. This contradicts every measured restriction. Four is sharp even with sharing and arbitrary behaviour off promise. This finite certificate is replayed in Python, independently of the Lean structural lemmas.
