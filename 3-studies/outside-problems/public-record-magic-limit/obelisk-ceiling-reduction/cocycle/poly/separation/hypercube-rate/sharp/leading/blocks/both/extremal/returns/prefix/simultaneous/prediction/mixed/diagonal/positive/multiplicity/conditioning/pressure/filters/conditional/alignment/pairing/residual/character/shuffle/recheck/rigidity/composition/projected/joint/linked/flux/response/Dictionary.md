# Runtime definitions

The [dictionary](dict.json) supplies these rules verbatim. The [conformance run](bridge.txt) tracks which parsed sources exercise them. [Source fingerprints](sources.tsv) identify the executable and author texts.

**1 · model**

Binds isolated namespace (P, X, laws); zero cross-model coercion without explicit morphism.

**2 · port**

Tier-0 opaque boundary atom (DecidableEq, zero Euclidean metric); algebraic reading checks (u,v) != (0,0) on Gamma_0.

**3 · line**

State exists iff active differential runs across >= 2 distinct ends (p != q, l2 = -l1 != 0, sq > 0); p == q returns Err(IdleCollapse).

**4 · case**

Fixes finite canonically ordered realization sequence X = [x_0..x_{N-1}] so all witnesses and collisions select least index.

**5 · word**

Reduces string confluently to (x, z, p) = i^p X^x Z^z in F_2^n x F_2^n x Z_4 via (x,z,p)*(u,v,q) = (x^u, z^v, (p+q+2<z,u>) mod 4).

**6 · bit**

eval(bit(b), rho) = b for every case valuation rho.

**7 · read**

eval(read(i), rho) = rho[i] at the current aligned case snapshot.

**8 · compare**

Evaluates symmetric zero-diagonal D(u,v) on atoms and bilinear B(s,t) = m(s)^T D m(t) mod 2 on profiles.

**9 · other**

eval(other(a,b), rho) = eval(a,rho) XOR eval(b,rho); unique associative self- erasing disagreement ([b,[b,x]] = x).

**10 · change**

eval(change(a,b), rho) = eval(a,rho) AND eval(b,rho); paid signed crossing = 4-mark meridian rewiring failure.

**11 · branch**

Canonical folded other(no, change(read(r), other(yes, no))); folds identical branches (yes == no -> yes) deterministically.

**12 · turn**

T_a(x) = x XOR (B(a,x) * a); unique nonidentity B-automorphism fixing a^perp (order 2).

**13 · braid**

R(a, x) = (T_a(x), a); unique effect-preserving passage T_a T_x = T_y T_a (generates Q_8 on 3 ordered active places).

**14 · produce**

F(x, y) = if B(x,y) == 1 then x XOR y else 0; unique productive Sp(2m,F_2)-equivariant rule satisfying Jacobi cyclic cancellation.

**15 · witness**

Computes N = [A,B] and [C,N]; over any CommRing, sq([C,[el<p,q>,el<q,s>]]) = 64*[p,s]^2*form(C,q)^2 >= 0 (= 0 iff C attaches to shared port q).

**16 · compose**

Eliminates shared port q to form E_pr (p != r) via quadratic compilation 2[p,r]*form(p,q)*form(q,r) = cross(p,q)(q,r)*form(p,r); rejects if p == r.

**17 · compile**

Deterministic partition refinement to minimal Nerode congruence F (classes numbered 0..K-1 by first case index); zero archival Memory/Record.

**18 · enact**

Applies L*W*R or swap dual(x,z,p) = (z,x,(p+2<x,z>) mod 4) deterministically across shared boundary ports.

**19 · covers**

Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).

**20 · force**

Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible | ForcedFalse(i_0) | ForcedTrue(j_0) | Free(i_0, j_0).

**21 · switch**

Evaluates Extend(F, s) <-> (s == false || SAT(F)); returns ForcedFalse(0) iff UNSAT(F), or Free(0, least_sat_mask) iff SAT(F).

**22 · perp**

Computes hidden twin relation S^perp = {(i, j) : i < j and forall s in S, s(i) == s(j)} and bidual closure S^{perp perp}.

**23 · cancel**

