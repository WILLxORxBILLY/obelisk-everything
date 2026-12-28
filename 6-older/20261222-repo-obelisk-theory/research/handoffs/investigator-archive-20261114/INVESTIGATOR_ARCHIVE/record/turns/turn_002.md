# Turn 2

User node: `fb3d9ae3-b580-4349-9d09-64511fafa0b7`
When: 2026-11-14 11:26 AM CT

## Shown in the chat

### User · `fb3d9ae3-b580-4349-9d09-64511fafa0b7` · 2026-11-14 11:26 AM CT

Continue the investigation. Do not restart or merely generalize your previous theorem. Your discovery that asymptotic indistinguishability is too restrictive should now lead you to investigate dynamically sufficient observables that preserve predictive information without requiring hidden states to converge.

Focus on natural interacting systems with conservation laws. Find conditions under which a compact, nontrivial predictive description can be identified rather than prescribed.

Pursue one consequential theorem or impossibility result. Use the previous investigation's accumulated-shear obstruction as a tool, not as the destination.

Attack the mathematical problem independently. Abandon earlier formulations whenever they obstruct a more fundamental discovery. No broad fan-out, no premature claims, and no stopping at a known theorem.

### Assistant · `49c2b708-2bd0-4eaa-a698-a1e26ed07fa0` · 2026-11-14 11:26 AM CT · thoughts

I’m examining whether chaotic, conservative systems can possess nontrivial finite-dimensional deterministic closures. Conservation laws may yield only static factors, while genuinely predictive dynamics generally face moment-hierarchy obstructions unless special invariant structures are present.

I’m considering translation-invariant Hamiltonian systems where collective coordinates and conserved momentum form an exact rotational factor. This offers genuine predictive motion, though it may reflect symmetry-driven separation rather than a wholly new mechanism.

I’m weighing a stronger theorem: generic analytic interactions may permit only symmetry-generated factors and constants, while graph spectra can produce canonical exact reductions. I’m separating rigorous closure results from approximate, asymptotic, or prescribed constructions.

I’m separating exact reduced dynamics from approximate spectral compression. Reversible Markov systems offer canonical slow modes, but these usually close only conditional expectations—not full projected path laws—unless additional structure makes the factor genuinely Markovian.

I’m narrowing the claim: spectral modes can be canonically predictive, yet exact Markov reduction requires stronger closure of transition structure. Generic conservative interactions usually preserve only trivial factors; special linear systems are exceptions.

I’m developing a sharp exclusion-process result: robust exact Markov quotients must respect every edge swap. Group-action structure then leaves only trivial factors, except a complement-pair factor at half filling.

I’m seeing a clean proof: edgewise lumpability forces invariance under every site swap. On fixed-particle configurations, that leaves only the trivial quotient, except identifying complementary configurations at half filling.

Completed classification with refined factors and a no-go proof

### Assistant · `dfc59c84-7452-4277-8a47-7ca78af6d79d` · 2026-11-14 11:31 AM CT · text

I’m testing a different mechanism now: exact predictive sufficiency in a conservative interacting particle system, without requiring microscopic trajectories to converge. The candidate is a sharp no-go theorem for Markovian coarse-graining, with an exceptional reduction forced by the dynamics’ symmetries. I’ll check whether it survives arbitrary observables, heterogeneous interaction rates, and prior-art scrutiny.

### Assistant · `17d81689-24a4-48c4-b7d3-e8f92364e657` · 2026-11-14 11:31 AM CT · text

_[empty]_

### Tool · `80f23dc2-f877-4328-90f9-88e59e1c2c88` · 2026-11-14 11:31 AM CT

The output of this plugin was redacted.

### Tool · `d323015c-5f35-42e2-ae2a-3e294c7b6276` · 2026-11-14 11:31 AM CT

The output of this plugin was redacted.

### Assistant · `1790eb08-a880-4621-a6d1-76d90ccc6553` · 2026-11-14 11:32 AM CT · thoughts

I’m extending the classification from partitions to full observable algebras. Exact predictive reduction is therefore generically trivial, with only complement identification at half filling—an exponentially large quotient losing at most one bit.

Quantified the obstruction

### Assistant · `8d477b7b-3d96-411f-900a-097bf89d4a2c` · 2026-11-14 11:32 AM CT · thoughts

Searched 11 websites

### Assistant · `72833ee6-065c-45b7-8096-9165f034d887` · 2026-11-14 11:32 AM CT · text

The output of this plugin was redacted.

### Tool · `eb77331b-0ff1-4a27-ad1b-de4573180fe4` · 2026-11-14 11:32 AM CT

The output of this plugin was redacted.

### Assistant · `2e320938-5585-4bef-8db2-3aad1fab3315` · 2026-11-14 11:32 AM CT · text

The output of this plugin was redacted.

### Tool · `f07d1097-7390-437b-9855-17a6dd2dec1a` · 2026-11-14 11:32 AM CT

The output of this plugin was redacted.

### Assistant · `78067fe4-3bff-4218-a568-fedc5b06bfce` · 2026-11-14 11:32 AM CT · text

The output of this plugin was redacted.

### Tool · `0e66af3b-cd6d-48aa-8f08-920db9bb1b49` · 2026-11-14 11:32 AM CT

The output of this plugin was redacted.

### Assistant · `403e3349-1e19-4a26-b72c-3dd7b8622e6c` · 2026-11-14 11:33 AM CT · thoughts

I’m treating configuration partitions as complete predictive observables. Independent exchange rates force invariance under every allowed swap; the resulting symmetry classification leaves only trivial reductions, except complement pairing at half filling.

I’m distinguishing exact expectation closures from full pathwise Markov factors. Exclusion dynamics provide natural spectral modes for means, yet generic heterogeneous exchanges still forbid substantial exact state-space compression.

Verified the obstruction and balanced closure types

### Assistant · `668b0709-a5c0-40d4-af70-9ec1a9dc797c` · 2026-11-14 11:34 AM CT · thoughts

Validated symmetric-group lumpability classification and searched generic symmetry quotient literature

### Assistant · `c43bb4e2-7f98-42f9-816c-5351ffd2ef4e` · 2026-11-14 11:34 AM CT · text

A sharp result has emerged for the symmetric exclusion process on an arbitrary connected graph. With generic heterogeneous exchange rates, no nontrivial exact Markovian partition exists at all—except at precisely half-filling, where particle–hole complementation gives a unique reduction that survives arbitrary rate perturbations. I’m checking the proof against exhaustive small-system enumeration and separating this strong notion of closure from the weaker, but real, closure of spectral expectations.

### Assistant · `baae3e18-e4df-406e-a0dd-35d9ad46f60b` · 2026-11-14 11:34 AM CT · code

```unknown
from itertools import combinations
from collections import Counter

def partitions(n):
    """Canonical restricted-growth representations of set partitions."""
    def rec(a, hi):
        if len(a)==n:
            yield tuple(a)
        else:
            for c in range(hi+2):
                yield from rec(a+[c], max(hi,c))
    yield from rec([0],0)

def robust_lumpings(n,k,edges):
    configs=tuple(combinations(range(n), k))
    ids={x:i for i,x in enumerate(configs)}
    sw=[]
    for i,j in edges:
        perm=[]
        for s in configs:
            r=set(s)
            if (i in r)!=(j in r): r.symmetric_difference_update({i,j})
            perm.append(ids[tuple(sorted(r))])
        sw.append(perm)
    ok=[]
    total=0
    for p in partitions(len(configs)):
        total+=1
        if all(p[i]==p[j] or True for i in range(len(p)) for j in []):
            # consistency of labels under all transpositions
            if all(all(p[swp[i]]==p[swp[j]] 
                       for i in range(len(configs)) for j in range(i))
                   for swp in sw if True
                  ) if len(set(p)) == 1 else False:
                pass
        # optimize check by only pairs grouped
        pairs=[(i,j) for i in range(len(configs)) for j in range(i) if p[i]==p[j]]
        if all(all(p[perm[i]]==p[perm[j]] for i,j in pairs) for perm in sw):
            ok.append(p)
    return configs, ok,total
for n,k in [(4,2),(5,2),(4,1)]:
    configs, ok,total=robust_lumpings(n,k,[(i,i+1) for i in range(n-1)])
    print(n,k,'configs',len(configs),'partitions scanned',total,'robust count',len(ok), 'sizes',sorted(set(len(set(p)) for p in ok)))
    if n==4 and k==2:
        for p in ok:print({c:[configs[i] for i,x in enumerate(p) if x==c] for c in set(p)})

```

