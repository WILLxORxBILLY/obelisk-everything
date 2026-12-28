# Do overlapping comparison triangles calibrate the controls?

**No.** Every one of the 20 triangles in the 15-charge model can give the prescribed two-step readings while 24 silent inputs move. Two different repairs work. One restricts the information the update may use. The other adds observable trials.

## The experiment

Use the [internal readout setup](Readout.md). V is a finite nondegenerate binary alternating space. All nonzero labels are available. An unchanged controller a acts on a separate target by a fixed deterministic map F_a from active labels to active labels. There is no extra state. The positive test is

    B(a,F_b(F_a(t))) = B(b,t)        whenever B(a,b)=1.            (P)

Calibration means F_a(t)=t whenever B(a,t)=0. The candidate exchange is T_a(t)=t+B(a,t)a. The table B alone says nothing about which update occurs. We ask whether even adding (P) suffices. The [earlier injectivity proof](Readout.md) needs only (P), so every F_a is a permutation in finite dimension.

## A family invisible to all positive tests

Choose a fixed nonzero r. Let e_a be 1 if B(a,r)=0 and 0 otherwise. Define

    F_a(t) = t + B(a,t)a + e_a B(r,t)(a+r).

These are linear involutions. When the correction is enabled, both a and r are silent to both displacement directions, so both coefficients survive the first application. When disabled this is the ordinary turn. In either case F_a fixes a and preserves its own comparison with every target.

For B(a,b)=1, expand against any intermediate state s.

    B(a,F_b(s)) = B(a,s) + B(b,s) + e_a e_b B(r,s)
                = B(b,F_a(s)).

Set s=F_a(t) and use the involution. This proves (P), even for the alternative law. The same construction works in every even dimension at least four. Pick a silent to r outside its line. The independent rows admit t silent to a and positive to r. Then F_a(t)=t+a+r differs from t. Overlap alone never resolves this family.

In four bits, adjacent basis pairs (1,2) and (4,8) compare positively, with all other basis pairings zero. Addition is bitwise XOR. Choose r=8. The silent input a=1,t=4 goes to 13. There are six affected controllers and four silent violations per affected controller. All 15 choices of r give distinct alternatives. Including exchange there are at least 16 solutions, with no claim of an exhaustive count.

The positive constraints mention every charge, yet they cannot exclude an extra preferred direction in the law. The parameter r is fixed once, with no evolving memory. These maps need not preserve comparisons between arbitrary pairs. Requiring full independence of names would rule them out.

## Repair 1 · Require no new witness

Assume only that every probe silent to a and t is silent to F_a(t). Hence the output lies in their span by the [common kernel argument](README.md). Full independence of names implies this restriction. The shear along such a probe fixes both inputs, so it fixes the output. No physical execution of that shear is required.

Activity gives F_a(a)=a. For B(a,b)=1, (P) with t=a forces B(a,F_b(a))=1. The output is not b since F_b fixes b and is injective. It cannot be a either. Thus it is a+b.

For distinct silent a,t, injectivity leaves only t or t+a as F_a(t). Choose b positive to a and silent to t. If the output were t+a, the second step would be positive and give t+a+b. The final comparison with a is 1, contradicting the required 0. Thus calibration follows. This proof also works in infinite dimension. The input restriction and (P) are independent additions to the bare table.

## Repair 2 · Use additional comparisons without restricting the update

In the 15-charge space add the following readout for the 19 ordered pairs listed in [the log](calibration.log), for every active t.

    B(a,F_b(F_a(t))) = B(a,t)        for selected B(a,b)=0.       (S)

These are final comparison bits only. No intermediate target is required to remain fixed. Exchange passes (P) and (S) by expansion. The following shows uniqueness among arbitrary deterministic maps in this experiment.

**Linear test on each intermediate label.** Fix s and put U_a=F_a⁻¹(s), V_b=F_b(s). Substituting t=U_a gives homogeneous linear equations on 120 bits.

    B(a,V_b) = B(b,U_a)  for P
    B(a,V_b) = B(a,U_a)  for S

[Binary elimination](calibration.py) gives rank 96 for P and 115 after 19 additional independent rows. All remaining silent rows give no further rank. The following 32 assignments satisfy the equations, for p in V and k a bit.

    V_b = U_b = p + (B(b,p)+k)b.

They are distinct. Two representations would put their p difference in every controller line, hence the difference is zero and the bits agree. This exhausts the five-dimensional kernel. This rank argument chooses 19 sufficient contexts. It does not establish minimality among nonlinear uniqueness arguments.

**Permutation consistency across labels.** All U and V coincide, so every map is an involution. Active outputs exclude k=1 with p nonzero (choose b=p), and k=0 with p zero. The exceptional pattern p=0,k=1 gives F_b(s)=b for all b. It cannot coexist with an ordinary pattern at a different label t, since for the latter's p we would have F_p(t)=p=F_p(s). Two exceptional patterns also collide. Thus each s has an ordinary pattern F_b(s)=T_b(P(s)) with P a permutation by injectivity.

Fix s and put p=P(s). For every active b silent to p, F_b(s)=p. Involutivity gives T_b(P(p))=s for every such b. If P(p) differs from p, the independent rows of p and P(p) admit a nonzero common silent b and a b silent only to p among the two. Their turns give different outputs on P(p), impossible. Hence P(p)=p and s=p. This proves F_b=T_b throughout.

In particular the 285 added trials derive calibration without assuming it, conditional on their outcomes. They are mathematical predictions, not measured data.

## Reproduction

Run `bash verify-calibration.sh` with the sibling v6 Lean toolchain. [Lean](Calibration.lean) proves the r=8 violation, self-fixing involutions, own-bit preservation and the complete positive readout by kernel computation. [Lean log](calibration-lean.log). [Python](calibration.py) checks all 15 alternatives and the linear certificate for the extra trials. A SAT search suggested the example. No solver or solver verdict is needed for verification. The general formula, first repair and permutation consistency argument are written proofs.
