# Rank five

First center the raw coordinates, then remove operand constants in order by substituting the corrected earlier products in all later expressions. This can change coefficient rows. Classify the resulting zero-constant prefix. The raw means are zero throughout.

Write x for the five independent raw forms and V for the span of one and the six selected operand functions. Take τ completing V to the span of one, the raw forms and the first two products. Put Y equal to the third product. On fixing x the conditional acceptance parity p and XOR vector S satisfy

    p=ab+D, a∈τ+V, b∈Y+V, D∈V,
    Sⱼ∈V+aV+bV+pV.

Indeed in the full invertible formal chart the raw forms and first two products depend only on the six selected coordinates and one extra linear exterior reading. Impose this reading by one indicator and the third product by another. They are a+αh and b+βh in the centered exterior coordinates h. All raw coordinates have form v+Rh for v in V. The same unrestricted exterior sum as [rank four](REPORT.md) gives centered first moments zero and second and third moments in V. Expand the two indicators to obtain both equations.

Every element of V has degree at most three, so D has zero mass and zero first moments on five variables. Thus ab alone must have odd mass and zero first moments. For each allowable a,b pair project V+aV+bV onto the 27 tests including one. Call this dimension r. Adding pV adds at most seven dimensions. All raw columns have zero constant-test entry, while p in the enlarged span has entry one. Thus rank X ≤ r+6.

[verify5.py](verify5.py) checks all 128² pairs per representative. The 25 excluded cases have no feasible a,b. Fifteen have cap 17 and 34 have cap 18, agreeing with [d5.cpp](d5.cpp) which also tests D. [control5.py](control5.py) checks 400 random suffixes per representative, retaining 277 positive controls satisfying the centering conditions. All pass. [full5.py](full5.py) produces [a rank-18 witness](full5.json) with 20 inputs, full pair rank, and the first five raw inputs centered. H contains the two successive operand masks per gate, with products following raw inputs. The output adds the mask o to the final gate. Translate by mu to center the rest. Multiplying by six disjoint shifted NAND factors gives 31 ANDs at rank 18, and congruence can match the pair matrix. This extension is a written deduction. The rank-five checks are executable, separate from the rank-four Lean checks.
