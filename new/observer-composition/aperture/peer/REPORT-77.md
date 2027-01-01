# 77 · When the other residents protect W

[76 · Ordinary reuse and a paired test](REPORT-76.md) · [3D experiment](custody.html) · [Eight mathematical plates](evidence/cu-plates.pdf) · [Lean](custody/Guard.lean)

There is an exact test on the **initial** comparison table, even though all the other residents are free to move. It gives different answers for the two original banks. It also separates protecting W from forcing a direct write.

## The contract being tested

Take the fixed finite roster, positive writes and ordered signs of [76](REPORT-76.md). Allow all such writes between residents unless the following condition vetoes one. Let $R_i=B(w,v_i)$ for each position other than W, using the **current** occupants. Call it hot when $R_i=1$, cold when $R_i=0$. During one requested service require

$$\tag{P} R_i=0\ \Longrightarrow\ R'_i=0\quad\text{for every position at every elementary write.}$$

Silence is a comparison result. Calling this *persistence of refusals* refers to the negative reply available to a possible request. It never certifies that a request fired. The operational premise in [76](REPORT-76.md) is permission to continue relying on each such answer without revalidation until release. One may define P on possible updates without installing any recorder. Enforcing a veto on genuine operands is a separate physical undertaking.

**Exactly weakest in a stated class.** Consider the same memoryless predicate on the adjacent pair of W bits at each other position. Conjoin across positions and writes. It sees no names, counts, designated actor, payloads or history. It must admit the intended single A hit on the actual banks. That hit realizes $00,11,10$ at different positions. All three transitions must be permitted. Admitting $01$ as well admits the five-write bypass. Excluding it gives precisely P and rejects the bypass at write two on both banks. This exhausts all sixteen predicates. Even five repetitions of the direct hit violate P. The intended service here is one hit.

There is no claim of a weakest test independent of the observation menu. A single timed comparison at J separates the named pair of words, a constraint on the target column can admit the indirect relay, and protecting W permits changes to its comparisons when other residents move. In particular P and holding W fixed are incomparable on the two-bank family. If a rule must also accept every exact inverse under the **same** local test, $10$ entails $01$. No predicate of this kind can both admit the intended step in both directions and exclude the bypass. Reversing the whole service requires reversing or releasing this extra permission. No arrow of time has been deduced.

## The protection theorem

Call a hot i **exposed** when it hits some current cold resident c other than W,

$$\exists c\ne W\quad B(w,v_c)=0,\qquad B(v_i,v_c)=1.$$

**Theorem 1.** Under P, every admissible finite sequence leaves W continuously unchanged iff every initially hot resident is exposed. If this fails, a closed excursion can change W while preserving the **entire W comparison row at every cut** and returning all signed payloads. It can precede any admissible service with the same endpoint condition if arbitrary finite detours are allowed. Protecting W therefore has exactly the same criterion even when restricted to successful completions of the present first hit. Finiteness concerns the roster. There is no prescribed length bound.

### Local identities and induction

1. An effective $i\to W$ is admitted iff i is unexposed. Indeed $R'_c=R_c+B(v_i,v_c)$ for $c\ne W$. A cold c hit by i is exactly an obstruction. For $i\to j$ with $j\ne W$ only $R_j$ can change. A hot actor toggles it, so P requires a drop $1\to0$. This also proves that each use of an exposed hot actor spends one positive W comparison.
2. **An exposed resident that stays hot stays exposed.** Pick a cold c that it hits. If neither i nor c is the recipient, their mutual hit remains and P keeps c cold, even when W moves. If c is the recipient, its actor must be cold, since c must stay cold. The actor cannot be W because W misses c. If i hits that actor, the actor is a new cold witness. Otherwise i still hits c by bilinearity. Finally if i is the recipient, its actor must be cold relative to W or be W, since i stays hot. In the W case i still hits c. For any other actor, i still hits that actor after the update, giving a cold witness. This proof permits the witness to change every step.
3. Every future hot position was initially hot and stayed hot by P. Apply 2 inductively, then 1 to exclude all writes into W. The claim includes the degenerate case of an empty hot set.

[Guard.lean](custody/Guard.lean) proves the one-step equivalence, survival and forced drop on arbitrary symmetric alternating Boolean tables. The operation is the actual simultaneous row and column shear with diagonal kept zero. The proof needs neither distinct grades nor a basis of fixed probes.

### Converse with an invisible signed excursion

Suppose hot y has no cold neighbor. For each **other** hot j hit by y perform $W\to j$ once. This preserves the whole W row and toggles $B(y,j)$ to zero. Neither y nor W changes. After these steps y hits only W. Now $y\to W$ changes W with every W comparison fixed. Reverse it and then undo the preparation in reverse order. Every step remains effective. With forward products only, repeat a multiplication to finish a period of two or four, since all signed squares here are central signs. This applies also to undoing the preparation. The W row remains fixed on the extra repetitions.

This gives a stronger converse than a single admissible write. Requiring equality of the full W row for the entire excursion still fails. Every comparison of W to a **co-moving** binary combination with fixed coefficients also stays fixed by linearity. A frozen external probe is a different resource.

## The first encounter theorem

Assume $W=XA$, $B(X,A)=1$, $A^2=W^2=1$, $X^2=-1$ initially. Use the same letters for roles where unambiguous. Assume the only nonzero relation of the lifted entry columns is $k=e_X+e_A+e_W$, as verified in [75](REPORT-75.md). Require the whole returned bank to agree with the direct A hit. Other residents may all be written. Consider P-admissible complete explanations, including the direct one.

**Theorem 2.** The following are equivalent.

