# Zero permanent operands from the six original inputs

## A different six-ray algebra

The minimum of two in [Report 49](../signal49/Minimum.md) depends essentially on the **chosen six rays**. Keep the same ordered signed product K, the same detector floor 1/8 and the same initial six unit inputs, but admit other directions in their lawful closure. There is then an unbounded productive program with **no permanently held operand**. The only measured result is success versus refusal at the original wall. In particular it needs neither radius readings nor normalization. Each post-startup gate may independently multiply its would-be output by any positive factor with log to base $\sqrt2$ of absolute value at most $e=10^{-7}$ before the wall test. This is a smaller but still persistent uncertainty. The earlier two-operand lower bound holds on its six rays even at this tolerance.

Assume correct directional wiring, finite startup from the six given inputs, nonconsuming reference access including intact refusal, bounded time in attempts between birth and last use, unchanged storage until last use, and actual execution. The proof supplies an upper bound on the needed storage lifetime in attempts. It does not make a clock, a physical execution law or a sensor. This lemma establishes unbounded renewal. The return to the six historical phases requires further work.

Use null rays $N_i$ on the three original axes A, B, C. Use the three positive tangent product rays $T_{ij}$ of distinct nulls. Write
$$
 x=\log_{\sqrt2}(\sqrt8\,r)\quad(N),\qquad
 y=\log_{\sqrt2}(2r)\quad(T).
$$
Usability including the detector is $-3<x\le3$ and $-4<y\le2$. In order of positive depth the used products are
$$
 N_i N_j\to T_{ij},\qquad N_i T_{ij}\to N_i,\qquad
 T_{ij}T_{ik}\to N_i
$$
for distinct indices where indicated. Exponents add, with **an extra one in the last rule**. Add the independent gate error as well. To check the laws take unit axes. Their pair gives a positive signed triple of radius 4 and depth 2. Combining it with a participating axis gives 8 times that axis. Combining two such pairs gives 32 times the shared axis. These are [literal K tests](bootstrap.py), with each order determined in advance. They fix the laws for arbitrary positive radii by bilinearity.

For each i keep two expressions on $N_i$. Denote their exponents by $h_i,l_i$. The invariant is
$$
 -.10\le h_i\le1.97,\qquad |l_i-h_i+2|\le12e .
$$
Each generation first learns coarse bins of the three high exponents by [cap decisions alone](Walk.md). It then replaces **every** expression. No iterate needs any initial operand again.

## Resolving the same-input collision

Write a star for a binary call in postfix order. The expressions
~~~
 AC*A BC* AB* * * *
 AACBAB**C****
~~~
both give A, consuming the same multiset AAABBCC. The first has two extra ones and the second none. Here the second word is A applied to A applied to C applied to the pair consisting of B applied to AB, and C. [Enumeration](closure.py) gives four high shapes and ten low shapes in the canonical choice of input ordering before wiring each to positive depth. Two on the same leaf multiset suffice whenever both trees fit. Their log gap is two within $12e$, **regardless of the starting scales**. The two output trees must use the same number of high and low leaves on each ray. Intermediate legality needs a further test below.

This also explains why the Report 49 moving grid cannot simply be transplanted. A shift of exponents by ray potentials changes both expressions equally since their endpoint and all leaf multiplicities agree. It cannot remove their shift difference of two. This is an exact witness against a common additive gauge, independent of simulation.

## Legal preparation

For each cyclic pair of original axes and probes $P_i,Q_i$ use the positive products $B_i=K(P_i,Q_i)$, $p_i=K(P_i,B_i)$, $p'_i=K(p_i,B_i)$ in their positive orientations. The last two radii are $b=8/21$ and $b^2$. Supply uppercase letters by p and lowercase by the corresponding primed operand. Use the exact scripts
~~~
 AC*aBC*AB****
 aACBAB**C****
~~~
and rotate the roles for the other two outputs. The high radius is $1024 b^8$, the low half as large. Eight times the squared high radius lies strictly between 1 and 2. The [signed replay](bootstrap.py) checks all intermediate bounds, with rational arithmetic throughout. This is nine initial hits and 36 tree hits, with no extra supplied expressions.

Even startup admits the same errors from the first contact. Every nominal generated radius lies strictly between .14 and .90 by rational replay. The exponents of B, p and its successor carry errors of at most e, 2e and 4e. A tree uses six upper and one lower leaf, hence at most 22e including its six new errors. Squared radii move by a factor below 1.01 in either direction since $1.01^{100}>2$. The high log stays in range, and the *same* stored leaf multiplicities cancel all inherited errors in the gap. This also permits initial inward log errors at most .001 on unchanged input directions. At most 23 occurrences of those inputs unfold per tree, so total error is below .025 and $1.025^{40}>2$.

## Closing all branches

Take estimated exponents in integer thousandths $a,b,c$, clipped to $[-100,1970]$, each within .002 exponent units of the corresponding h. Write $p=3a+2b+2c+2000$. Choose the unique integer n from zero through seven with
$$
            -60 < p-2000 n\le1940 .
$$
Existence follows from $1300\le p\le15790$. Give n of the seven leaves their low values. The high tree therefore has predicted log $(p-2000n)/1000$. Replacing each leaf estimate by the corresponding real value and including all six new errors changes it by at most $7(.002+12e)+6e<.016$. Thus the high output lies strictly within the invariant. The low output is safe by the same estimate and the shared-multiset calculation.

Here is the complete finite proof of the intermediate choices. For a subtree retain its counts $(u,v,w)$ of the three symbols, shift j equal to number of tangent-tangent joins minus twice the number of low leaves, and bit t indicating a tangent output. On an integer estimate box with lower corner m and upper corner M, require
$$
   -3000-1000t < (u,v,w)\cdot m+1000j-16,\qquad
    (u,v,w)\cdot M+1000j+16\le3000-1000t .
$$
The error estimate above also holds on all subtrees. Enumerate the binary trees from the three rules, in both high and low families. Enumerate leaf choices having the **same triple of low multiplicities**. For every n whose p interval can meet the box, accept the first pair passing these tests at every proper internal node. If none, split a longest edge at the integer midpoint into disjoint boxes and retry. [The exact certificate](boxes.json) covers the $2071^3$ inputs by 156 disjoint boxes at depth at most eleven, with 333 applicable box/n entries. [The checker](closure.py) reconstructs the entire tree and verifies every inequality by integers. Use the same certificate cyclically for B and C, keeping the old stock while obtaining all six new expressions. The act selects its branch by the acquired counts, with no tie decided by the true radii.

Each generation costs another 36 hits after sensing. Keep the six old and six new expressions separately, one reusable tree stack, and a bounded amount of walk scratch. Discard all old and auxiliary values. Every output depends on seven actual preceding leaves with repetition. Unfolded leaf count grows as $7^n$ per output after n generations, proving unbounded depth, despite bounded control and stock. The directed wiring can repeat only at the level of the controller states, since amplitude and received answers still matter.