Also saved as `record/code/t002_0089_baae3e18.unknown`.

### Tool · `35f026b7-5b63-4436-8762-c493c901b93d` · 2026-11-14 11:34 AM CT

{"content_type": "execution_output", "text": "4 2 configs 6 partitions scanned 203 robust count 3 sizes [1, 3, 6]\n{0: [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]}\n{0: [(0, 1), (2, 3)], 1: [(0, 2), (1, 3)], 2: [(0, 3), (1, 2)]}\n{0: [(0, 1)], 1: [(0, 2)], 2: [(0, 3)], 3: [(1, 2)], 4: [(1, 3)], 5: [(2, 3)]}\n5 2 configs 10 partitions scanned 115975 robust count 2 sizes [1, 10]\n4 1 configs 4 partitions scanned 15 robust count 2 sizes [1, 4]\n"}

Also saved as `record/tool_outputs/t002_0090_35f026b7.txt`.

### Assistant · `fd4a942d-f61b-41f4-a218-26697397f23b` · 2026-11-14 11:35 AM CT · thoughts

Classified exact stochastic quotients and closures

### Assistant · `7799b401-171e-4127-83be-460a32b8fb3e` · 2026-11-14 11:35 AM CT · text

_[empty]_

### Tool · `db618290-1378-47bf-b36f-08515b01d7e6` · 2026-11-14 11:35 AM CT

The output of this plugin was redacted.

### Tool · `b8f03ff3-83aa-42b3-9e04-3e7621957c4c` · 2026-11-14 11:35 AM CT

The output of this plugin was redacted.

### Assistant · `64f44e54-ffda-40aa-9466-30006e8ae6c6` · 2026-11-14 11:35 AM CT · thoughts

I’m refining the result: spectral observables can close exactly for expectations, while full stochastic trajectories usually cannot compress nontrivially. The distinction prevents overclaiming and clarifies when emergent geometry is genuinely predictive.

I’m narrowing the result to exclusion dynamics: exact pathwise Markov quotients are generically trivial, except for the particle-hole complement at half filling, while spectral modes still provide exact predictive closures for expectations.

I’m separating exact expectation-level closures from full Markov reductions. Exclusion dynamics yields canonical Laplacian modes with autonomous means, but generic rates prevent nontrivial pathwise lumping, except particle–hole pairing at half filling.

I’m identifying a sharp split: spectral modes give exact autonomous expectations, while full stochastic Markov compression is generically impossible. For exclusion dynamics, only particle–hole pairing survives as a nontrivial robust quotient at half filling.

Refined closure theorems and proved coarse-graining limits

### Assistant · `ee42144b-8fdf-4fce-af16-161c9f1c1755` · 2026-11-14 11:36 AM CT · text

_[empty]_

### Tool · `eac8bdc4-c652-4a09-8ba2-e71374f30c86` · 2026-11-14 11:36 AM CT

The output of this plugin was redacted.

### Assistant · `b87651cc-dcf6-4ee8-9182-cd32890dc0b8` · 2026-11-14 11:37 AM CT · thoughts

I’m separating exact mean closure from full pathwise Markov compression. Spectral modes can be canonically predictive, while generic conservative exchange dynamics permit almost no nontrivial exact coarse-grainings beyond particle-hole pairing at half filling.

Refined predictive geometry

### Assistant · `79100725-0031-4425-8763-15b369654765` · 2026-11-14 11:38 AM CT · thoughts

Searched 16 websites

### Assistant · `52241274-e218-4c94-954d-0b214b012624` · 2026-11-14 11:38 AM CT · code

```unknown
import itertools, numpy as np
def fixed_lumps(n,k,edges,weights):
    configs=list(itertools.combinations(range(n),k))
    index={a:i for i,a in enumerate(configs)}
    Q=np.zeros((len(configs),len(configs)),dtype=int)
    for i,a in enumerate(configs):
        for (u,v),w in zip(edges,weights):
            b=set(a)
            if (u in b)!=(v in b):
                b.symmetric_difference_update({u,v})
                j=index[tuple(sorted(b))]
                Q[i,j]+=w
                Q[i,i]-=w
    ok=[]
    for p in partitions(len(configs)):
        blocks={b: [i for i, v in enumerate(p) if v==b] for b in set(p)}
        if all(all(sum(Q[i,j] for j in ids)==sum(Q[isrc[0],j] for j in ids)
                       for i in isrc[1:])
               for isrc in blocks.values() for ids in blocks.values()):
            ok.append(p)
    return configs,Q,ok
for n,k in [(4,2),(5,2)]:
    cfg,Q,ok=fixed_lumps(n,k,[(i,i+1) for i in range(n-1)], [2**i for i in range(n-1)])
    print(n,k, "fixed rate count",len(ok),"sizes",[len(set(p)) for p in ok])
cfg,Q,_=fixed_lumps(4,2,[(0,1),(1,2),(2,3)],[1,2,4])
blocks=[[(0,1),(2,3)],[(0,2),(1,3)],[(0,3),(1,2)]]
inds={c:i for i,c in enumerate(cfg)}
Qbar=np.array([[sum(Q[inds[b[0]],inds[d]] for d in b2) for b2 in blocks] for b in blocks],dtype=int)
print('configs:',cfg)
print('full generator:\n',Q)
print('quotient:\n',Qbar)

```

Also saved as `record/code/t002_0100_52241274.unknown`.

### Tool · `e3e39198-b27c-4e35-998c-1cc4b9bc54b0` · 2026-11-14 11:38 AM CT

{"content_type": "execution_output", "text": "4 2 fixed rate count 3 sizes [1, 3, 6]\n5 2 fixed rate count 2 sizes [1, 10]\nconfigs: [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]\nfull generator:\n [[-2  2  0  0  0  0]\n [ 2 -7  4  1  0  0]\n [ 0  4 -5  0  1  0]\n [ 0  1  0 -5  4  0]\n [ 0  0  1  4 -7  2]\n [ 0  0  0  0  2 -2]]\nquotient:\n [[-2  2  0]\n [ 2 -7  5]\n [ 0  5 -5]]\n"}

Also saved as `record/tool_outputs/t002_0101_e3e39198.txt`.

### Assistant · `040cf012-2d26-47b8-b1d7-b492e4909dbf` · 2026-11-14 11:39 AM CT · thoughts

I’m sharpening the result: for exclusion dynamics with independently varying bond rates, exact strong lumpability forces symmetry under every edge swap. On connected graphs, only the trivial quotient survives, except particle–hole pairing at half filling.

Classified Markov reductions

### Assistant · `bbd8597e-b6ce-4ae3-b305-53127007c12f` · 2026-11-14 11:41 AM CT · thoughts

Classified robust exact lumpings in exchange models

### Assistant · `ece5f09a-51ee-42b5-b8d0-9289dcb5f490` · 2026-11-14 11:41 AM CT · reasoning_recap

Worked for 15m 26s

### Assistant · `9572e958-253a-413c-8eb1-ade18f32650a` · 2026-11-14 11:38 AM CT · text

# Independent Investigation II
## A sharp obstruction to emergent predictive sufficiency in conservative interacting systems

**Principal result:** A natural, mass-conserving interacting particle system can select an exactly autonomous collective observable without microscopic synchronization. But there is a sharp distinction between an observable whose expected future is predictable and one whose entire future probability law is predictable.

I found a rigorous impossibility theorem for the stronger requirement.

For the symmetric exclusion process on **any connected finite interaction graph**, with generic heterogeneous interaction rates:

- There is no nontrivial exact Markovian coarse-graining of the microscopic configurations, regardless of how cleverly the collective observable is chosen.
- There is exactly one exception: at half-filling, particle–hole complementation generates a nontrivial quotient that survives arbitrary changes to the interaction rates.
- Even in the systems where this impossibility holds, the dynamics themselves identify exact, autonomous, low-dimensional observables for predicting conditional expectations.

