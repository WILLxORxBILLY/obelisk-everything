# Core CXXXV — F08: five saved bits for three paid products

Extending [Core CXXXIV](https://github.com/WILLxORxBILLY/obelisk-everything/tree/2f0f8641001003ae58b26c0e0fa88b01b550afa4/new/joint-acquisition-frontier/core-concordance-v1/core-cxxxiv-f08-three-gate-search), the original F08 general degree converse is now attained for saving FIVE bits as well. This answers a next-width problem in the original [Gate costs companion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/gates.md), beyond its independent five-coordinate blocks.

For a=b=8, encode the union of the two eight-dimensional coordinate spaces (511 distinct inputs) in eleven bits using exactly three ANDs. This is the first case in this work achieving the universal saving bound s≤2k−1 at k=3, after the archived two-gate case k=2. Padding extends the exact three-gate result to all a,b≥8 for m=a+b−5.

## Explicit witness

Write all expressions over F2 and retain eight free outputs u_i+v_i. The three remaining outputs use:

    g1=(u1+u2+u3+u5+u6+v2+v4+v7+v8)(u3+u6+v2+v4+v5+v6+v7+v8)
    g2=(u2+u4+u6+u8+v1+v4+v5+v6+v7+v8+g1)(u1+u2+u6+u7+v5+v8+g1)
    g3=(u2+u5+u6+u7+u8+v1+v5+v6+1+g2)(u7+v4+1+g1+g2)
    f1=g1+u1+u4+u5+u7+u8
    f2=g2+u1+u4+u7+u8
    f3=g3+u2+u5+u6+u8

Eight free addresses guarantee individual-side injectivity. Cross pairs with unequal addresses cannot collide. The remaining 256 comparisons are exhaustively certified by replay.py: exactly one collision (the shared origin). All 511 domain records therefore have distinct eleven-bit images. The equal-address collision indicator is precisely the degree-eight origin indicator. The original unrestricted degree converse (CXXXIV) gives k≥ceil((5+1)/2)=3; hence the circuit is globally AND-optimal. It has nonlinear depth three; minimum depth at the optimum size is not established.

## A sharper general structural constraint

In any circuit with k paid ANDs, remove gates unused by the outputs, and let t be the number of terminal paid gates, whose results are not used by any other paid gate. In the cross-collision polynomial every terminal output initially appears only through the difference of the two evaluations; reduce those difference variables to square-free before substituting. They increase total degree at most t. Reduce each remaining gate's two copies separately, eliminating backwards, costing at most 2(k−t). Thus

    saving s ≤ 2k−t.

In particular, the extremal bound s=2k−1 forces a unique terminal paid gate, and all paid gates must feed that terminal in the paid-gate dependence graph. At depth two a unique terminal can duplicate at most two of the earlier gate differences in any product monomial: substitution of the terminal difference introduces at most two individual copies of earlier gates on one side, while all earlier differences start square-free. Remaining substitutions cost at most one for each copy introduced; hence in this depth-two, unique-terminal case s≤k+2. For k≥4, attaining 2k−1 necessarily needs depth at least three. This argument does not exclude a depth-two three-gate solution.

## Composition and resource interpretation

The collision score used here is exact on the eight shared addresses. It searches signed comparisons and nonlinear repairs together, no free decoder information. At seed 8731, restart 21, iteration 47065 the exact collision score reaches zero. The search is heuristic discovery, not a bound on uniform synthesis runtime. The independent exhaustive proof is deterministic, and the lower bound uses no search.

Independent disjoint blocks compose by concatenating outputs, provided the whole allowed input belongs to one common side. Using q copies of this new gadget on b≥8q common coordinates saves 5q bits with 3q ANDs in depth at most three. Compared with the old five-coordinate 3-bit-saving/two-gate gadget, the achievable savings per paid gate increases from 3/2 to 5/3. This is an upper bound for repeated blocks, not an optimal all-size result; the general lower bound remains ceil((s+1)/2).

CXXXIV is the special minimum-width asymmetric case; CXXXV attains the full generic degree ceiling for three gates rather than simply optimizes a single flag. The finite result is genuinely about an executable Boolean map at a fixed resource tariff. Native .obl/Rust execution and physical gate compilation are separate obligations; no new Lean or physical run claimed. Standard model prior art: [Find and Boyar](https://arxiv.org/abs/1407.6169). No external mathematical priority claim is made. A stronger open objective is realizing 2k−1 saving for arbitrary k with growing comparison menus.
