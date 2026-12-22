# Can an irreducible relation lack instances?

**Claim audited.** In the V6 alternating binary algebra, for every allowed realization E, XOR irreducibility implies some E(x,y).

**Verdict — refuted.** The four-element plane below is minimal. The corresponding structural assertion with B(x,y)=1 in place of E(x,y) is proved. No time parameter occurs.

## 1. Remove the assumed positive pair

For a bilinear alternating form B on V over F₂, let I mean that no single f from V to F₂ satisfies B(u,v)=f(u)+f(v) on every positive pair. This is the precise test in Triangle.lean. The sums are modulo two.

    I  ⇔  some x,y satisfy B(x,y)=1.

If no such pair exists, even the zero labeling succeeds vacuously. Conversely any positive pair completes to the triangle x,y,x+y with three positive edges. Each bit appears twice in the sum around the triangle, so the labels give zero where the edges give one. This proves both directions without assuming nondegeneracy. In particular, the phrase “irreducible” already carries an existential commitment in this test. Alternation alone allows B=0.

## 2. Remove intrinsic names

Assume nondegeneracy. Define the profile of x to be the function t ↦ B(x,t). Two equal profiles give B(x−y,t)=0 for every t, hence x=y. The zero profile belongs only to zero. Thus every nonzero element participates in a positive comparison. Conversely, if an encoder l and any decoder d satisfy d(l(x),t)=B(x,t) for every x,t, then l must be injective. In finite dimension d₀ this requires at least 2^d₀ distinct codes. The test uses a common indexing of partners.

Remove that indexing as a source of intrinsic names. Every unary label unchanged by all transvections is constant on the nonzero vectors, by the existing transitivity theorem. For a positive pair x,y the two inputs (x,x) and (x,y) then have the same separately supplied labels but opposite answers. This holds for arbitrarily large label sets and arbitrary decoders if even just the second label is invariant. A joint test such as equality is additional relational information. Covariant profiles can permute their entries and need not be invariant labels.

## 3. Test the fully relational frozen model

In F₂² take B((a,b),(c,d))=ad+bc. Write z=x+y for the sum of the basis vectors.

| B | 0 | x | y | z |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| x | 0 | 0 | 1 | 1 |
| y | 0 | 1 | 0 | 1 |
| z | 0 | 1 | 1 | 0 |

The rows are distinct, the three nonzero vectors form an irreducible triangle, and the form is nondegenerate. One positive pair requires two independent vectors by alternation, so no smaller binary vector space suffices. Replace each element by its row and transport addition by pointwise XOR. The same table still holds. There is no need for extra individual properties.

Choose E(u,v) to mean B(u,v)=1 AND B(u,v)=0. This is a parameter-free definition using only B. It gives the empty relation. The alternative E(u,v) iff B(u,v)=1 uses the same vocabulary. Both satisfy support and simultaneous transvection invariance. Definability alone cannot pick a meaning for occurrence.

The general theorem erase says that for every true property P of the fixed base form, an empty allowed E still accompanies P. This concerns restrictions on the base alone. A specific definition of E can of course imply existence, but one must justify why that definition expresses occurrence. The previous passive premise is equivalent to event existence under irreducibility, nondegeneracy and the full allowed law. The forward direction uses the triangle. The reverse uses transitivity on positive pairs, making the premise vacuous.

## 4. Audit trail

| Obligation | Status | Dependencies |
|---|---|---|
| I iff structural witness | Passed | witness, noUnary |
| Profile identity and participation | Passed | profiles, incidence, encoding, nondegeneracy |
| Intrinsic label obstruction | Passed | invariantLabels, noStaticInvariantDecoder, Separation.transitive |
| I forces occurrence | Failed | frozen, erase, four-element model |
| Passive iff occurrence | Passed under stated hypotheses | bridgeCost, conditional, dichotomy |
| Existence of a physical process outside the model | Out of scope | no operational interpretation supplied |

Self-review of local sources. SHA-256 revisions appear in instance-sources.sha256. Run bash verify-instance.sh with the built V6 checkout described in README.md. The clean build audits 24 theorem declarations including nine new ones and replays the proof chain. Run python3 profiles.py with the sibling Obelisk Core installation. For every element in both worlds at sizes 4 and 16, identical profile observations recover identity and structural incidence. They collide for event incidence. The script checks each returned collision against the submitted records and targets. These tests illustrate the universal proof.

The cheapest test of any proposed additional principle is substitution of E empty in this four-element model. If the principle fails, identify the independent justification for that exclusion. If it holds, the model still refutes compulsory occurrence.