The exceptional quotient eliminates precisely one bit of equilibrium microscopic state information. It is not a large-scale dimensional reduction.

This is a stronger and more relevant obstruction than the preceding investigation's accumulated-shear example. The system is stochastic, interacting, particle-number conserving, and ergodic. Its microscopic configurations continue changing indefinitely. No geometric collapse is necessary, and no macroscopic projection is specified in advance.

The central conclusion is:

\[
\boxed{
\text{Dynamically selected predictive modes}
\;\not\Rightarrow\;
\text{an autonomous macroscopic stochastic state}.
}
\]

The distinction can be proved completely rather than inferred from a special numerical example.

---

## 1. The natural system

Consider an arbitrary connected undirected graph

\[
G=(V,E),\qquad |V|=n.
\]

There are \(k\) indistinguishable particles, \(1\le k\le n-1\), with at most one particle per vertex.

The microscopic configuration space is

\[
\Omega_k=\{A\subseteq V:|A|=k\},
\qquad
|\Omega_k|=\binom nk.
\]

Every edge \(e=\{i,j\}\) has a positive exchange rate \(c_e\). When its clock rings, the occupancies at its endpoints are exchanged.

This is the classical symmetric exclusion process, also called a conservative Kawasaki-type interacting particle system. Its graph formulation and generator are standard. <Cite refs={["turn461032search1","turn461032search0"]}/>

Writing \(\tau_e A\) for the configuration obtained by exchanging the endpoints of edge \(e\), its generator is

\[
\boxed{
(\mathcal L_c f)(A)=
\sum_{e\in E}c_e\bigl[f(\tau_e A)-f(A)\bigr].
}
\tag{1}
\]

The model has three properties important to this investigation.

**Conservation.** Particle number \(k\) is exactly conserved.

**Interaction.** Particles cannot occupy the same vertex, so their movements are constrained by the occupation of neighboring sites.

**Persistent microscopic motion.** For every connected graph and positive set of rates, the chain is irreducible on \(\Omega_k\), with the uniform distribution as its unique equilibrium. It does not physically collapse into a lower-dimensional subset.

This makes it a stringent test of dynamically selected predictive structure.

---

## 2. What counts as an exact predictive state?

Let

\[
P:\Omega_k\to Z
\]

be any observable, where \(Z=P(\Omega_k)\).

Since \(\Omega_k\) is finite, \(Z\) is finite and compact. We do not impose a particular geometry, partition, or functional form on \(P\).

Require that

\[
Y_t=P(A_t)
\]

itself be a time-homogeneous Markov process, with the same macroscopic transition law for every possible microscopic initial distribution.

Equivalently, there must exist a reduced Markov semigroup satisfying

\[
\boxed{
T_t(f\circ P)=(\bar T_tf)\circ P
}
\tag{2}
\]

for every function \(f:Z\to\mathbb R\).

This guarantees predictions of all future macroscopic distributions and multitime trajectories, not merely the expectation of one variable.

It is the classical strong lumpability requirement, formulated without choosing a partition first. <Cite refs={["turn630658search2","turn630658search45"]}/>

A proposed reduced state is nontrivial when it identifies at least two distinct microscopic configurations but does not identify all configurations.

### Theorem — Generic impossibility and the half-filling exception

Let \(G\) be any connected graph with \(n\ge3\) vertices. Let \(A_t\) be the \(k\)-particle symmetric exclusion process with independently variable positive edge rates \(c\in(0,\infty)^E\).

Then, for Lebesgue-almost every choice of \(c\), the only partitions of \(\Omega_k\) that yield exact Markovian macroscopic dynamics for every initial law are:

\[
\boxed{
\begin{array}{ll}
k\ne n/2: &
\text{identity and one-state quotients only},\\[3pt]
k=n/2: &
\text{identity, one-state, and complement quotients}.
\end{array}
}
\tag{3}
\]

The exceptional quotient is

\[
\boxed{
P(A)=\{A,V\setminus A\}.
}
\tag{4}
\]

More strongly, the partitions that remain exactly Markovian throughout any open set of independent positive edge rates are **precisely** the partitions in (3). All of them are exact for every positive rate vector.

Thus the result is independent of the shape of the graph, spatial dimension, interaction range, and magnitudes of the edge rates.

It also exhausts **all deterministic point-state observables** that compress configurations and retain their full Markovian future. It is not restricted to low-order moments, linear projections, or spatial partitions.

## 3. Proof of the impossibility theorem

The proof has three steps. The essential mechanism is that independent microscopic exchange rates leave almost no freedom for a macroscopic partition to hide distinctions.

### Step 1 — Exact closure for arbitrary rates forces invariance under individual exchanges

Let \(\Pi\) be the partition generated by a candidate observable \(P\).

For a configuration \(A\), denote its equivalence class by \([A]\).

The total transition rate from \(A\) into another block \(D\ne[A]\) is

\[
q_c(A,D)
=
\sum_{e\in E}c_e\mathbf1_{\{\tau_eA\in D\}}.
\]

Strong lumpability requires

\[
q_c(A,D)=q_c(B,D)
\]

whenever \([A]=[B]\).

Suppose this remains true throughout an open set of positive rate vectors \(c\).

Both expressions are linear polynomials in the independent variables \(c_e\). Equality on an open set forces equality of every coefficient:

\[
\mathbf1_{\{\tau_eA\in D\}}
=
\mathbf1_{\{\tau_eB\in D\}}
\]

for every edge \(e\) and every block \(D\) outside \([A]\).

Therefore

\[
\boxed{
A\sim_\Pi B
\implies
\tau_eA\sim_\Pi\tau_eB.
}
\tag{5}
\]

This is both necessary and sufficient for rate-robust strong lumpability.

It is a powerful restriction: **the proposed information loss must be compatible with each elementary interaction separately**, not merely with their weighted sum.

### Step 2 — Connectedness promotes local exchanges to a global permutation action

Edge transpositions on a connected graph generate the full symmetric group \(S_n\).

Therefore (5) implies

\[
A\sim_\Pi B
\implies
gA\sim_\Pi gB
\qquad\forall g\in S_n.
\]

Any rate-robust predictive partition must be invariant under the natural action of \(S_n\) on the collection of \(k\)-element subsets.

We can classify these invariant equivalence relations without invoking a general group-classification theorem.

Define the Johnson distance

\[
d_J(A,B)=k-|A\cap B|.
\]

Suppose \(A\ne B\) and \(A\sim_\Pi B\), and write \(r=d_J(A,B)\).

Because \(S_n\) acts transitively on pairs with the same intersection size, every pair of configurations at distance \(r\) is equivalent.

If \(r<k\), construct two configurations \(B_1,B_2\) at distance \(r\) from \(A\) by replacing the same \(r\) external vertices but choosing two \(r\)-element sets of removed vertices that differ by one element.

Then

\[
d_J(B_1,B_2)=1.
\]

Since \(A\sim B_1\) and \(A\sim B_2\), transitivity yields \(B_1\sim B_2\).

If \(r=k\) and \(n>2k\), choose two \(k\)-element subsets of \(V\setminus A\) differing by one vertex. The same argument applies.

Thus, except for one possibility, any nontrivial equivalence relation identifies two adjacent vertices of the Johnson graph \(J(n,k)\).

Permutation invariance then identifies every adjacent pair. Since the Johnson graph is connected, the equivalence relation becomes universal: all configurations are identified.

### Step 3 — The unique exception

The construction fails only when

\[
n=2k,\qquad r=k.
\]

Here a configuration \(A\) has exactly one other configuration at distance \(k\):

\[
A^c=V\setminus A.
\]

It is its particle–hole complement.

The relation

\[
A\sim A^c
\]

is invariant under every permutation because

\[
(gA)^c=g(A^c).
\]

It therefore remains lumpable under every positive set of edge rates.

We have proved that the only rate-robust partitions are the identity, the one-block partition, and, at half-filling, the complement partition.

To obtain the generic statement, note that there are finitely many partitions of \(\Omega_k\). Every partition that is not rate-robust violates at least one nonzero linear equality in the edge rates.

Its exact-lumpability parameter set is contained in a proper hyperplane.

The finite union of these exceptional hyperplanes has Lebesgue measure zero.

