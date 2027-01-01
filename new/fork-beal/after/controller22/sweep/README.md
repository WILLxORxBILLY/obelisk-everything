# 22 · Exhausting all grade-dependent translations

[Source rows](../rows.json) · [Definitions and matrices](../proof.py) · [State synthesis](../synth.py) · [Rank kernel](sweep.cpp) · [Checker](sweep.py) · [All counts and minimizers](sweep.json) · [Receipt](sweep.log)

## 1. Fixed bank and question

The 85 attained signed classes use the ten values of the four-bit public grade coordinate $o$ in [model.py](../model.py). The public grade is an injective affine image of $o$. Fix one of the three installed four-bit private charts $z_j$ from the source rows, and allow **every** recoding $z'=z_j+f(o)$, where $f$ assigns a four-bit translation to each attained grade. Addition is XOR. Names remain distinct within every grade. The same chart applies before and after the offer, including denials.

On the 85 cases let $X=(o,z')$. For each fixed offer $a$ in A through E, $R_a$ has 13 columns. They are the four next grade coordinates, four next private coordinates, acceptance, present completion and sign, next completion and sign. Refusal leaves the state fixed. Complementing acceptance gives denial. Let $Q$ be all monomials of degree at most two on $X$, including the unit. Each rank is over the binary field on these same cases.

## 2. Product bills and exact scope

The first stage uses state-only shared products with arbitrary affine wiring. Its span must contain $Q$. The final single mixed layer allows products of a state wire with an offer-only bit. Offer indicators and affine readouts are available. For this contract the necessary product bills are

$$q=\operatorname{rank}(Q,R_A,\ldots,R_E)-9,\qquad
m=\operatorname{rank}(1,R_A+R_E,\ldots,R_D+R_E)-1.$$

The 9 initial state directions are independent. One grade has 15 distinct private names, forcing all private coefficients of a vanishing affine form to be zero. The public coordinates affinely span dimension four. Fixing an offer turns every mixed output into a state wire or zero, so every $R_a$ must already be in the state span. Each state product adds at most one dimension, proving the first bound. Differencing outputs against E cancels pure-state readouts. Offer-only terms supply constants, and each mixed product can supply at most one state direction across all differences. This proves the second bound. The two disjoint stages therefore cost at least $q+m$.

This sweep minimizes these **necessary ranks**. Attainment requires an actual circuit. Neither the mandatory quadratic span nor the mixed-layer restriction follows from the semantics of preserving a future answer. Removing them, changing the private chart outside these translations, or charging input formation changes the problem.

## 3. Removing only affine duplicates

The grades $0,1,3,4,9$ form an affine basis. A unique four-bit affine function agrees with $f$ there. Subtracting it makes those five values zero. This is a free invertible affine change of current coordinates, preserving the degree-two span in both directions. Each next private coordinate changes by an affine combination of the four next public coordinates. Thus the fixed-offer spans are unchanged with the unit present. On differencing against E the affine offset cancels and the public differences remain available. Both bounds are invariant.

Each normalized translation therefore represents exactly $2^{20}$ of the $2^{40}$ functions in its chart. The five entries for $o=(6,7,12,13,15)$ are unrestricted, yielding $16^5=1,048,576$ normalized translations per chart. Different charts were counted separately.

| Chart index | Minimum $q$ | Count | Minimum $m$ | Count | Minimum sum | Count | All joint minimizers on the five free grades |
|---|---:|---:|---:|---:|---:|---:|---|
| 0 | 42 | 22 | 14 | 12 | 56 | 2 | (8,1,0,9,1), (8,1,0,9,9) |
| 1 | 42 | 22 | 14 | 12 | 56 | 2 | (8,1,0,9,1), (8,1,0,9,9) |
| 2 | 46 | 1 | 24 | 262,144 | 70 | 1 | (0,0,0,0,0) |

Chart 2 has an exact additional criterion. Write $p(v)$ for the XOR of bits 0, 2 and 3 of a four-bit value. Its mixed rank bill is 24 exactly when $p(f(7))=p(f(15))$ and $p(f(12))=0$ on the normalized translation. Else it is 25. The checker verifies this equivalence on every normalized translation. Two independent binary conditions give $2^{18}$ minimizing keys. The first two charts have identical rank histograms but distinct rank arrays.

## 4. Replaying the evidence

Run in this directory with Python 3.10 or later and a C++17 compiler supporting unsigned 128-bit integers.

~~~sh
python3 -IB sweep.py | diff -u sweep.log -
~~~

The checker compares the parent rows to the independent recursive model before use. Each 85-bit column is represented by its support mask. The C++ kernel first inserts the fixed columns of each rank and reduces the varying columns modulo that fixed span. Choosing a single translated private bit adds that bit, its products with the four public coordinates, the five corresponding next bits and its products with all earlier selected private bits to the first calculation. The second calculation adds the four differences against E. Thus depth four visits every assignment and includes every required column. The Python checker independently evaluates the original full matrices via the parent synthesis module on the first occurrence of every occupied rank pair, all state minimizers, all joint minimizers and additional controls. Affine recodings of every joint minimizer are also checked directly.

In the JSON data each rank histogram row gives $q,m$, multiplicity and first key. A key concatenates four five-bit masks from highest to lowest for private bit positions 0,1,2,3 respectively. Within a mask, low through high bits index the five free grades in the stated order. State and mixed minimizers use these keys, with the two zero-parity tests encoding the large chart-2 mixed set. Joint minimizers are also given as translations directly. The logged digest covers consecutive unsigned byte pairs $(q,m)$ in increasing key order. Counts are exact enumerations without a probability distribution.
