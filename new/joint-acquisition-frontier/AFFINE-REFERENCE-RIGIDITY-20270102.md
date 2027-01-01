# A shared affine reference does not repair the original-eight covariance obstruction

Continuation of [actual-eight covariance](ACTUAL-EIGHT-COVARIANCE-20270102.md). One obvious escape from linear sign-reference rigidity is to let each actor transport all character labels by an affine, rather than linear, map. The result below rules out that escape on the complete one-pair-per-direction model, even without assuming in advance that the affine maps share a fixed point.

## Theorem (automatic common affine reference)

Let V=F₂^r with nondegenerate alternating B, r≥4, and let t_1,…,t_r be a basis of actual available transvection actors. For each nonzero a∈V choose one character pair E_a={v_a,v_a+a}. Suppose there are direction-independent shifts c_i∈V such that, for each available actor,
E_{T_{t_i}a}=T_{t_i} E_a+c_i
for every nonzero a. Then there is a unique u∈V with c_i=B(t_i,u)t_i for all i. Translating all character labels by u makes the covariance exactly linear:
F_a=E_a+u,   F_{T_{t_i}a}=T_{t_i}F_a.

**Proof.** Fix one actor t. Every nonzero a in t^perp is fixed by the direction transvection. Pair equality requires that the displacement of v_a under the affine map be either 0 or a. Thus c+B(t,v_a)t lies in span(a), and c lies in span(a,t) for every such a. In dim r≥4 the quotient t^perp/span(t) has dimension at least two. Two independent directions modulo t force the intersection of their two planes span(a,t) to be span(t). Therefore c=εt. Repeat for each basis actor. Nondegeneracy of B and their independence give a unique u with B(t_i,u)=ε_i. Since T_{t_i}u+u=c_i, translating by u cancels the affine shifts. QED.

No global composition relation was assumed for the affine shifts. The common fixed reference is forced directly by the actual silent-direction equality constraints and the availability of a whole basis of actors.

**Actual historical rank-eight consequence.** The original eight masks of J=(22,41,73,134,97,146,148,104) generate all charge-one transvections by the verified conjugation calculation. Any choice of one pair per nonzero direction covariant under those eight with arbitrary shared affine shifts is therefore E_a={u,u+a}. The union requires all 256 sectors. Allowing a moving global affine reference, with an arbitrary independently declared shift per actor, does not recover the square-root-scale optimum.

**Rank four.** The charge-one perfect difference cover remains a genuine covariant six-sector solution (and any global translation of it remains an equivalent affine choice), because the linear rigidity conclusion that E_a is aligned fails there. The auto-common-reference theorem still applies; there is simply a nonaligned equivariant relation once the common gauge is removed.

## Interpretation and next discriminator

Actual source-bound sign transport could depend on a, on the acting source history, or on a further internal role. That is not a direction-independent affine correction; it is precisely the missing relational mechanism that must be derived and charged. The current result means that giving the compiler an arbitrary common moving origin is mathematically insufficient. To retain nonaligned critical signed compression under all original eight grade actions one needs a richer actual relation (multiple candidate pairs, a smaller covariance contract, genuine direction-dependent phase transport or additional carried structure). Each such hypothesis has a distinct observable cost; no physical claim is made here.

This is a direct constraint from otherness and charge-grade composition on a proposed sign representation, before a probability law. It strengthens the [nonfree source-stabilizer extension](NONFREE-SIGNED-ORBIT-20270102.md) and provides a negative control for any future claim that the master can combine independently optimized signed resources without retaining the relational reference.