* A has a cold neighbor at entry.
* Every such explanation has exactly one outgoing use of the A slot, directly into X.
* Every such explanation has a path from the entry A input to the returned X.

In the positive case its contribution actually has odd parity. Neither the unused connections nor the initial signed value of the actor at the moment of contact are certified.

**Necessity of an outgoing use.** Delete A. Let C span the lifted columns excluding A and X. The spans on the two boundaries after deletion are $C+\langle\ell_X\rangle$ and $C+\langle\ell_X+\ell_A\rangle$. They differ because $\ell_A\notin C$ by the sole relation. Writes into A do nothing to this span. Writes between the others preserve it by invertibility. Thus A must act. This is the [75 span proof](REPORT-75.md) and [list induction](passage/Role.lean).

**Direct use and parity.** A is hot at both boundaries. By P it stays hot. If initially exposed it stays exposed. Each use must therefore remove a hit. Only X has a drop between the two boundaries. There can be exactly one use of A and it must be into X. Until that use, the original A coefficient is one at A and zero everywhere else. Immediately afterwards it is one at both A and X. To exclude later cancellation we use an additional invariant.

**Exact input theorem.** Over all P-admissible prefixes, an entry position has a time-respecting payload path into W iff it is W itself or an initially unexposed hot resident. Each possible external contributor can already reach W in one step. No other contributor can arrive even by relay. The paths carry written data. Information encoded in the choice of actions lies outside the model.

Take W together with all currently unexposed hot positions. At the next cut this set can only shrink, by persistence of exposure and P. Every surviving member receives contributions only from the previous set. Indeed a writer into W must be an unexposed hot resident. If a hot resident is updated by a hot actor it becomes cold. If it is updated by a cold actor other than W, it still hits that actor, so becomes exposed. Only W can write into a hot position that remains unexposed. Thus all symbolic coefficients in this shrinking set stay supported on its **entry** members. Conversely W retains itself at the empty prefix. Every initially unexposed hot writer is admitted into W immediately by the local identity. This proves both directions on any initial table. [Lean `exactInputs`](custody/Guard.lean) proves the full equivalence by induction on paths, including retained legs. No bound on prefix length enters.

In particular W never acquires the original A coefficient. At exit its lifted column is represented only by $e_W$ or $e_X+e_A$. Hence $M_W=e_W$. Invertibility forces $M_X=e_X+e_A$. The odd coefficient proves a path. Direct use followed separately from the single drop. This proves both universal assertions from initial exposure even if W moves. It also explains why P can protect the causal contribution without protecting the payload.

**Converse.** On every cold c we have $B(A,c)=B(X,c)$ since $W=X+A$ in grades. If A has no cold neighbor neither does X. Align all hot spectators j other than A and X hit by X using $W\to j$ as in Theorem 1. Now every spectator misses X. Execute the five writes of 76. The only changes of W add the initial X grade, so the spectator replies stay fixed. Inside the triangle the row runs $11,11,11,11,10,10$. Undo the alignment, again preserving the W row. W has returned with its original sign. A has acted only into W, after the last write into X. There is no path from the present A input into X. This proves failure of both universal assertions. The signed identity $W=XA$ is used in this converse. The positive conclusions only need its grade equation, so apply also to the uncorrected odd return of 76.

## What the two installed banks decide

| Bank | Initially cold to W | Hot residents without a cold neighbor | Protection | A-slot use |
|---|---|---|---|---|
| E | P3 = 8, J = 67 | P4 = 16 | can fail | exactly once into X |
| U | P2 = 11, J = 67 | none | forced | exactly once into X |

For E align P0, P5 and A by W. Use P4 on W four times and undo the three preparations. Append the direct hit. These eleven effective writes realize the signed endpoint even on both returns in 76. At cuts 4 through 6 W differs from entry. All its comparison replies through cut 10 are unchanged. On U the corresponding attempt fails at write 3 because P4 hits the cold P2. The specific five-write bypass fails on both banks at write 2, when it would create new hits at J and at the other initially cold position. The four-write relay creates a hit at J at write 2 as well.

**One preparation suffices on E without an eleventh position.** Use grade 100 at P2 on P0 of grade 1. Their positive product has grade 101. Both hit W, so P0 becomes cold. P4 hits 1 and misses 100, so P4 hits 101. All other surviving hot residents retain their old cold neighbors. Theorem 1 now protects W for the entire subsequent P interval. Zero preparation writes fail on E by the invisible excursion. One is optimal. The single preparation is a known effective use, supplied before the protected service. If the original roster must be restored afterwards, use P2 on P0 once again, as the actor squares to one. This extra step is necessary to restore that changed spectator and sufficient after a correct return. It raises the P0 reply, so it requires release. Neither selecting the preparation, issuing it, nor releasing the rule is derived. U requires no preparation. The same control there uses grade 100 at P3 on P0 of grade 14.

**A moving operand.** Use C of grade 8 on E or 11 on U. Each is cold to W, hits A and X and has square $-1$. Use $C\to A$, $C\to X$, $A\to X$, then $C\to A$ three more times. Every step hits. At the direct write the actor has grade 44 or 47. The target becomes $(XC)(AC)=XA$ by anticommutation and $C^2=-1$. The actor returns because $C^4=1$. W never changes and P holds. Thus even both guards together leave room to use the wrong instantaneous signed operand for an obligation demanding the original input.

None of these universal restrictions asserts that the service must start, that the proposed resident is physically connected, or that a stationary refusal has been consumed. The success condition quantifies over complete explanations. The empty word remains possible without a progress premise. [Dependency map and replay](CUSTODY.md)
