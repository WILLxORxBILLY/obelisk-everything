# Can a vacancy choose the next write?

[Step through both arrivals](Turn.html) · [Local rule](LocalTurn.lean) · [Necessary condition and return](Necessity.lean) · [Arbitrary probes](Outside.lean) · [Audit](proof.log)

**A vacancy selects its refill. The refill restores a choice between two destinations.** A signed comparison inside the existing persistent registers is sufficient to alternate those destinations indefinitely. The visible mixed interaction cannot extract that comparison, even with adaptive help from other sites.

## Where the choice appears

Take two sites L and R on one field and B on the other. Each write uses the other two sites as sources. Zero means vacant. F is zero if a source is vacant, returns a repeated active label, and otherwise returns the third label. Each destination combines its visible value with the command by XOR. Four identical writes restore the entire register. These are the assumptions of [Contact](Contact.lean), using the earlier register interface.

With L vacant and both sources active, L alone can receive a productive write. Afterward both L and R can. Writing L again reopens L. Writing R transfers the vacancy. Either individual write has an inverse. A rule reading just its two sources still sees exactly those same sources after firing. Hence a unique enabled write cannot change address on such a rule [even with hidden source values](LocalTurn.lean#L12). The same reasoning applies to any fixed set of distinct-target writes with unchanged sources.

For any matched full state, fire L four times or R four times. The two last refills arrive from different vacancies at the **identical microscopic state**, with the same starting point and elapsed count. The requested next address for through transfer is opposite in the two histories. [Direction](Contact.lean#L80) gives the exact minimum repair on this pair. Retain which address was just filled, one bit. Every successful refinement must separate the two. This concerns all legal incoming histories before a policy restricts them.

## A local rule without a scheduled sequence

Restrict now to three distinct active labels at the full visits. Use the [existing 16-state writes and signed quaternion projection](Sign.lean) on each register. At each destination let x be its signed value, y the same-field source and z the opposite-field source. Use this same test at both sites.

    Accept if the ordinary command is productive and x ≠ −(y z).

No address, arrival tag, step number or vacancy flag is an input. At a hole the vacant site's projection is ±1 and the product of its two distinct active sources is imaginary. At full occupancy the two products of the L and R values in opposite orders have opposite sign. Exactly one gives the B value. The destination on the left of that successful product accepts. [Local uniqueness](LocalTurn.lean#L35) covers the full contacts and their single-site departures.

Two consecutive writes to that destination empty and refill it. They restore its visible value and negate its signed value. This switches the winning order. Starting at (i,j,k), the four full visits are

    ( i, j,k)   L accepts
    (−i, j,k)   R accepts
    (−i,−j,k)   L accepts
    ( i,−j,k)   R accepts

The eighth write returns all three complete registers. The order is an output. Reading signed products is an additional permission rule. Reversing the product order also works. For full-state decisions using only the projected triple, invariance under the 24 signed quaternion frames and covariance under site exchange leave [exactly these two choices](Frames.lean#L30) on distinct matched triples. Identical same-field registers obstruct an anonymous unique choice. The frame assumption concerns the projection. [Exact checks](study.py) also give an automorphism of the abstract full group swapping 1 and 2 while fixing 11. It changes the selected generator lifts, so it is a different symmetry requirement.

## Which arrivals are reversible?

[Half](Orbit.lean) and [returned](Necessity.lean#L61) show that an incoming vacancy returns exactly after eight autonomous writes if and only if the next full decision retires the opposite participant. One incoming vacancy per full state qualifies. The other bounces once and enters the same cycle. The individual writes are reversible on all inputs. The resulting state-dependent update is reversible on the recurrent subset. Arbitrary initial arrivals cannot all be recovered.

## What any successful rule has to see

[Forced](Necessity.lean#L14) proves an equivalence for any allowed register law. If every chosen empty-and-refill changes the next address, then even an externally forced visit to the unchosen site would flip the decision. To see why, follow three chosen visits. Their addresses are i, opposite i, i. Full visits commute and each squares to the identity, so these three have exactly the effect of visiting the opposite site alone. They reverse the decision.

Consequently either same-field register can carry the difference that matters. [Sensor](Sensor.lean), [needEither](Necessity.lean#L34) and [outside](Outside.lean) use Obelisk.recovery_iff_constant_on_fibres directly. Compare a full state with the result of visiting one address twice in elementary writes. The target is the next address. The visible states agree and the target flips. Even if an arbitrary environment sees its own entire state, can update that state freely and chooses each command into the protected site adaptively, the two runs give identical observations whenever the protected site exports only its visible label. This holds for every finite probe sequence from identical surroundings. One binary refinement is necessary and sufficient on each pair. The signed order realizes the decision in the quaternion construction. A prearranged correlation in the environment or an output sensitive to hidden values changes the hypotheses.

## Evidence and scope

- Lean 4.36.0 checked 43 side-study theorems plus recovery with one job, warnings as errors and only the three permitted axioms. [Probe](Probe.lean) and [report](proof.log). No live registry changes.
- [Exact exhaustion](checks.txt) used all 384 full distinct contacts and 768 one-hole arrivals per policy. Each signed order gave 96 cycles of length eight. A rival persistence law with a supplied hidden parity and cyclic label convention did too. Flat XOR with visible priority on label pairs gave period two. Alternation alone cannot select the quaternion law.
- [Checked receipt](turn.json) verifies both finite binary examples with the pinned native engine and local suite. The second finite record uses the common visible snapshot. Lean extends that result to every allowed probe. [Earlier controls](old.log) and [vacancy checks](restored.log) matched their saved outputs after retrying a local wall-time failure. [Trace checks](trace.cjs) exercise the viewer logic with a DOM stub.
- Run `sh replay.sh` here to replay the earlier checks, compile the eight modules sequentially, audit the axioms and compare fresh results. The result is for this isolated three-site contact. Other simultaneous contacts and preparation of an aligned arrival from unconstrained inputs require separate arguments.
