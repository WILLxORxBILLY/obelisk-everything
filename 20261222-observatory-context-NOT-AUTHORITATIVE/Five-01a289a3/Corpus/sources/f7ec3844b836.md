# When an exchange can interpret its own answers

These are deductions in specified models. Turn IDs refer to the [ledger](ledger.tsv). The new calculations use the local signed-word compiler and independent enumeration. None is a claim of historical priority or a new Lean verification.

## 1. The same trace can exchange roles and determine a code

Let G be a finite simple undirected graph. A configuration is an ordered adjacent pair (a,b). One legal move changes exactly one slot and leaves a pair that is still adjacent. Every such move is allowed. Fix an edge e={a,b}. Let d(e,C) be the minimum graph distance from either endpoint to any vertex of a simple odd cycle C in that component.

Give each vertex an arbitrary hidden binary mark m(v). Each visited edge uv produces a token

    t(uv) = k ⊕ m(u) ⊕ m(v).

Here k is an unknown but common agreement symbol. The token channel and move menu are explicit assumptions. Adjacency is eligibility to compare. It does not mean that the two binary marks must differ.

**Theorem.** The fewest one-slot moves required to reverse (a,b) is

    min over odd C of  |C| + 2 d(e,C) + 1[e is not an edge of C].

The empty minimum means impossible. Every shortest reversing trace of length n also recovers k. Write t₀,…,tₙ for its tokens including the initial and final edges. For odd n take the XOR of t₀ through tₙ₋₁. For even n take t₁ through tₙ₋₁. In particular the decoder does not need the identities of the intermediate vertices. It does need the trace boundaries and the promise of a shortest reversal.

**Proof.** A shortest route alternates slots. Consecutive changes to the same slot can be contracted to one or deleted. Exchange the names of the roles if needed so the first change is left. The route then slides along a walk v₀=a,v₁=b,…,vₙ₊₁. At step j its unordered edge is vⱼ vⱼ₊₁. For odd n the final ordered pair is (vₙ₊₁,vₙ)=(b,a), giving a closed odd walk of length n through e. For even n it is (vₙ,vₙ₊₁)=(b,a), giving a closed odd walk from b back to b of length n−1 after discarding the two bounding edges. Each mark occurs an even number of times in the indicated XOR. Exactly one copy of k survives.

For even n, decompose the inner closed walk by cutting at repeated vertices until a simple odd cycle C remains among the pieces. At least 2d(e,C) edges outside the selected cycle are needed to reach it and return. Thus n≥|C|+2d(e,C)+1. For odd n, select a simple odd cycle in the closed walk of length n. If it contains e the bound follows. Otherwise remove the first occurrence e from the cyclic walk, leaving a walk from b to a containing the selected cycle's edges. Its prefix to the first visit to C and suffix from the last visit to C each have length at least d(e,C). Neither counts the selected cycle's edges. Restoring e gives the claimed bound.

Conversely, if C contains e, follow C beginning with e and append e once more. The alternating slots give a reversal in |C| moves. Otherwise put the nearer endpoint second. Walk from there to C, around C and back along the access path, bounded on both sides by the starting edge. This gives |C|+2d+1 moves. If a walk proposal makes a slot repeat, delete that idle change. The lower bound already precludes an improvement over a minimizing candidate. ∎

**Sharpness of access.** A triangle costs three from one of its edges, four from a pendant edge touching the triangle and six one edge farther out. The last two reversals use an odd interior trace even though their durations are even. A square alone has no reversal. Complement the marks on one bipartition class and flip k to get the same tokens and opposite interpretation forever. On an odd cycle the tokens alone suffice for calibration even if every move is disabled. Thus the equivalence of feasibility requires the stated move menu. E090 supplies the polarity problem, F058 the role problem, G037 the concern about productive scheduling, C049 the warning that endpoint equality may itself be inaccessible.

