# Core concordance XXXV — shared binary carry products and a clean three-turn native AND write

2027-01-02. Continue [XXXIV](MOD-FOUR-CARRY-NONLINEAR-COMPILER.md). Its exact per-chart one-layer shared product counts total 142 in each chart. We now (i) compile a common-input shared product layer across the two actual charts, with substantially reduced exact bounds, and (ii) derive an actual native initialized-output product write on the original eight residents, with clean input return and dictionary-level verification.

## 1. Joint product-layer complexity

The two chart hyperbolic low coordinates c=B^Ta,b are known distinct binary transforms of the same original input. Pull each chart's quadratic output forms and synthesized product masks back to common original low inputs. The high-coordinate linear transforms and the gauge correction R remain separately linear. The problem is the least number of decomposable alternating forms spanning both chart output families W under one-layer linear form products. No additional nonlinear stages, physical concurrency or free shared device assumed.

For each axis the explicit independent chart programs supply an upper bound. Combine their pulled-back products and discard wedge-dependent products via exact GF2 elimination (diagonal corrections remain linear). This keeps the entire joint output span. Let P be the span of the two pulled-back comparison covectors L_E,L_U. Project Λ²V to Λ²(V/P). Differences within either output family vanish, so projected target W has dimension k≤2. In the actual 16 cases k=2. Let the projected two independent forms have half-ranks r1,r2 and their sum r3. Any span of decomposable generators containing the projected target can be based on projected decomposables. There are at least max(r1,r2,r3,ceil((r1+r2+r3)/2)) such generators: express the two forms in that basis; each basis generator contributes to at most two of the three forms, and rank/2 is bounded by product count. In addition, dim W−k independent kernel differences must be covered before projection. Therefore

    joint product cost ≥ dim W − 2 + max(r1,r2,r3,ceil((r1+r2+r3)/2),2).

This is a lower bound in the one-layer model, independent of the chosen lift's linear part.

| axis | dim W | joint lower | constructed upper | separate chart sum |
|---:|---:|---:|---:|---:|
|1|14|16|17|18|
|2|6|6|6|8|
|3|18|21|21|24|
|4|20|24|26|27|
|5|8|9|10|14|
|6|14|16|17|17|
|7|16|19|20|21|
|8|10|11|11|11|
|9|12|15|16|26|
|10|12|14|15|15|
|11|10|11|11|11|
|12|15|18|20|21|
|13|14|16|17|17|
|14|11|13|14|20|
|15|14|16|17|17|
|16|14|16|17|17|

Four axis minima (2,3,8,11) are exact. The sum of the 16 per-axis minima lies in [241,255], versus 284 separate products. This is a concrete joint reduction; the remaining 14-unit aggregate uncertainty is explicitly open, not called a proved optimum. A deterministic seeded exploration of alternate optimal chart decompositions did not further reduce the upper bound. All 16 constructive masks are in the receipt, and their spans are independently verified to contain both output families. The upper bound is an achieved shared algebraic layer, not a physical gate count or an optimal multi-turn circuit.

## 2. Original-eight native product write from actually admitted F18 comparisons

For the original E/U comparison tables, number the original basis grades 1,2,4,8,16,32,64,128. Derive the two setup grades by positive native production:

    b0 = produce(64,128)=192,
    r0 = produce(16,32)=48.

Both productions are lawful hits in both charts. Encode the first input bit by actor a_0=1 or a_1=2; encode the second by resident b_0=192 or b_1=8. Output resident initially r0=48. All five grades are distinct; the input encoding and setup are explicitly supplied commitments. The actual binary cross comparison has the AND table in both charts:

    B(a0,b0)=B(a0,b1)=B(a1,b0)=0, B(a1,b1)=1.

Moreover B(r0,b0)=B(r0,b1)=0 and B(r0,a1)=1. Execute three actual native grade turn attempts:

    c = turn(a_p,b_q)
    r = turn(c,r0)
    restored = turn(a_p,c)

Exact output across both charts:

|p|q|initial actor|initial resident|c|native output r|restored resident|effective hits|
|---:|---:|---:|---:|---:|---:|---:|---:|
|0|0|1|192|192|48|192|0|
|0|1|1|8|8|48|8|0|
|1|0|2|192|192|48|192|0|
|1|1|2|8|10|58|8|3|

Thus a native grade output encodes pq, with no classical branch flag or externally selected case during the three-turn computation. The two input slots return exactly and there is no leftover changed intermediary. The output rises from 48 to 58 only in the joint positive case; B(2,r) is its complemented Boolean read (1,1,1,0). The output can be taken as a fresh result register for the restricted one-layer carry computation. The three-turn sequence is an involution as a complete slot transformation, since the first and last turns match around an involutive middle. It uncomputes the initialized output when repeated on the supported computed states, with neither operand lost.

This is **not** a general Toffoli on an arbitrary initial output bit: for example with preloaded grade58 and input (0,1), the middle comparison need not be silent. It is a native initialized-output AND gadget and an exact inverse on its supported subspace. Do not confuse it with the prior observer's 13-turn full prepared-interface AND, which has other encoding and cleanup requirements. The present calculation uses prepared input grade slots, separately supplied setup grades and a fixed fresh output. In the actual signed version, phase/reference needs independent verification beyond this grade-level proof.

All zero or one setup-production possibilities in the five-distinct-grade structure were examined: the eight possible shared positive pairs supply the only additional grade, and 127,680 candidate assignments fail the exact comparison requirement. Therefore two setup productions are necessary and sufficient for **this specified direct two-input comparison/read structure** on the original eight. This does not assert global minimum for arbitrary coding, different topology, external prepared grades or signed physical implementation.

## 3. Actual dictionary evaluation of the native statements

Two .obl fixtures explicitly declare the original B_E and B_U tables, execute those two productions and all three turns on the four cases, use actual comparison on the resulting grade, and verify cover, force, derive, independent-input failures and every restored comparison. The archived dictionary statement evaluator (same exact source SHA recorded in XXX) passed all 26 judgments and rejected all 26 inverted controls, zero skips. The truth table is derived from the original native operations, not supplied as its own transition table. Scope: dictionary evaluator, not the Rust runtime; the new canonical owner separately has native small-bank replay capability and can run these two files on the archived stand-in.

The all-size carry theorem in XXXIV uses products of binary linear forms. The gadget provides a common grade-level product write for an already encoded pair of such bits. To compose end to end, derive the conversion between the linear form values and these two native grade slots, cleanly combine multiple returned outputs into the binary high register, then compare exact signed/coherent continuation and physical authentication. This is now a finite, explicit interface gap rather than assuming a generic AND gate. For physical coherent comparisons see [Papers 25](https://github.com/WILLxORxBILLY/obelisk-everything/tree/9eca16ac13b479956596329833822e3af921158d/new/correspondences/25), which separately proves a six-contact successful heralding threshold; its implementation commitments are not granted by this native grade proof.

Source and replay: core35-joint.py, core35-optimize.py and joint-receipt.json reconstruct the common low-input products and rank intervals. core36-native-and.py and two fixture files reproduce the original-eight gadget and exhaustive setup search. No physical, unrestricted complexity or native Rust execution claim. The report is published additively for current canonical intake.
