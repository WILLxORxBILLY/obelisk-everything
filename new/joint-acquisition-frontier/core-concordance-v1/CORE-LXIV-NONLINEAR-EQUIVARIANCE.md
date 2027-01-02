# Core LXIV — native equivariance forces nonlinear gauge dynamics

## Exact result
Core LXIII gave the static minimal reciprocal expansion, dim W=2D−n, for a D-dimensional space of zero-preserving Boolean questions containing the n original linear questions. This result adds native transport, not an additional physical axiom. For the full charged transvection action of a nondegenerate binary quadratic space of even dimension n≥6, **there is no additive equivariant section** of the evaluation span onto the original grade space for any polynomial degree d≥2. This holds for the original eight generators in each Obelisk E/U chart, because their conjugate closure includes all charged roots (Core LXI/LXII). A fixed linear gauge cannot be preserved by every native turn.

Let V have nondegenerate alternating B and quadratic refinement q. Let F_d consist of zero-constant Boolean polynomials of degree at most d, P_d=F_d*, p_x evaluation at x, and π:P_d→V restriction to linear questions. Linear substitution by each charged turn T_a(x)=x+B(a,x)a acts naturally on P_d. Degree restriction P_d→P_2 is equivariant, so a section at higher degree would give a section at degree two.

At d=2 write p_x=(x,(x_ix_j)_{i<j}) in a chosen coordinate frame. R=ker π identifies naturally with Λ²V by p_{x+y}+p_x+p_y ↦ x∧y. If an additive equivariant section s existed, t(x)=p_x+s(x) would satisfy
t(x+y)=t(x)+t(y)+x∧y, and t(gx)=Λ²g t(x).
For charged h choose x with B(h,x)=1. Then
(Λ²T_h−I)t(x)=t(h)+x∧h.
The image of Λ²T_h−I lies in h∧V, so t(h)=h∧v.

Every charged a≠h in h⊥ fixes h; equivariance implies 0=(Λ²T_a−I)(h∧v)=B(a,v)h∧a. Consequently B(a,v)=0. These charged a span h⊥: the quotient h⊥/<h> has nondegenerate polar form of dimension n−2≥4 and exactly one charged representative of each coset since q(h)=1. Nonzero cosets span it. Independent mutually orthogonal quotient vectors p,r have charged representatives a,b,c of p,r,p+r; their sum has charge one and lies in <h>, hence equals h. Thus v∈(h⊥)⊥=<h>, so t(h)=0 for every charged h. Choose hot charged a,b (B(a,b)=1), possible since charged vectors span V. Then q(a+b)=1 and t(a+b)=t(a)+t(b)+a∧b=a∧b≠0, a contradiction.

## Exact charge-compatible equivariant construction
No claim is made that the static minimum dimension is impossible for *all* equivariant carrier extensions: the obstruction is specific to an additive equivariant section.

A universal equivariant upper bound requires no splitting: W'=P_d⊕P_d*, with
Ω((p,φ),(r,ψ))=B(πp,πr)+φ(r)+ψ(p),
Q((p,φ))=q(πp)+φ(p).
Ω is alternating and nondegenerate (pair first against arbitrary ψ, then against arbitrary r), and polarizes Q. The action g_P⊕(g_P^{-1})* preserves both and obeys the exact group law. Map original arguments x to (p_x,0), query f to (0,f). Original argument pairings are unchanged and Ω((p_x,0),(0,f))=f(x); charge of an argument is q(x). No Hilbert space, real metric, or probability enters. At rank 8, quadratic static minimum 64 vs natural equivariant upper 72; all nonlinear questions static 502 vs natural upper 510. Finding the sharp equivariant dimension and a native implementation of the induced turns are distinct open problems.

## Replay and scope
The scripts solve the equivariance equations in original E and U coordinates over F₂; each d=2,…,8 inconsistent. The contradiction script yields explicit XOR certificates (13 equations E, 35 U) checked against the original equation rows. Canonical plus/minus controls through n=8 show split at n=2,4 and nonsplit at n=6,8 for quadratic questions; do not extrapolate small-rank results beyond these tested classes. These are exact algebraic computations, not new Lean compilation or physical execution. The native turn action, the question degrees, and original charge are premises. Prior art: the module-extension viewpoint and cotangent/doubled symplectic construction are standard; the exact application to the native E/U roots and nonlinear reciprocal expansion is the present candidate result. 

Dependency: Core LXIII (f0266c1abe7500c9db391a63c836310614b71842), Core LXI (dafea750111387aa12d2e8264b78c7adecb93738), Core LXII (dbcf98e15ad63fd32770afa0f918deab3d095def). Next: prove or refute a charge-preserving group action at the lower bound without requiring a splitting; determine actual native word realization and complexity separately.
