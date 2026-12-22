# Why equal setting probabilities cost 170

Suppose every chosen triple is active for one fixed form, and we choose a setting uniformly and then one of its three words uniformly. Uniform output on 255 points forces constant positive degree k. Counting incidences gives 3N = 255k. Degree one would partition all points into 85 active lines, impossible by [parity](README.md). Hence N ≥ 170.

A second copy of the [90-setting construction](Weighted.md) with half-weights cleared would give 170 **draws**. It repeats 80 lines. To attain the lower bound with 170 **different** lines we use a second extension at each stage.

Begin in four binary dimensions with the ten half-weight lines, now taken once each. Every nonzero point has degree two. Let W be the current space and fix an inactive partition of its nonzero points. Rotate every triple by f and fix 0. Thus x+f(x) = f²(x). On one plane H of that partition (including zero), choose a nonzero a in H. Set

    g(x) = f(x)+a    on H
    g(x) = f²(x)     elsewhere.

Both g and x ↦ x+g(x) are permutations. On H these are translations of f and f². On every other triple they are f² and f. Also g and f disagree everywhere, and both pair to zero against x.

Adjoin a new orthogonal binary plane with B(u,v)=1. For h=f and h=g and each x in W add the line

    (x,u),  (h(x),v),  (x+h(x),u+v).

Each h covers all new points once because all three coordinate maps are bijections. Each new line is active. Its u-coordinate point identifies x and its v-coordinate point distinguishes the two choices. All are new and distinct. The counts are 10, 42, 170 as dimension rises from four to six to eight.

The [generator](../uniform.py) supplies the [170 triples](uniform.json). [Uniform.lean](../input/Spread/Uniform.lean) proves the lower bound and [Designs.lean](../input/Spread/Designs.lean) checks the complete witness and proves the exact minimum. This is the stated finite incidence problem. No sampling device is assumed to obey these constraints without further evidence.
