# Must an exclusion be returned?

[Rotate the five-by-five example](index.html) · [General Lean proofs](Return.lean) · [Examples](Example.lean) · [Lean verification](check.log) · [Diagram checks](diagram.log)

## The Unspecified Reverse Theorem

Start with separate types of sources, targets and records. A record has one source and one target. There is no target-to-source map and no second log. In [One.independent](Example.lean) the same lone forward record is compatible with either an empty or a full return relation. Nothing in the data forces a reverse. The two extensions are tests of necessity, never premises of the starting model.

If exclusion means that two conditions cannot jointly hold, reordering the two pieces of evidence describes the same prohibition, as in the [earlier semantic audit](../exclusion/Audit.lean). That logical symmetry gives no second directed event.

## The One Log Theorem

The [previous result](../complement/Partner.lean) used an undirected predicate, but the claim that symmetry was necessary for the underlying incidence identity was too strong. From a single forward log and any family of sources S, describe the targets common to all of S. Consider all sources that reach those targets. Their common targets are precisely the original ones. They include those targets by definition and can have no others since the original sources are among them. [Log.static](Return.lean#L19) uses forward records only. The second description is a test on the same entries, not evidence for an exclusion in the other direction.

## The Source Return Theorem

Now test **additional** independent tables F from X to Y and G from Y to X. Write F[S] for targets reached by every source in S, and G[T] analogously. Brackets denote common targets, not unions. These are descriptions, with no clock or execution. A triple-return law is F[G[F[S]]] = F[S]. Its counterpart starts on the other bank. Independent records need not satisfy even the first law, as [One.fails](Example.lean) shows.

A source x belongs to G[F[{x}]] exactly when each of its outgoing records has a reverse. Requiring this for every point on both banks is equivalent to full reciprocity. Hence requiring the original participants to survive would put the desired symmetry back into the premise. [reciprocity](Return.lean#L36)

## The Missing Source Theorem

Triple return on singletons has a weaker consequence. If x reaches y but y does not reach x, then G[F[{x}]] omits x while its common forward targets equal the entire profile of x. This is [loss](Return.lean#L56). Distinct individual rows are insufficient to prevent this.

The concrete model uses separate banks with local coordinates. Its two directed tables happen to use the same numerical array. The reverse table is supplied separately, not obtained by transposing the first.

| Source | Forward targets | Source | Reverse targets |
|---|---|---|---|
| A | 2 | 1 | B |
| B | 1,2,3 | 2 | A,B,C |
| C | 2,3,4,5 | 3 | B,C,D,E |
| D | 2,3 | 4 | B,C |
| E | 3,5 | 5 | C,E |

D reaches 2, while 2 misses D. The common reverse targets of 2 and 3 are B,C. Their common forward targets are 2,3. The profiles return exactly. All rows and columns are distinct, nonempty and proper within each table. Both laws hold on all families, including the empty one. Eight of the 32 starting subsets in each direction lose at least one original point at the middle test.

## The Indispensable Source Theorem

Fix F and a record x to y. Call x indispensable if any family of sources with common targets exactly the row of x contains x. This is a condition on F alone. It permits the empty family in the definition, with all targets common to it.

**Across every G satisfying both triple-return laws for nonempty starting families, the reverse y to x is forced iff x is indispensable.** [exactNonempty](Return.lean)

Necessity of the reverse for an indispensable source follows from the missing source theorem. Conversely, suppose some family omitting x reproduces its row. To show a reverse need not be forced, construct G by taking the transpose and dropping all returns to x. Any requirement from x in the forward test can be replaced by that family's requirements. A nonempty reverse input never returns x, so the second test also holds. This construction witnesses nonnecessity. It does not specify a physical return law.

If both laws are tested on **all** starting families, a reverse is also compulsory when every source reaches y. In that case starting with no targets places every source in the intermediate family. The triple test requires y to reach them all. For the converse keep returns to x only from universal targets. [exactReverse](Return.lean#L104) proves the exact disjunction. All conditions here are additional to bare exclusion. Neither irredundancy nor a collection of return tests is derived from the existence of a record.

## Verification

Run `sh replay.sh` for both local modules under Lean 4.36.0 with one job and warnings as errors. Run `node test.cjs` for all 64 starting subsets in the standalone SVG viewer. The simulated document tests data and numerical coordinates, not browser rendering. This is a structural comparison of records. No decoder, collision or minimum repair experiment is assumed.