[Independent checker](odd.py) compares simple-cycle costs with shortest paths in the ordered-edge graph and checks even vertex incidence and odd length on a shortest certificate per reachable undirected start. Reversing the role names covers the other orientation. It enumerates 33,861 nonempty labelled simple graphs on 2–6 vertices, or 33,866 counting the five edgeless cases. Among 502,170 ordered starts, 55,912 fail and 446,258 succeed. Counts by cost are [here](odd.json). The universal claim follows from the proof above.

## 2. Where a triangle comes from

Let B be a symmetric binary comparison, silent on the diagonal, with B(a,b)=1. Admit formal terms whose row against each common probe is the XOR of the two constituent rows. Extend symmetrically. Then a,b,c=a+b and 0=a+a have rows 01,10,11,00 on a,b. Moreover B(a,c)=B(b,c)=1. The three nonzero profiles form an active triangle. The symbols outside this two-generator span may carry further information. These are generated profiles, with no guarantee of three available physical actors.

At any common probe t, put x=B(a,t), y=B(b,t), z=B(c,t)=x⊕y. Compare their answers in pairs. The three tokens are (z⊕k,x⊕k,y⊕k). They visit exactly the three edges on a shortest role reversal. Their XOR identifies k. Any two leave k ambiguous as x,y vary freely, as they already can over the four formal probes. All eight encoded triples occur. With a private flip at every edge there is no such decoder. Crucially B(a,b), B(b,c), B(c,a) are all positive. Treating those three positives themselves as the disagreements of three binary marks would be inconsistent. The comparison of answers at a common probe is the additional level.

[Native seed](native/seed.out.json) · [Two-token collision, three-token decoder and XOR circuit](native/polarity.out.json)

## 3. A signed lift changes the return law

Take anticommuting Hermitian involutions P,Q and choose the Hermitian product iPQ. Define

    L(P,Q)=(iPQ,Q)             R(P,Q)=(P,iPQ).

Each updated pair is again anticommuting and Hermitian with square I in each slot. Ignoring signs is exactly the preceding one-slot XOR move on the active triangle. Keeping signs gives

    L²(P,Q) = (−P,Q)            R²(P,Q) = (P,−Q)
    LRL(P,Q) = RLR(P,Q) = (−Q,−P).

For instance L takes (P,Q) to (iPQ,Q), R then gives (iPQ,−P), and L finishes at (−Q,−P). Repeated L gives i(iPQ)Q=−P. The other identities follow by multiplication in the opposite slot. Consequently the two shortest unsigned paths have the **same** signed endpoint in this lift. Neither their equality nor the minus sign is evidence of path interference. A sign on an observable reverses its outcome convention. A global sign on a state vector disappears in its density matrix.

A stronger restriction follows if one asks for a coherent unitary implementation fixing Q and carrying P to s iPQ, s=±1. Conjugation carries iPQ to i(s iPQ)Q=−sP. A second application of the same conjugation therefore sends P to −P for either choice of s. The move is realized by conjugation with (I−s iQ)/√2. A stateless, fixed, unitary lift of this kind cannot give the unsigned two-step return on oriented observables. A second pulse of opposite sense can undo the first. A context-dependent sign convention or a different class of maps changes the question.

**Exact record cost.** Choose the unsigned axes X,Y,Z, with Y=iXZ. There are six ordered pairs of different axes and four sign choices each. All 24 are reachable from one because L,R connect the six unsigned pairs and their squares flip the signs independently. With only the ordered axes visible, every allowed future still factors through six classes. Two more binary answers are necessary and sufficient for the signed endpoint. With the left sign visible, there are twelve present records. Read it again after L. Relative to the fixed axis convention the new left sign is the product of the two old signs times the known orientation of iPQ for that ordered pair. Division recovers the old right sign. Therefore the future quotient has 24 classes. A single reusable sign readout and one change are sufficient, with zero changes insufficient. This is a readout assumption. The comparison table alone supplies no such sign detector.

**Order matters to admission.** From any signed pair LR and RL have different ordered unsigned axes. L² and R² commute and both preserve the unsigned observation. They can still leave independent actual records. A return through L² is distinguished from doing nothing by the left sign. Conversely L⁴ is the identity on the entire signed record. Preserving whether four steps actually occurred requires further history. This separates the role, sign and occurrence targets within one model.

