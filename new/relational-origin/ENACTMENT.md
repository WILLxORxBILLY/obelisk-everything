# Which encounters must actually happen?

[Open the five experiments](enact.html) · [Replay](enact/replay.sh) · [Earlier work on the radical and the reader](PARTITION.md) · [Source heads at first read](heads-42.tsv) · [At handoff](heads-43.tsv)

**A single firing can force all the rest under one extra local response law.** This holds starting from just two retained items with positive comparison. Without that law, even infinite positive activity with fresh terms at every step can miss exactly one enabled ordered pair. The complete profile receipts of that run can coincide forever with those of a fully served run.

## The law on actual relationships

Each ordered pair is due once when both items exist and their fixed comparison $B$ is positive. Retain the items. A real $x\to y$ has output $z$ with $B(w,z)=B(w,x)\oplus B(w,y)$. If $w$ has actually met one maker in either order, it hits **exactly one** of the other maker and $z$.

**Require $w$ to fire as first maker with that unique target, if it has not already done so.** Include the case where $w$ is the other maker. Each conclusion is required at a finite cut. No common beat, deadline, physical archive of the run or order on independent acts is assumed.

[35](REPORT-35.md) proves that this law forces both directions and reduces all paths of actual encounters to length at most two. Complete service is equivalent to the law plus a crossing by an actual encounter of every cut dividing an active comparison component. For the two starts, the first real encounter supplies the crossing. For $n$ connected free starts, $n-1$ well-chosen starting encounters suffice and are necessary to force the rest by these implications. With the full bank of distinct nonzero profiles installed instead, the universal lifted radical increases the lower bound to $r$ in even rank $r\ge4$. Four suffice in rank four. The bound counts starting calls, excluding calls owed in response.

## The law on continuing activity

[36](REPORT-36.md) gives another exact condition for an infinite productive stream of retained **terms**. Call $u$ recurrent if it compares positively with infinitely many actual outputs, counting repeats. Require every recurrent $u$ to issue each enabled $u\to v$ eventually. That condition and a recurrent item in each active component are jointly necessary and sufficient.

Why can a single point suffice? For any neighbor $v$, the forced chain $v_0=v$, $v_{j+1}=[u,v_j]$ has strictly increasing term size. Comparison with $v$ alternates. Thus $v$ is recurrent too. Every finite connected active start has a recurrent point in every infinite productive stream. On countable connected starts this guarantee holds exactly when some finite list of starting comparison rows distinguishes the ends of every initial positive edge. The infinite ray fails. Both results characterize the weakest **run property**, up to equivalence. Neither designates a unique implementation.

## What a selector still has to establish

[Observer 33](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d929967/new/observer-composition/REPORT-33.md) supplies an internal choice and routing mechanism. Section 4 studies actual gate activation and delivery on a fixed network. The following checks concern which **identity pairs** a run serves.

1. Specify what an encounter discharges. If an address is reused, identify which actual operands were present. A silent probe, an enabled production and an issued positive production have different meanings. A repeated receipt need not introduce a new term. Counting firings is another demand.
2. Exhibit the response law and the component crossings on **every admitted maximal continuation**, or prove the recurrence criterion under its hypotheses. A script, a common extension of any two finite prefixes and inclusion-maximal closure each answer a different question. With all maximal paths admitted, an unpaid terminal or an infinite path avoiding the designated payment refutes compulsory service. For $k$ reachable pending states the sharp bound in the absence of either failure is $k-1$ skips.
3. If a physical recipient can be overwritten, show why an outstanding obligation persists or specify its replacement. The retained-term theorem requires that old items survive. When later evidence is demanded, separate the reachable readings for the two answers throughout the allowed future operations. Exact undo of every distinguishing coordinate rules this out.

[37](REPORT-37.md) proves the infinite collision on two starts. Even an unbounded deterministic device driven only by ordered profiles and their lifted readings has identical behavior on both runs. Even a device seeing identities cannot force service if it admits a lift of each base move from every reachable state and all resulting infinite paths count. There is **no autonomous progress theorem** for the passive radical or the transported reader. The choice of a positive target can be intrinsic while taking the step is an extra requirement.

The Dec 29 permission question, ELLIS-choice, actual decisions and the separate counting questions are mapped in [35 `1](REPORT-35.md#1--what-the-current-sources-already-prove). At the [later framework head](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6927abc8/framework-20261223/related/ELLIS-way.md) ELLIS-choice is unchanged and WAY studies insertion on a chosen net. The [algorithm update](https://github.com/WILLxORxBILLY/obelisk-everything/blob/87859898/algorithm-20261223/ALGORITHM.md) completes the small sizes in the irreducibility proof. Neither supplies universal activation for retained encounters.

## Five vector figures

[1 · Complementary targets](evidence/enact-1.svg) · [2 · Rank-four coverage](evidence/enact-2.svg) · [3 · Escape](evidence/enact-3.svg) · [4 · Identical receipts](evidence/enact-4.svg) · [5 · Exact undo](evidence/enact-5.svg)

The [offline explorer](enact.html) includes all five experiments. The buttons issue chosen acts, change assumptions and compare consequences. The simulation is a witness to feasibility.

## Reproduce

From this directory with `B` set to the absolute path of the [pinned interpreter](CHECKS.md) and Lean 4.15.0 on PATH or in `LEAN415`, run `bash enact/replay.sh --visual`. The downloadable archive has the pinned Rust sources and a `START.md`. Tested with Rust 1.90.0 and Python 3.12.14. Omit `--visual` to skip Python Playwright 1.62.0 and Chromium 156. Set `CHROMIUM` to an executable path if needed.

| Evidence | Scope |
|---|---|
| [Incidence](enact/Incidence.lean) · [Escape](enact/Escape.lean) · [Traffic](enact/Traffic.lean) · [Erasure](enact/Erasure.lean) | Lean checks the two local criteria, propagation, escape, path lifting, indistinguishability and inverse lemmas. The listed declarations use at most `propext`, `Quot.sound` and `Classical.choice`. |
| [Closure](evidence/enact-closure.txt) · [Streams](evidence/traffic.txt) | All rank-four seed sets through four, path, clique and star minima through eleven starts, ray examples and two aligned 4,096-call prefixes. The general seed count and infinite collision have written proofs. |
| [Complement and undo](evidence/enact-native.txt) · [Echo](evidence/echo-native.txt) | Three native scripts including paired 96-call prefixes, with 56 judgments independently reversed. The interpreter checks supplied operations on profiles. |
| [Visual audit](evidence/enact-visual.txt) | Five regenerated SVGs, three viewport widths, 64 seed and rule variants, 30 minimum lists, both streams and their references compared with Python. |