**This completes the proof.**

The argument uses neither a continuum limit nor special graph geometry. The classification is an elementary consequence of the generator's independent exchange operations and the combinatorial structure of the conserved particle-number sector.

---

## 4. The important positive result: a predictive variable is still selected automatically

The impossibility theorem applies to autonomous *probability laws* of projected configurations.

It does not eliminate exact, nontrivial predictions of particular collective quantities.

In fact, the same exclusion process has an exact predictive structure that is especially revealing.

Let \(L_G\) be the weighted graph Laplacian:

\[
(L_Gv)_i=\sum_{j:\{i,j\}\in E}c_{ij}(v_i-v_j).
\]

Define the occupation observable

\[
F_v(A)=\sum_{i\in A}v_i.
\]

A direct calculation from the microscopic generator gives

\[
\boxed{
\mathcal L_cF_v=-F_{L_Gv}.
}
\tag{6}
\]

The exclusion interaction cancels from this first-order identity.

If \(v\) is a graph-Laplacian eigenvector,

\[
L_Gv=\lambda v,
\]

then

\[
\boxed{
\mathbb E[F_v(A_{t+s})\mid A_t]
=
e^{-\lambda s}F_v(A_t).
}
\tag{7}
\]

Even conditioning only on the entire observed history of \(F_v\), the same conditional-mean prediction holds.

Thus the reduced statistic

\[
m_v(t)=\mathbb E F_v(A_t)
\]

obeys the autonomous equation

\[
\boxed{\dot m_v=-\lambda m_v.}
\tag{8}
\]

This is exact for every microscopic initial distribution. The statistic has a compact interval as its possible expectation range, and it compresses the full probability distribution on \(\binom nk\) configurations into a single scalar for this prediction task.

No hidden states need to converge.

### Which observable does the system select?

A particularly natural selection criterion is maximal persistence of correlations.

For the stationary exclusion process, consider every centered, unit-variance microscopic observable \(f\). Select the observable maximizing

\[
\operatorname{Cov}(f(A_0),f(A_t)).
\]

Because the generator is reversible, this variational problem selects the eigenfunctions associated with its smallest nonzero decay eigenvalue.

There is a deep established result here: the Caputo–Liggett–Richthammer proof of Aldous' spectral-gap conjecture, together with the exclusion/interchange-process relationship, implies that the spectral gap of the \(k\)-particle symmetric exclusion process equals that of the underlying single-particle random walk. <Cite refs={["turn989252search0","turn989252search4"]}/>

Therefore

\[
\boxed{
\sup_{\substack{\mathbb E_\mu f=0\\
\operatorname{Var}_\mu(f)=1}}
\operatorname{Cov}_\mu(f(A_0),f(A_t))
=
e^{-\lambda_1(G)t},
}
\tag{9}
\]

where \(\lambda_1(G)\) denotes the smallest positive graph-Laplacian eigenvalue.

A scalar observable \(F_v\), with \(v\) a corresponding graph eigenvector, attains this optimum after normalization.

If the eigenvalue is simple, this selects the observable uniquely up to scale and sign.

This is a genuine instance of **dynamics selecting a collective predictive variable rather than the investigator prescribing one**.

The interaction graph, exchange rates, and conservation sector together identify the variable with maximal persistence. Its conditional expectation then obeys an exact autonomous law.

But—and this is the decisive qualification—the process \(F_v(A_t)\) need not be Markovian as a stochastic process.

### Why the distinction survives

The generator closes on the linear observable:

\[
\mathcal L_cF_v=-\lambda F_v.
\]

But the infinitesimal variance of its stochastic increments is

\[
\boxed{
\Gamma(F_v)(A)
=
\sum_{\{i,j\}\in E}
c_{ij}(v_i-v_j)^2
(\mathbf1_{i\in A}-\mathbf1_{j\in A})^2.
}
\tag{10}
\]

This quantity generally depends on microscopic occupation arrangements beyond the scalar \(F_v(A)\).

Even perfect closure of the mean does not guarantee closure of the variance, transition rates, or higher-order distributions.

And for jump processes, closure of the first two moments alone is still insufficient: the full jump kernel must be determined by the reduced state.

The microscopic configuration can therefore carry information irrelevant to the next conditional mean but essential to predicting fluctuations.

That is the crucial separation uncovered by this investigation.

---

## 5. The underlying invariant is an observable algebra

There is a compact mathematical formulation that explains why the positive and negative results coexist.

Let

\[
\mathcal A\subseteq\mathbb R^{\Omega_k}
\]

be a unital algebra of observables, closed under pointwise multiplication.

In a finite microscopic state space, every such algebra corresponds to a partition: two configurations are equivalent exactly when every observable in \(\mathcal A\) takes the same value on them.

The algebra consists of all functions on the resulting quotient.

Full predictive closure is equivalent to

\[
\boxed{
\mathcal L_c\mathcal A\subseteq\mathcal A.
}
\tag{11}
\]

This is stronger than merely possessing an invariant linear space of observables.

For example, the span of \(1\) and \(F_v\) is invariant under the generator, but it is generally not closed under multiplication:

\[
F_v^2\notin\operatorname{span}\{1,F_v\}.
\]

To predict the full distribution of \(F_v\), we need the evolution of functions such as \(F_v^2,F_v^3,\ldots\), not just \(F_v\).

The no-go theorem can now be restated:

**For generic heterogeneous symmetric exclusion dynamics, the only proper nonconstant generator-invariant unital observable algebra is, at half-filling, the algebra of functions invariant under particle–hole complementation.**

This is the representation-independent mathematical principle.

A predictive macroscopic geometry corresponds to the spectrum of an invariant commutative observable algebra. In this finite setting, that spectrum is a finite quotient space.

Conservation alone does not ensure that a useful proper algebra exists. Independent interactions generally destroy exact invariant subalgebras, even while leaving many invariant linear subspaces.

The algebraic formulation is rooted in established Markov-process and functional-analysis theory. The specific exclusion-process classification above is a deduction from it, not proof of a new general mathematical theory.

---

## 6. Exact example and verification

Consider four sites arranged in a path,

\[
1-2-3-4,
\]

with exchange rates \(1,2,4\), and two particles.

There are six microscopic configurations:

\[
12,\ 13,\ 14,\ 23,\ 24,\ 34.
\]

The complement equivalence classes are

\[
X=\{12,34\},\qquad
Y=\{13,24\},\qquad
Z=\{14,23\}.
\]

The exact reduced generator is

\[
\boxed{
\bar Q=
\begin{pmatrix}
-2&2&0\\
2&-7&5\\
0&5&-5
\end{pmatrix}.
}
\]

The reduction has three genuine dynamical states rather than six. Every predicted probability for future transitions among \(X,Y,Z\) is exactly correct, independent of the unknown microscopic configuration within each class.

This is a small emergent *transition geometry*: the quotient is a weighted three-state path. Its edges and rates descend from the interacting process.

At equilibrium, the six configurations have equal probability. The reduction removes exactly one bit:

\[
\log_2 6-\log_2 3=1.
\]

For every half-filled system with \(n=2k\), the same result holds:

\[
\boxed{
H(\text{microstate})-H(\text{complement quotient})=1\text{ bit}.
}
\]

This is an entropy statement about the uniform stationary distribution, not an assertion that the dynamics minimize entropy.

### Exhaustive computational checks

I enumerated every set partition for small connected path graphs and tested invariance under every elementary exchange.

| Sites \(n\) | Particles \(k\) | Microscopic states | Partitions tested | Robustly lumpable partitions |
|---|---|---:|---:|---:|
| 4 | 1 | 4 | 15 | 2 |
| 4 | 2 | 6 | 203 | 3 |
| 5 | 2 | 10 | 115,975 | 2 |

The three partitions for \(n=4,k=2\) were exactly the identity, the universal partition, and the complement partition.

The other tested sectors had only the two trivial partitions.

Repeating the check using fixed heterogeneous rates \(1,2,4,\ldots\) gave the same classification for the two larger cases.

These computations are verification of finite instances, not a substitute for the general proof.

---

## 7. Why the earlier asymptotic-indistinguishability approach cannot capture this result

For the finite irreducible exclusion process,