Computes D(W) = {S subseteq X : |S| even >= 2, XOR_{s in S} q(s) == 0 forall q in W}; |S|=2 are collisions, |S|=4 induce chi; crossing filters B_S(p,q)==0.

**24 · derive**

Constructive proof_or_collision: synthesizes canonical constant-folded Formula<k> when covers(reads, target) holds, else returns least twin (i, j) in S^perp.

**25 · reuse**

Reduces congruence + refusal visibility to Covers((W(x), a), map(W, step(x, a))) across all pairs.

**26 · reversible**

Verifies two-sided congruence E subseteq W subseteq F: Covers(W, view) and W(x)==W(y) <-> W(f(x))==W(f(y)) (refutes state-count-only shortcuts).

**27 · build**

Build(0,V,T) <-> T subseteq Aff(V); Build(k+1,V,T) <-> exists canonical (a,b) in Aff(V)^2 with Build(k, V U {a & b}, T) sharing wires across all outputs.

**28 · encode**

Computes J_w(f) = min { k : exists Q of width <= w with Build(k,V,Q) and Covers(Q,f) }; J_1(f) = c_and(f) and E(s,w) == 1 <-> s < J_w(f).

**29 · decide**

Standard Cook-Karp uniform complexity: one deterministic algorithm decides x in L within t(|x|) steps (anchoring P, NP witness verifier V(x,w), coNP).

**30 · perp_inf**

q perp_inf d <-> exists N_q, forall n >= N_q, q(x_n) == q(y_n); countably exhaustible P satisfies P = P^{perp_inf perp_inf}, and P = NP <-> exists n, E_n == 0.

**31 · prove**

Emits standalone Lean 4.36.0 theorem importing ForceDictionary/UnifiedDots and checks exit 0 with zero sorryAx/custom axioms + SHA-256 receipt.

**32 · refute**

Certifies negation via canonical least collision, empty-fibre infeasibility, Borel trap, backward collision, or shared-lift rank obstruction.

## Standard resource models

**DTM**

Multi-tape Deterministic Turing Machine M = (Q, Gamma_in={|-,0,1,_}, Gamma_work, k, q_0, isAccept, delta) with read-only input tape, read-only witness/advice tape, and k read-write work tapes (Arora-Barak Def. 1.2; Cook 2000 Sec. 1).

Time T_M(x) = halting step count; Space S_M(x) = max distinct work-tape cell index visited.

**DTIME(t(n))**

Languages L subseteq {0,1}* decided by a uniform DTM halting within c * t(|x|) + c steps on every x (Hartmanis-Stearns 1965).

Worst-case deterministic step count across all inputs of length n.

**NTIME(t(n))**

Languages accepted in O(t(n)) steps by a nondeterministic TM (equivalently verified deterministically in O(t(|x|)) over witnesses |w| <= O(t(|x|))).

Worst-case nondeterministic branch length / witness verification steps.

**DSPACE(s(n)) / NSPACE(s(n))**

Languages decided by a uniform TM visiting at most O(s(|x|)) read-write work-tape cells (read-only input excluded so sublinear s(n) is well-defined).

Peak work-tape cells visited prior to halting (Savitch: NSPACE(s) subseteq DSPACE(s^2) for s >= log n).

**L / NL**

L = DSPACE(log_2(n+1)); NL = NSPACE(log_2(n+1)) (Immersion: L subseteq NL subseteq P; Immerman-Szelepcsenyi: NL = coNL).

O(log n) mutable work-tape bits (constant number of O(log n)-bit pointers into read-only input).

**P**

P = U_{k>=0} DTIME(n^k): languages decided by one uniform DTM within c*(|x|+1)^k steps for all x in {0,1}* (Cook 2000 Sec. 1).

Uniform deterministic polynomial time across all input lengths.

**NP**

Languages L with a uniform deterministic poly-time verifier V and poly bound p(n) such that x in L <-> exists w in {0,1}^{<= p(|x|)}, V(x,w) = 1 (Cook 2000 Sec. 1).

Polynomial certificate length + uniform deterministic polynomial verification time.

**coNP**

coNP = { {0,1}* \ L : L in NP }: universal polynomial witness condition x in L <-> forall |w| <= p(|x|), V(x,w) = 1.

