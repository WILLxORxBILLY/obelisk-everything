# The 32 words and their executed occurrences

A source occurrence indicates use in the suite. Only the profile operations and the device assumptions enter the mathematical classification. Rules and costs below are quoted from the candidate dictionary.

## 1 · model

[Orbit.obl line 1](Orbit.obl#L1) · declared change cost 0

    model Orbit {

> Binds isolated namespace (P, X, laws); zero cross-model coercion without explicit morphism.

## 2 · port

[Controls.obl line 2](Controls.obl#L2) · declared change cost 0

     port [A,B]

> Tier-0 opaque boundary atom (DecidableEq, zero Euclidean metric); algebraic reading checks (u,v) != (0,0) on Gamma_0.

## 3 · line

[Lines.obl line 11](Lines.obl#L11) · declared change cost 0

    line e_ac = line(A, C)

> State exists iff active differential runs across >= 2 distinct ends (p != q, l2 = -l1 != 0, sq > 0); p == q returns Err(IdleCollapse).

## 4 · case

[Formation.obl line 9](Formation.obl#L9) · declared change cost 0

    case all = [z,a,b,c]

> Fixes finite canonically ordered realization sequence X = [x_0..x_{N-1}] so all witnesses and collisions select least index.

## 5 · word

[Controls.obl line 25](Controls.obl#L25) · declared change cost 0

    word xop = word("X")

> Reduces string confluently to (x, z, p) = i^p X^x Z^z in F_2^n x F_2^n x Z_4 via (x,z,p)*(u,v,q) = (x^u, z^v, (p+q+2<z,u>) mod 4).

## 6 · bit

[Controls.obl line 23](Controls.obl#L23) · declared change cost 0

    f = branch(0,bit(0),read(1))

> eval(bit(b), rho) = b for every case valuation rho.

## 7 · read

[Tests.obl line 4](Tests.obl#L4) · declared change cost 0

    read merge = [0,1]

> eval(read(i), rho) = rho[i] at the current aligned case snapshot.

## 8 · compare

[Formation.obl line 11](Formation.obl#L11) · declared change cost 0

    read y = compare(a,all)

> Evaluates symmetric zero-diagonal D(u,v) on atoms and bilinear B(s,t) = m(s)^T D m(t) mod 2 on profiles.

## 9 · other

[Controls.obl line 5](Controls.obl#L5) · declared change cost 0

    z = other(A,A)

> eval(other(a,b), rho) = eval(a,rho) XOR eval(b,rho); unique associative self- erasing disagreement ([b,[b,x]] = x).

## 10 · change

[Panel.obl line 15](Panel.obl#L15) · declared change cost 1

    read hit = change(x,y)

> eval(change(a,b), rho) = eval(a,rho) AND eval(b,rho); paid signed crossing = 4-mark meridian rewiring failure.

## 11 · branch

[Controls.obl line 23](Controls.obl#L23) · declared change cost 1

    f = branch(0,bit(0),read(1))

> Canonical folded other(no, change(read(r), other(yes, no))); folds identical branches (yes == no -> yes) deterministically.

## 12 · turn

[Feedback.obl line 8](Feedback.obl#L8) · declared change cost 0

    c = turn(b,a)

> T_a(x) = x XOR (B(a,x) * a); unique nonidentity B-automorphism fixing a^perp (order 2).

## 13 · braid

[Controls.obl line 24](Controls.obl#L24) · declared change cost 0

    factors = braid([a,b],[0])

> R(a, x) = (T_a(x), a); unique effect-preserving passage T_a T_x = T_y T_a (generates Q_8 on 3 ordered active places).

## 14 · produce

[Controls.obl line 22](Controls.obl#L22) · declared change cost 0

    refute reversible(plane,[raw,nextProbe],raw,[produce(a)])

> F(x, y) = if B(x,y) == 1 then x XOR y else 0; unique productive Sp(2m,F_2)-equivariant rule satisfying Jacobi cyclic cancellation.

## 15 · witness

[Lines.obl line 26](Lines.obl#L26) · declared change cost 0

    prove witness(e_cs, e_ac, e_cb)

> Computes N = [A,B] and [C,N]; over any CommRing, sq([C,[el<p,q>,el<q,s>]]) = 64*[p,s]^2*form(C,q)^2 >= 0 (= 0 iff C attaches to shared port q).

## 16 · compose

[Lines.obl line 28](Lines.obl#L28) · declared change cost 1

    prove compose(e_ac, e_cb)

> Eliminates shared port q to form E_pr (p != r) via quadratic compilation 2[p,r]*form(p,q)*form(q,r) = cross(p,q)(q,r)*form(p,r); rejects if p == r.

## 17 · compile

[Formation.obl line 16](Formation.obl#L16) · declared change cost 0

    prove compile(all,raw,[turn(a)],4)

> Deterministic partition refinement to minimal Nerode congruence F (classes numbered 0..K-1 by first case index); zero archival Memory/Record.

## 18 · enact

[Controls.obl line 27](Controls.obl#L27) · declared change cost 0

    word xz = enact(xop,zop)

> Applies L*W*R or swap dual(x,z,p) = (z,x,(p+2<x,z>) mod 4) deterministically across shared boundary ports.

## 19 · covers

[Orbit.obl line 14](Orbit.obl#L14) · declared change cost 0

    prove covers(z,gapaz)

> Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).

## 20 · force

[Panel.obl line 23](Panel.obl#L23) · declared change cost 0

    prove force(dx,0,x,0)

> Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible | ForcedFalse(i_0) | ForcedTrue(j_0) | Free(i_0, j_0).

## 21 · switch

[Tests.obl line 11](Tests.obl#L11) · declared change cost 0

    refute switch(1,[[1,1,1]])

> Evaluates Extend(F, s) <-> (s == false || SAT(F)); returns ForcedFalse(0) iff UNSAT(F), or Free(0, least_sat_mask) iff SAT(F).

## 22 · perp

[Panel.obl line 30](Panel.obl#L30) · declared change cost 0

    prove perp([x,y])

> Computes hidden twin relation S^perp = {(i, j) : i < j and forall s in S, s(i) == s(j)} and bidual closure S^{perp perp}.

## 23 · cancel

[Panel.obl line 31](Panel.obl#L31) · declared change cost 0

    prove cancel([x,y],[0,1,2,3])

> Computes D(W) = {S subseteq X : |S| even >= 2, XOR_{s in S} q(s) == 0 forall q in W}; |S|=2 are collisions, |S|=4 induce chi; crossing filters B_S(p,q)==0.

## 24 · derive

[Formation.obl line 28](Formation.obl#L28) · declared change cost 0

    prove derive([silent],bare)

> Constructive proof_or_collision: synthesizes canonical constant-folded Formula<k> when covers(reads, target) holds, else returns least twin (i, j) in S^perp.

## 25 · reuse

[Controls.obl line 18](Controls.obl#L18) · declared change cost 0

    refute reuse(plane,raw,[turn(a)])

> Reduces congruence + refusal visibility to Covers((W(x), a), map(W, step(x, a))) across all pairs.

## 26 · reversible

[Controls.obl line 21](Controls.obl#L21) · declared change cost 0

    prove reversible(plane,[raw,nextProbe],raw,[turn(a)])

> Verifies two-sided congruence E subseteq W subseteq F: Covers(W, view) and W(x)==W(y) <-> W(f(x))==W(f(y)) (refutes state-count-only shortcuts).

## 27 · build

[Panel.obl line 25](Panel.obl#L25) · declared change cost 0

    refute build([x,y],[dx],0)

> Build(0,V,T) <-> T subseteq Aff(V); Build(k+1,V,T) <-> exists canonical (a,b) in Aff(V)^2 with Build(k, V U {a & b}, T) sharing wires across all outputs.

## 28 · encode

[Panel.obl line 27](Panel.obl#L27) · declared change cost 0

    prove encode([x,y],dx,2,0)

> Computes J_w(f) = min { k : exists Q of width <= w with Build(k,V,Q) and Covers(Q,f) }; J_1(f) = c_and(f) and E(s,w) == 1 <-> s < J_w(f).

## 29 · decide

[Tests.obl line 15](Tests.obl#L15) · declared change cost 0

    prove decide(3,[0,0,1],rules,[2,1],[["",0],["0",0],["1",1],["11",1],["010",1],["000",0]])

> Standard Cook-Karp uniform complexity: one deterministic algorithm decides x in L within t(|x|) steps (anchoring P, NP witness verifier V(x,w), coNP).

## 30 · perp_inf

[Tests.obl line 16](Tests.obl#L16) · declared change cost 0

    prove perp_inf(3,[0,0,1],rules,[2,1],[["","11"],["1","11"],["10","0110"]],1)

> q perp_inf d <-> exists N_q, forall n >= N_q, q(x_n) == q(y_n); countably exhaustible P satisfies P = P^{perp_inf perp_inf}, and P = NP <-> exists n, E_n == 0.

## 31 · prove

[Panel.obl line 30](Panel.obl#L30) · declared change cost 0

    prove perp([x,y])

> Emits standalone Lean 4.36.0 theorem importing ForceDictionary/UnifiedDots and checks exit 0 with zero sorryAx/custom axioms + SHA-256 receipt.

## 32 · refute

[Panel.obl line 21](Panel.obl#L21) · declared change cost 0

    refute covers([dx,y],x)

> Certifies negation via canonical least collision, empty-fibre infeasibility, Borel trap, backward collision, or shared-lift rank obstruction.