\[
\lim_{t\to\infty}
\left\|
\mathbb P(A_t\in\cdot\mid A_0=A)
-
\mathbb P(A_t\in\cdot\mid A_0=B)
\right\|_{\mathrm{TV}}
=0
\]

for every pair of initial configurations \(A,B\).

Consequently, defining microscopic equivalence from eventual convergence of their probability distributions identifies **every** pair of states.

The resulting quotient is trivial.

Yet the half-filled system has a nontrivial, exactly predictive Markov quotient at every finite time.

And every particle-number sector possesses dynamically selected spectral observables with exact conditional-mean predictions.

Thus the previous equivalence relation discards transient predictive information that remains mathematically real, even when the system has a unique attracting equilibrium distribution.

The accumulated-shear obstruction established that vanishing instantaneous errors need not produce continuous asymptotic phase.

The new result goes underneath that problem. It shows that predictive sufficiency is fundamentally a property of **which algebra of future observables is required to close**.

There is no universal answer independent of the prediction task.

---

## 8. Where the theorem fails

The no-go has precise boundaries.

It assumes a finite fixed-particle-number sector, independent positive symmetric edge-exchange rates, a deterministic observable of the instantaneous configuration, and full Markovian closure for every initial law.

It does not rule out weaker forms of sufficiency.

**Special symmetries.** Homogeneous exchange rates can support much larger exact reductions. For example, on a complete graph with equal rates, the number of particles inside a chosen subset is a closed birth–death process. Generic independent perturbations of edge rates destroy that closure.

**Conditional means.** Spectral occupation observables are exactly predictive in conditional expectation, as already proved. They are not counterexamples to the theorem because their full projected laws generally fail to close after genuine information loss.

**Restricted initial ensembles.** A projection may be Markovian under equilibrium or a specially prepared family of initial distributions without being strongly lumpable for every initial state.

**Non-Markovian reductions.** An observable with memory can retain predictive information even when no instantaneous Markov quotient exists.

**Thermodynamic limits.** A sequence of finite systems may converge to an autonomous continuum equation despite the absence of exact finite-system lumpability. Hydrodynamic limits for exclusion processes are an established example. <Cite ref="turn461032search1"/>

**Other interaction mechanisms.** Asymmetric exchange, creation and annihilation, multispecies dynamics, and conservative continuous-spin systems need different classification arguments.

The result therefore does not show that macroscopic collective dynamics are impossible. It shows that **requiring exact, all-initial-state Markovian closure at finite system size is exceptionally restrictive** in this natural class.

---

## 9. Originality audit

The underlying mathematical ingredients are established:

- Strong lumpability and invariant observable algebras are classical.
- Symmetric exclusion processes and particle–hole symmetry are classical.
- The primitivity properties of the symmetric-group action on \(k\)-subsets, with the complementary-pair exception, are established combinatorics.
- The equality between exclusion-process and single-particle spectral gaps follows from the celebrated work of Caputo, Liggett, and Richthammer.
- Spectral selection of maximally persistent reversible Markov observables is established operator theory.

The specific classification of **all generic-rate strongly lumpable partitions for connected exclusion processes**, including the unique half-filling exception and its one-bit bound, has been proved here using those ingredients.

I did not locate an exact prior publication of this complete statement in the targeted searches. However, its proof is a short consequence of well-known theory, so it would be inappropriate to claim mathematical novelty without a much more exhaustive literature and citation search.

A particularly relevant recent extension of the spectral side is <Link url="https://arxiv.org/abs/2609.10450" title="Aldous' spectral gap phenomena in stochastic exchange models"/> by Caputo, Quattropani, and Sau (September 2026). It extends low-degree spectral-mode results to broader conservative exchange models, reinforcing that predictive low-order modes can arise in systems whose full state spaces are enormously larger. <Cite ref="turn989252academia37"/>

The strongest result of this investigation is therefore a **proved model-class impossibility theorem and a precise conceptual separation**, not a verified original fundamental theorem.

---

## 10. What has actually changed

The initial investigation tried to produce an autonomous macroscopic state by physically eliminating hidden dimensions.

The previous continuation replaced physical collapse with asymptotic equivalence and coherent quotient geometry.

This investigation identifies a deeper distinction:

<box gap={3}>
  <row align="start" gap={3}>
    <box width="34px" align="center">
      <icon name="activity" size="lg"/>
    </box>
    <box flex="1" gap={1}>
      **Predictive linear subspace**

      Sufficient to evolve selected expectations or correlation modes. Such variables can be dynamically identified through the generator's spectrum.
    </box>
  </row>
  <divider color="subtle"/>
  <row align="start" gap={3}>
    <box width="34px" align="center">
      <icon name="network" size="lg"/>
    </box>
    <box flex="1" gap={1}>
      **Predictive observable algebra**

      Sufficient to evolve complete probability laws for the corresponding instantaneous macroscopic state. Requires closure under products and the generator.
    </box>
  </row>
  <divider color="subtle"/>
  <row align="start" gap={3}>
    <box width="34px" align="center">
      <icon name="shield-alert" size="lg"/>
    </box>
    <box flex="1" gap={1}>
      **Generic obstruction**

      Independent microscopic interactions can support many exact predictive linear modes while allowing no nontrivial information-losing Markovian observable algebra.
    </box>
  </row>
</box>

That is the substantive finding.

Conservation, predictive information, and effective geometry can be connected through a common dynamical generator. But they do not necessarily organize into one autonomous macroscopic state.

The information to be retained matters. The required predictive accuracy matters. The allowed microscopic initial states matter.

There is no automatic passage from a few persistent collective variables to a geometrically meaningful sufficient description of the entire stochastic future.

## The next decisive question

The theorem makes the next problem sharper than before:

**Can a natural conservative interacting system dynamically select an approximately invariant observable algebra whose prediction error vanishes in a many-particle limit, without prescribing the coarse variables or imposing a special symmetry?**

The most promising attack would use the generator's spectral structure to select candidate observables, then prove that their multiplicative algebra becomes approximately invariant under the dynamics for physically characterized initial ensembles.

That would connect dynamically generated information geometry with actual predictive sufficiency rather than merely low-order correlation closure.

It would also confront the strongest obstruction established here: exact finite-system sufficiency is generically unavailable, even when the system has canonically selected predictive modes.

A positive theorem would need to explain why the obstruction disappears under scaling, which observable algebra is selected, and what assumptions on microscopic ensembles make its dynamics autonomous.

A negative theorem would establish that even a spectral gap and a conservation law are insufficient to select a macroscopic predictive geometry.

**That is the next mathematical frontier exposed by the result, rather than another variation on geometric collapse.**

Should the next investigation attack <FollowUp value="Scaling sufficiency" query="Prove or disprove that natural conserved interacting particle systems dynamically select approximately invariant predictive observable algebras in the thermodynamic or hydrodynamic limit, with an explicit error bound and without prescribing the macroscopic variables."/> or <FollowUp value="Generator rigidity" query="Push the exact predictive-algebra impossibility theorem beyond symmetric exclusion to natural conservative interacting systems with nonlinear or nonreversible generators, looking for the sharpest structural classification or obstruction."/>?

## In the record, not shown

### system · `684ada72-ab70-4a81-8754-f71ecc971c58` · 2026-11-14 11:26 AM CT · text

_[empty]_

### assistant · `d63bcc16-6b0b-4f45-aa3d-915ec533a461` · 2026-11-14 11:26 AM CT · model_editable_context

_[empty]_

### system · `54d43f8b-95c2-4390-8699-9f53877d2c12` · 2026-11-14 11:26 AM CT · text

_[empty]_

### system · `ec3d8cfd-0b1e-4977-9da1-3e7680834519` · 2026-11-14 11:26 AM CT · text

_[empty]_

### assistant · `2b0491a9-186b-4694-8afb-6963fc8f1581` · 2026-11-14 11:32 AM CT · text

_[empty]_

### assistant · `e63b01ed-d633-4dd2-9df0-486ac1bf9439` · 2026-11-14 11:32 AM CT · text

_[empty]_

### tool · `e681b04a-bd85-4e63-aae0-3a6b5fc6ebf7` · 2026-11-14 11:32 AM CT · text

The output of this plugin was redacted.