Universal inevitability over all polynomial-length completions.

**PSPACE**

PSPACE = U_{k>=0} DSPACE(n^k) = NPSPACE: languages decided in deterministic polynomial work-tape space.

Polynomial mutable work-tape cells, unbounded polynomial/exponential step count (P subseteq NP U coNP subseteq PSPACE).

**EXP (EXPTIME)**

EXP = U_{k>=0} DTIME(2^{(n+1)^k}): deterministic exponential time (Time Hierarchy Theorem: P subsetneq EXP).

2^{n^{O(1)}} deterministic steps.

**PH (Polynomial Hierarchy)**

Sigma_0^p = Pi_0^p = P; Sigma_{i+1}^p = NP^{Sigma_i^p}; Pi_i^p = coSigma_i^p; PH = U_{i>=0} Sigma_i^p subseteq PSPACE (Stockmeyer 1976).

Constant number i of alternating bounded polynomial existential/universal witness quantifiers.

**FP, Karp (<=_m^p) & Cook (<=_T^p)**

FP: poly-time computable f : {0,1}* -> {0,1}*. Karp: L_1 <=_m^p L_2 iff exists f in FP, x in L_1 <-> f(x) in L_2. Cook: L_1 <=_T^p L_2 iff L_1 in P^{L_2}.

Uniform deterministic polynomial-time transformation / oracle query reduction.

**NP-hard & NP-complete**

NPHard(L): forall A in NP, A <=_m^p L. NPComplete(L): L in NP and NPHard(L) (Cook-Levin 1971/1973: SAT, 3SAT; Karp 1972).

Polynomial-time many-one universality for all NP witness-search decision problems.

**BPP / RP / coRP / ZPP**

BPP: Pr_{r <- {0,1}^{p(|x|)}}[V(x,r) = L(x)] >= 2/3 for V in P (RP: 1-sided on yes; coRP: 1-sided on no; ZPP = RP cap coRP).

Polynomial time + polynomial uniform random coin bits with constant >= 2/3 correctness margin.

**#P**

Functions f(x) = |{w in {0,1}^{<= p(|x|)} : V(x,w) = 1}| counting accepting witnesses of a poly-time verifier V (Valiant 1979; Toda: PH subseteq P^{#P}).

Exact witness cardinality over polynomial-length fibres.

**BQP**

Languages decided with probability >= 2/3 by a P-uniform family {Q_n} of poly(n)-gate quantum circuits followed by 1-qubit measurement (Bernstein-Vazirani 1997).

Uniform polynomial quantum gate count (P subseteq BPP subseteq BQP subseteq PSPACE).

**SIZE(s(n)), DEPTH(d(n)), NC, AC^0 & P/poly**

Nonuniform Boolean circuit families {C_n} of size <= s(n) / depth <= d(n); P/poly = U_k SIZE(n^k) = P with poly-length length-only advice a_n (Karp-Lipton 1980).

Per-length DAG gate count / depth (NC^i: poly size, O(log^i n) fan-in-2 depth; AC^0: poly size, O(1) unbounded-fan-in depth).

**MC / c_and(f) (Multiplicative Complexity)**

Minimum number c_and(f) of AND gates in a shared (XOR, AND, 1) DAG computing f : F_2^n -> F_2^m with free XOR, constants, and fan-out (Schnorr 1988; Boyar-Peralta 2000).

Non-affine F_2 multiplications (paid Obelisk change crossings) at fixed input dimension n.

**D^->(f) & J_w(f) (Communication & Panel Formation)**

One-way deterministic communication D^->(f) = ceil(log_2 rank_row(M_f)) (Yao 1979); width-w formation cost J_w(f) = min { c_and(Q) : width(Q) <= w & Covers(Q, f) }.

Channel bit width w vs. shared paid change gates s required to form a sufficient w-bit panel (free final decoder).

**Myhill-Nerode & Bennett Reversible State Complexity**

DFA state complexity K = |[Sigma* : ===_L]| (ceil(log_2 K) bits); Bennett (1973) garbage-free reversible state complexity requires bijective transitions on states.

Reachable future-equivalence classes F vs. two-sided reversible congruence E subseteq W subseteq F.