[Native signed products](native/signed.out.json) · [Finite quotients and probe minima](native/access.out.json) · [Construction and assertions](signed.py)

## 4. A control for the quantum claim

In a separate experiment supply a coherent path qubit and compare a sign on one arm with a reference. The initial density matrix has all entries 1/2. Conjugate by diag(1,u), u=±1, and test the original rank-one projector. The probabilities are 1 and 0. Replace the preparation by I/2 and both become 1/2. This is a check on what **additional** preparation and comparison could make a relative sign consequential. No interferometer or path sign follows from the exchange graph. [Native check](native/interference.out.json)

## 5. When the probe moves too

This part connects the open questions at E090, F058 and D044. A reversal of roles can leave the observer blind to the very triangle it traverses. The obstruction is computable.

Let V be a finite binary vector space of possible initial probe states w, all allowed. Each time j has a known linear comparison ℓⱼ on that initial state, obtained by pulling the current question back through its probe transport. The returned bit is k⊕ℓⱼ(w). The same unknown k is used throughout.

**Recovery criterion.** The token history determines k exactly when an odd subset of the pulled-back questions sums to zero in V*. The least number of tokens needed is the smallest size of such an odd dependency. The whole history determines both w and k exactly when in addition the questions span V*.

Indeed, stack the rows as M. Opposite polarities collide precisely when M(w+w′)=1, the all-ones vector. If 1 is outside the image, a linear functional vanishing on the image and taking 1 to one exists by extending a basis. Its support gives the odd dependency. Conversely XOR on that support returns k. Apply this equivalence to any proposed subset to obtain minimality even among nonlinear decoders. Once k is known, solving Mw recovers w precisely for full rank. When only a subset of preparations is admissible, replace V in the collision test by the set of pairwise differences of allowed preparations. The linear necessity need no longer hold.

**Transport test.** Start with a,b, c=a+b in the alternating binary plane. For the three edges visited before the last step of LRL the pair differences are c,a,b. Each change uses the transvection T_v(w)=w+B(w,v)v, first fixing b and then c. Choose whether the unknown probe participates in each change. The response to pair p,q is k⊕B(p+q,w_current). Since T_v is self-inverse and preserves B, the effective questions are obtained by moving the transvections onto the labels in reverse time order.

| Probe follows first move | Follows second | Effective labels | Token strings out of eight | k recoverable |
|---|---|---|---:|---|
| no | no | c,a,b | 8 | yes |
| no | yes | c,a,a | 4 | no |
| yes | no | c,c,b | 4 | no |
| yes | yes | c,c,c | 2 | no |

With full participation, (w=0,k=1) and (w=a,k=0) both emit 111. Even an arbitrarily long sequence of common symplectic moves preserves the same comparison, so simply waiting cannot distinguish them. For each failed rule one suitable additional calibrated binary probe suffices in this model. If new questions instead share the unknown code and must be nonzero, the two mixed trajectories each need one more label and the fully co-moving trajectory needs two. Only all three distinct nonzero labels can give an odd dependency. A zero question directly reveals the code. [Native records and minima](native/transport.out.json) · [Construction](transport.py)

A static reference is sufficient but not generally necessary. On LRLR let the probe follow only the two inner changes. The five effective questions including the endpoints are c,a,a,a,b. Every contiguous window of four fails. Positions 1, 2 and 5 together recover k. Here no two consecutive moves leave the probe transport switched off. [Native window check](native/mobile.out.json) · More generally the witness lies in the space of effective questions, not in the motion of any one object. For vertex marks the rows are edge incidence vectors. An odd dependency is precisely an odd-cardinality subgraph of even degrees, which decomposes into cycles including an odd one. For transported probes, the physical graph can have a triangle and the effective questions can still lack one.

This criterion gives a test for a proposed internal observer. It neither guarantees that an allowed interaction produces the required rows nor that a system can retain and combine the replies. The historical observation, action and execution questions are separate.