### assistant · `b86d50b9-930c-42e6-a880-5c96a16ab944` · 2026-11-14 11:38 AM CT · text

# Independent Investigation II
## A sharp obstruction to emergent predictive sufficiency in conservative interacting systems

**Principal result:** A natural, mass-conserving interacting particle system can select an exactly autonomous collective observable without microscopic synchronization. But there is a sharp distinction between an observable whose expected future is predictable and one whose entire future probability law is predictable.

I found a rigorous impossibility theorem for the stronger requirement.

For the symmetric exclusion process on **any connected finite interaction graph**, with generic heterogeneous interaction rates:

- There is no nontrivial exact Markovian coarse-graining of the microscopic configurations, regardless of how cleverly the collective observable is chosen.
- There is exactly one exception: at half-filling, particle–hole complementation generates a nontrivial quotient that survives arbitrary changes to the interaction rates.
- Even in the systems where this impossibility holds, the dynamics themselves identify exact, autonomous, low-dimensional observables for predicting conditional expectations.

The exceptional quotient eliminates precisely one bit of equilibrium microscopic state information. It is not a large-scale dimensional reduction.

This is a stronger and more relevant obstruction than the preceding investigation's accumulated-shear example. The system is stochastic, interacting, particle-number conserving, and ergodic. Its microscopic configurations continue changing indefinitely. No geometric collapse is necessary, and no macroscopic projection is specified in advance.

The central conclusion is:

\[
\boxed{
\text{Dynamically selected predictive modes}
\;\not\Rightarrow\;
\text{an autonomous macroscopic stochastic state}.
}
\]

The distinction can be proved completely rather than inferred from a special numerical example.

---

## 1. The natural system

Consider an arbitrary connected undirected graph

\[
G=(V,E),\qquad |V|=n.
\]

There are \(k\) indistinguishable particles, \(1\le k\le n-1\), with at most one particle per vertex.

The microscopic configuration space is

\[
\Omega_k=\{A\subseteq V:|A|=k\},
\qquad
|\Omega_k|=\binom nk.
\]

Every edge \(e=\{i,j\}\) has a positive exchange rate \(c_e\). When its clock rings, the occupancies at its endpoints are exchanged.

This is the classical symmetric exclusion process, also called a conservative Kawasaki-type interacting particle system. Its graph formulation and generator are standard. <Cite refs={["turn461032search1","turn461032search0"]}/>

Writing \(\tau_e A\) for the configuration obtained by exchanging the endpoints of edge \(e\), its generator is

\[
\boxed{
(\mathcal L_c f)(A)=
\sum_{e\in E}c_e\bigl[f(\tau_e A)-f(A)\bigr].
}
\tag{1}
\]

The model has three properties important to this investigation.

**Conservation.** Particle number \(k\) is exactly conserved.

**Interaction.** Particles cannot occupy the same vertex, so their movements are constrained by the occupation of neighboring sites.

**Persistent microscopic motion.** For every connected graph and positive set of rates, the chain is irreducible on \(\Omega_k\), with the uniform distribution as its unique equilibrium. It does not physically collapse into a lower-dimensional subset.

This makes it a stringent test of dynamically selected predictive structure.

---

## 2. What counts as an exact predictive state?

Let

\[
P:\Omega_k\to Z
\]

be any observable, where \(Z=P(\Omega_k)\).

Since \(\Omega_k\) is finite, \(Z\) is finite and compact. We do not impose a particular geometry, partition, or functional form on \(P\).

Require that

\[
Y_t=P(A_t)
\]

itself be a time-homogeneous Markov process, with the same macroscopic transition law for every possible microscopic initial distribution.

Equivalently, there must exist a reduced Markov semigroup satisfying

\[
\boxed{
T_t(f\circ P)=(\bar T_tf)\circ P
}
\tag{2}
\]

for every function \(f:Z\to\mathbb R\).

This guarantees predictions of all future macroscopic distributions and multitime trajectories, not merely the expectation of one variable.

It is the classical strong lumpability requirement, formulated without choosing a partition first. <Cite refs={["turn630658search2","turn630658search45"]}/>

A proposed reduced state is nontrivial when it identifies at least two distinct microscopic configurations but does not identify all configurations.

### Theorem — Generic impossibility and the half-filling exception

Let \(G\) be any connected graph with \(n\ge3\) vertices. Let \(A_t\) be the \(k\)-particle symmetric exclusion process with independently variable positive edge rates \(c\in(0,\infty)^E\).

Then, for Lebesgue-almost every choice of \(c\), the only partitions of \(\Omega_k\) that yield exact Markovian macroscopic dynamics for every initial law are:

\[
\boxed{
\begin{array}{ll}
k\ne n/2: &
\text{identity and one-state quotients only},\\[3pt]
k=n/2: &
\text{identity, one-state, and complement quotients}.
\end{array}
}
\tag{3}
\]

The exceptional quotient is

\[
\boxed{
P(A)=\{A,V\setminus A\}.
}
\tag{4}
\]

More strongly, the partitions that remain exactly Markovian throughout any open set of independent positive edge rates are **precisely** the partitions in (3). All of them are exact for every positive rate vector.

Thus the result is independent of the shape of the graph, spatial dimension, interaction range, and magnitudes of the edge rates.

It also exhausts **all deterministic point-state observables** that compress configurations and retain their full Markovian future. It is not restricted to low-order moments, linear projections, or spatial partitions.



### assistant · `e1ddaf6d-3847-4964-a972-876b180f5aea` · 2026-11-14 11:41 AM CT · text

## 3. Proof of the impossibility theorem

The proof has three steps. The essential mechanism is that independent microscopic exchange rates leave almost no freedom for a macroscopic partition to hide distinctions.

### Step 1 — Exact closure for arbitrary rates forces invariance under individual exchanges

Let \(\Pi\) be the partition generated by a candidate observable \(P\).

For a configuration \(A\), denote its equivalence class by \([A]\).

The total transition rate from \(A\) into another block \(D\ne[A]\) is

\[
q_c(A,D)
=
\sum_{e\in E}c_e\mathbf1_{\{\tau_eA\in D\}}.
\]

Strong lumpability requires

\[
q_c(A,D)=q_c(B,D)
\]

whenever \([A]=[B]\).

Suppose this remains true throughout an open set of positive rate vectors \(c\).

Both expressions are linear polynomials in the independent variables \(c_e\). Equality on an open set forces equality of every coefficient:

\[
\mathbf1_{\{\tau_eA\in D\}}
=
\mathbf1_{\{\tau_eB\in D\}}
\]

for every edge \(e\) and every block \(D\) outside \([A]\).

Therefore

\[
\boxed{
A\sim_\Pi B
\implies
\tau_eA\sim_\Pi\tau_eB.
}
\tag{5}
\]

This is both necessary and sufficient for rate-robust strong lumpability.

It is a powerful restriction: **the proposed information loss must be compatible with each elementary interaction separately**, not merely with their weighted sum.

### Step 2 — Connectedness promotes local exchanges to a global permutation action

Edge transpositions on a connected graph generate the full symmetric group \(S_n\).

Therefore (5) implies

\[
A\sim_\Pi B
\implies
gA\sim_\Pi gB
\qquad\forall g\in S_n.
\]

Any rate-robust predictive partition must be invariant under the natural action of \(S_n\) on the collection of \(k\)-element subsets.

We can classify these invariant equivalence relations without invoking a general group-classification theorem.

Define the Johnson distance

\[
d_J(A,B)=k-|A\cap B|.
\]

Suppose \(A\ne B\) and \(A\sim_\Pi B\), and write \(r=d_J(A,B)\).

Because \(S_n\) acts transitively on pairs with the same intersection size, every pair of configurations at distance \(r\) is equivalent.

If \(r<k\), construct two configurations \(B_1,B_2\) at distance \(r\) from \(A\) by replacing the same \(r\) external vertices but choosing two \(r\)-element sets of removed vertices that differ by one element.

Then

\[
d_J(B_1,B_2)=1.
\]

Since \(A\sim B_1\) and \(A\sim B_2\), transitivity yields \(B_1\sim B_2\).

If \(r=k\) and \(n>2k\), choose two \(k\)-element subsets of \(V\setminus A\) differing by one vertex. The same argument applies.

Thus, except for one possibility, any nontrivial equivalence relation identifies two adjacent vertices of the Johnson graph \(J(n,k)\).

Permutation invariance then identifies every adjacent pair. Since the Johnson graph is connected, the equivalence relation becomes universal: all configurations are identified.

### Step 3 — The unique exception

The construction fails only when

\[
n=2k,\qquad r=k.
\]

Here a configuration \(A\) has exactly one other configuration at distance \(k\):

\[
A^c=V\setminus A.
\]

It is its particle–hole complement.

The relation

\[
A\sim A^c
\]

is invariant under every permutation because

\[
(gA)^c=g(A^c).
\]

It therefore remains lumpable under every positive set of edge rates.

We have proved that the only rate-robust partitions are the identity, the one-block partition, and, at half-filling, the complement partition.

To obtain the generic statement, note that there are finitely many partitions of \(\Omega_k\). Every partition that is not rate-robust violates at least one nonzero linear equality in the edge rates.

Its exact-lumpability parameter set is contained in a proper hyperplane.

The finite union of these exceptional hyperplanes has Lebesgue measure zero.

**This completes the proof.**

The argument uses neither a continuum limit nor special graph geometry. The classification is an elementary consequence of the generator's independent exchange operations and the combinatorial structure of the conserved particle-number sector.

---

## 4. The important positive result: a predictive variable is still selected automatically

The impossibility theorem applies to autonomous *probability laws* of projected configurations.

It does not eliminate exact, nontrivial predictions of particular collective quantities.

In fact, the same exclusion process has an exact predictive structure that is especially revealing.

Let \(L_G\) be the weighted graph Laplacian:

\[
(L_Gv)_i=\sum_{j:\{i,j\}\in E}c_{ij}(v_i-v_j).
\]

Define the occupation observable

\[
F_v(A)=\sum_{i\in A}v_i.
\]

A direct calculation from the microscopic generator gives

\[
\boxed{
\mathcal L_cF_v=-F_{L_Gv}.
}
\tag{6}
\]

The exclusion interaction cancels from this first-order identity.

If \(v\) is a graph-Laplacian eigenvector,

\[
L_Gv=\lambda v,
\]

then

\[
\boxed{
\mathbb E[F_v(A_{t+s})\mid A_t]
=
e^{-\lambda s}F_v(A_t).
}
\tag{7}
\]

Even conditioning only on the entire observed history of \(F_v\), the same conditional-mean prediction holds.

Thus the reduced statistic

\[
m_v(t)=\mathbb E F_v(A_t)
\]

obeys the autonomous equation

\[
\boxed{\dot m_v=-\lambda m_v.}
\tag{8}
\]

This is exact for every microscopic initial distribution. The statistic has a compact interval as its possible expectation range, and it compresses the full probability distribution on \(\binom nk\) configurations into a single scalar for this prediction task.

No hidden states need to converge.

### Which observable does the system select?

A particularly natural selection criterion is maximal persistence of correlations.

For the stationary exclusion process, consider every centered, unit-variance microscopic observable \(f\). Select the observable maximizing

\[
\operatorname{Cov}(f(A_0),f(A_t)).
\]

Because the generator is reversible, this variational problem selects the eigenfunctions associated with its smallest nonzero decay eigenvalue.

There is a deep established result here: the Caputo–Liggett–Richthammer proof of Aldous' spectral-gap conjecture, together with the exclusion/interchange-process relationship, implies that the spectral gap of the \(k\)-particle symmetric exclusion process equals that of the underlying single-particle random walk. <Cite refs={["turn989252search0","turn989252search4"]}/>

Therefore

\[
\boxed{
\sup_{\substack{\mathbb E_\mu f=0\\
\operatorname{Var}_\mu(f)=1}}
\operatorname{Cov}_\mu(f(A_0),f(A_t))
=
e^{-\lambda_1(G)t},
}
\tag{9}
\]

where \(\lambda_1(G)\) denotes the smallest positive graph-Laplacian eigenvalue.

A scalar observable \(F_v\), with \(v\) a corresponding graph eigenvector, attains this optimum after normalization.

If the eigenvalue is simple, this selects the observable uniquely up to scale and sign.

This is a genuine instance of **dynamics selecting a collective predictive variable rather than the investigator prescribing one**.

The interaction graph, exchange rates, and conservation sector together identify the variable with maximal persistence. Its conditional expectation then obeys an exact autonomous law.

But—and this is the decisive qualification—the process \(F_v(A_t)\) need not be Markovian as a stochastic process.

### Why the distinction survives

The generator closes on the linear observable:

\[
\mathcal L_cF_v=-\lambda F_v.
\]

But the infinitesimal variance of its stochastic increments is

\[
\boxed{
\Gamma(F_v)(A)
=
\sum_{\{i,j\}\in E}
c_{ij}(v_i-v_j)^2
(\mathbf1_{i\in A}-\mathbf1_{j\in A})^2.
}
\tag{10}
\]

This quantity generally depends on microscopic occupation arrangements beyond the scalar \(F_v(A)\).

Even perfect closure of the mean does not guarantee closure of the variance, transition rates, or higher-order distributions.

And for jump processes, closure of the first two moments alone is still insufficient: the full jump kernel must be determined by the reduced state.

The microscopic configuration can therefore carry information irrelevant to the next conditional mean but essential to predicting fluctuations.

That is the crucial separation uncovered by this investigation.

---

## 5. The underlying invariant is an observable algebra

There is a compact mathematical formulation that explains why the positive and negative results coexist.

Let

\[
\mathcal A\subseteq\mathbb R^{\Omega_k}
\]

be a unital algebra of observables, closed under pointwise multiplication.

In a finite microscopic state space, every such algebra corresponds to a partition: two configurations are equivalent exactly when every observable in \(\mathcal A\) takes the same value on them.

The algebra consists of all functions on the resulting quotient.

Full predictive closure is equivalent to

\[
\boxed{
\mathcal L_c\mathcal A\subseteq\mathcal A.
}
\tag{11}
\]

This is stronger than merely possessing an invariant linear space of observables.

For example, the span of \(1\) and \(F_v\) is invariant under the generator, but it is generally not closed under multiplication:

\[
F_v^2\notin\operatorname{span}\{1,F_v\}.
\]

To predict the full distribution of \(F_v\), we need the evolution of functions such as \(F_v^2,F_v^3,\ldots\), not just \(F_v\).

The no-go theorem can now be restated:

**For generic heterogeneous symmetric exclusion dynamics, the only proper nonconstant generator-invariant unital observable algebra is, at half-filling, the algebra of functions invariant under particle–hole complementation.**

This is the representation-independent mathematical principle.

A predictive macroscopic geometry corresponds to the spectrum of an invariant commutative observable algebra. In this finite setting, that spectrum is a finite quotient space.

Conservation alone does not ensure that a useful proper algebra exists. Independent interactions generally destroy exact invariant subalgebras, even while leaving many invariant linear subspaces.

The algebraic formulation is rooted in established Markov-process and functional-analysis theory. The specific exclusion-process classification above is a deduction from it, not proof of a new general mathematical theory.

---

## 6. Exact example and verification

Consider four sites arranged in a path,

\[
1-2-3-4,
\]

with exchange rates \(1,2,4\), and two particles.

There are six microscopic configurations:

\[
12,\ 13,\ 14,\ 23,\ 24,\ 34.
\]

The complement equivalence classes are

\[
X=\{12,34\},\qquad
Y=\{13,24\},\qquad
Z=\{14,23\}.
\]

The exact reduced generator is

\[
\boxed{
\bar Q=
\begin{pmatrix}
-2&2&0\\
2&-7&5\\
0&5&-5
\end{pmatrix}.
}
\]

The reduction has three genuine dynamical states rather than six. Every predicted probability for future transitions among \(X,Y,Z\) is exactly correct, independent of the unknown microscopic configuration within each class.

This is a small emergent *transition geometry*: the quotient is a weighted three-state path. Its edges and rates descend from the interacting process.

At equilibrium, the six configurations have equal probability. The reduction removes exactly one bit:

\[
\log_2 6-\log_2 3=1.
\]

For every half-filled system with \(n=2k\), the same result holds:

\[
\boxed{
H(\text{microstate})-H(\text{complement quotient})=1\text{ bit}.
}
\]

This is an entropy statement about the uniform stationary distribution, not an assertion that the dynamics minimize entropy.

### Exhaustive computational checks

I enumerated every set partition for small connected path graphs and tested invariance under every elementary exchange.

| Sites \(n\) | Particles \(k\) | Microscopic states | Partitions tested | Robustly lumpable partitions |
|---|---|---:|---:|---:|
| 4 | 1 | 4 | 15 | 2 |
| 4 | 2 | 6 | 203 | 3 |
| 5 | 2 | 10 | 115,975 | 2 |

The three partitions for \(n=4,k=2\) were exactly the identity, the universal partition, and the complement partition.

The other tested sectors had only the two trivial partitions.

Repeating the check using fixed heterogeneous rates \(1,2,4,\ldots\) gave the same classification for the two larger cases.

These computations are verification of finite instances, not a substitute for the general proof.

---

## 7. Why the earlier asymptotic-indistinguishability approach cannot capture this result

For the finite irreducible exclusion process,

\[
\lim_{t\to\infty}
\left\|
\mathbb P(A_t\in\cdot\mid A_0=A)
-
\mathbb P(A_t\in\cdot\mid A_0=B)
\right\|_{\mathrm{TV}}
=0
\]

for every pair of initial configurations \(A,B\).

Consequently, defining microscopic equivalence from eventual convergence of their probability distributions identifies **every** pair of states.

The resulting quotient is trivial.

Yet the half-filled system has a nontrivial, exactly predictive Markov quotient at every finite time.

And every particle-number sector possesses dynamically selected spectral observables with exact conditional-mean predictions.

Thus the previous equivalence relation discards transient predictive information that remains mathematically real, even when the system has a unique attracting equilibrium distribution.

The accumulated-shear obstruction established that vanishing instantaneous errors need not produce continuous asymptotic phase.

The new result goes underneath that problem. It shows that predictive sufficiency is fundamentally a property of **which algebra of future observables is required to close**.

There is no universal answer independent of the prediction task.

---

## 8. Where the theorem fails

The no-go has precise boundaries.

It assumes a finite fixed-particle-number sector, independent positive symmetric edge-exchange rates, a deterministic observable of the instantaneous configuration, and full Markovian closure for every initial law.

It does not rule out weaker forms of sufficiency.

**Special symmetries.** Homogeneous exchange rates can support much larger exact reductions. For example, on a complete graph with equal rates, the number of particles inside a chosen subset is a closed birth–death process. Generic independent perturbations of edge rates destroy that closure.

**Conditional means.** Spectral occupation observables are exactly predictive in conditional expectation, as already proved. They are not counterexamples to the theorem because their full projected laws generally fail to close after genuine information loss.

**Restricted initial ensembles.** A projection may be Markovian under equilibrium or a specially prepared family of initial distributions without being strongly lumpable for every initial state.

**Non-Markovian reductions.** An observable with memory can retain predictive information even when no instantaneous Markov quotient exists.

**Thermodynamic limits.** A sequence of finite systems may converge to an autonomous continuum equation despite the absence of exact finite-system lumpability. Hydrodynamic limits for exclusion processes are an established example. <Cite ref="turn461032search1"/>

**Other interaction mechanisms.** Asymmetric exchange, creation and annihilation, multispecies dynamics, and conservative continuous-spin systems need different classification arguments.

The result therefore does not show that macroscopic collective dynamics are impossible. It shows that **requiring exact, all-initial-state Markovian closure at finite system size is exceptionally restrictive** in this natural class.

---

## 9. Originality audit

The underlying mathematical ingredients are established:

- Strong lumpability and invariant observable algebras are classical.
- Symmetric exclusion processes and particle–hole symmetry are classical.
- The primitivity properties of the symmetric-group action on \(k\)-subsets, with the complementary-pair exception, are established combinatorics.
- The equality between exclusion-process and single-particle spectral gaps follows from the celebrated work of Caputo, Liggett, and Richthammer.
- Spectral selection of maximally persistent reversible Markov observables is established operator theory.

The specific classification of **all generic-rate strongly lumpable partitions for connected exclusion processes**, including the unique half-filling exception and its one-bit bound, has been proved here using those ingredients.

I did not locate an exact prior publication of this complete statement in the targeted searches. However, its proof is a short consequence of well-known theory, so it would be inappropriate to claim mathematical novelty without a much more exhaustive literature and citation search.

A particularly relevant recent extension of the spectral side is <Link url="https://arxiv.org/abs/2609.10450" title="Aldous' spectral gap phenomena in stochastic exchange models"/> by Caputo, Quattropani, and Sau (September 2026). It extends low-degree spectral-mode results to broader conservative exchange models, reinforcing that predictive low-order modes can arise in systems whose full state spaces are enormously larger. <Cite ref="turn989252academia37"/>

The strongest result of this investigation is therefore a **proved model-class impossibility theorem and a precise conceptual separation**, not a verified original fundamental theorem.

---

## 10. What has actually changed

The initial investigation tried to produce an autonomous macroscopic state by physically eliminating hidden dimensions.

The previous continuation replaced physical collapse with asymptotic equivalence and coherent quotient geometry.

This investigation identifies a deeper distinction:

<box gap={3}>
  <row align="start" gap={3}>
    <box width="34px" align="center">
      <icon name="activity" size="lg"/>
    </box>
    <box flex="1" gap={1}>
      **Predictive linear subspace**

      Sufficient to evolve selected expectations or correlation modes. Such variables can be dynamically identified through the generator's spectrum.
    </box>
  </row>
  <divider color="subtle"/>
  <row align="start" gap={3}>
    <box width="34px" align="center">
      <icon name="network" size="lg"/>
    </box>
    <box flex="1" gap={1}>
      **Predictive observable algebra**

      Sufficient to evolve complete probability laws for the corresponding instantaneous macroscopic state. Requires closure under products and the generator.
    </box>
  </row>
  <divider color="subtle"/>
  <row align="start" gap={3}>
    <box width="34px" align="center">
      <icon name="shield-alert" size="lg"/>
    </box>
    <box flex="1" gap={1}>
      **Generic obstruction**

      Independent microscopic interactions can support many exact predictive linear modes while allowing no nontrivial information-losing Markovian observable algebra.
    </box>
  </row>
</box>

That is the substantive finding.

Conservation, predictive information, and effective geometry can be connected through a common dynamical generator. But they do not necessarily organize into one autonomous macroscopic state.

The information to be retained matters. The required predictive accuracy matters. The allowed microscopic initial states matter.

There is no automatic passage from a few persistent collective variables to a geometrically meaningful sufficient description of the entire stochastic future.

## The next decisive question

The theorem makes the next problem sharper than before:

**Can a natural conservative interacting system dynamically select an approximately invariant observable algebra whose prediction error vanishes in a many-particle limit, without prescribing the coarse variables or imposing a special symmetry?**

The most promising attack would use the generator's spectral structure to select candidate observables, then prove that their multiplicative algebra becomes approximately invariant under the dynamics for physically characterized initial ensembles.

That would connect dynamically generated information geometry with actual predictive sufficiency rather than merely low-order correlation closure.

It would also confront the strongest obstruction established here: exact finite-system sufficiency is generically unavailable, even when the system has canonically selected predictive modes.

A positive theorem would need to explain why the obstruction disappears under scaling, which observable algebra is selected, and what assumptions on microscopic ensembles make its dynamics autonomous.

A negative theorem would establish that even a spectral gap and a conservation law are insufficient to select a macroscopic predictive geometry.

**That is the next mathematical frontier exposed by the result, rather than another variation on geometric collapse.**

Should the next investigation attack <FollowUp value="Scaling sufficiency" query="Prove or disprove that natural conserved interacting particle systems dynamically select approximately invariant predictive observable algebras in the thermodynamic or hydrodynamic limit, with an explicit error bound and without prescribing the macroscopic variables."/> or <FollowUp value="Generator rigidity" query="Push the exact predictive-algebra impossibility theorem beyond symmetric exclusion to natural conservative interacting systems with nonlinear or nonreversible generators, looking for the sharpest structural classification or obstruction."/>?
