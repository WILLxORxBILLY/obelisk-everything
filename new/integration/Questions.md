# When can every single question look fair?

Use [the simultaneous theorem](Kernel.md) on one fixed total profile action. Fix a reference lift W₀. Allow targets representing **all** points of a t-dimensional subspace X of P and arbitrary linear output readings on K = L(H), dimension k. Use a fixed representative for each input and subtract the known W₀ answer. A question now reads
$$
b_{x,a}(D)=a(Dx),\qquad D\in\operatorname{Hom}(X,K),\quad x\in X,\ a\in K^*.
$$
Every D occurs. One case here is a lift as distinguished by this interface. The question concerns evaluating the same transformation on a chosen input, with a chosen linear reading of the firing sum. Simultaneous requests use the same D. This is an answer table, with no assumption about cloning a moving target. Nothing has supplied an actual distribution on histories.

## Three different exact costs

1. Predicting all these answers requires **tk bits** by the kernel theorem. Coordinate tests suffice. In the worst case fewer than tk binary replies cannot identify D, even adaptively.
2. Certifying equality with **one** specified D against all others by r output bits and g shared binary products, with affine processing free, requires and suffices that **r+g ≥ tk**, for r ≥ 1. This is the new open lane's [Price.price](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fc7b1435bfdb625b261a12d2be8738172125aba8/new/open-exploration-20261228/invariant/Price.lean) specialized to this library. Its linear separation width is tk because every nontrivial kernel contains a competitor difference. Alternatively fix one input of each product to its reference value, in order. Each such restriction costs at most one affine equation and leaves previous gates affine on the slice. Fix the r remaining outputs. Only the reference can survive, proving the lower bound. Group coordinate match bits into at most r blocks and AND within blocks for equality. This is a recognition problem. The original irreversibility test would fail on unrestricted seed words since reversing the word is always possible.
3. Determining an arbitrary probability law on D from all joint laws of at most j questions requires and suffices that **j ≥ min(t,k)**. Even all one-question marginals on all possible targets can miss a dependence. In fact the lower bound survives observing the entire output on each of j inputs.

## Proof of the third cost and the compression ranks

Choose coordinates on X and K. The sign of a bit is the character
$$
\chi_M(D)=(-1)^{\sum M_{il}D_{il}},\qquad M=a x^\top.
$$
Multiplication adds indices. Products of at most j such signs give exactly the indices of binary matrix rank at most j. One inclusion is subadditivity. For the other, expand a matrix by a basis of its column space. Joint probabilities give these expectations, and conversely joint indicators expand as products of factors (1 ± χ)/2. Adaptive choices add nothing at fixed depth since each branch is such an event. A full output at an input merely allows every a at that same input.

Distinct characters are orthogonal for counting measure by pairing matrices differing in one coordinate where the indices differ. They form a basis. This calculation uses counting measure to invert a finite table, without assigning that measure to the experiment. Thus full rank coverage suffices. For necessity take a matrix N of rank greater than j and use the strictly positive law
$$
p_\epsilon(D)=2^{-tk}(1+\epsilon\chi_N(D)),\qquad 0<|\epsilon|<1.
$$
Every tested expectation matches uniformity, while the expectation at N is ε. Even for full-output requests on j targets any product has row space contained in their span. Hence these laws agree on those joint distributions as well. Uniformity is the unique entropy maximum on this finite set by strict concavity. Whenever j is too small, agreement with that maximum on all the specified marginals fails to certify it globally. For t or k zero the single case needs no tests.

**Connection to the December 21 defect.** Supply any full-support law on this fibre. Take real square-integrable functions, P₀ projection to constants, and T multiplication by one answer sign. The archived defect P₀ − (P₀TP₀)² on constants equals 1 − (Eχ)². A single such defect has rank at most one. For the *joint* comparison with every product through order j, take the Gram matrix of their residuals (I−P₀)χ. Its exact real rank is
$$
\sum_{i=1}^{\min(j,t,k)}
\prod_{b=0}^{i-1} \frac{(2^k-2^b)(2^t-2^b)}{2^i-2^b}.
$$
Indeed the products span the indicated distinct characters and the constant. Full support preserves their independence as functions. Centering loses precisely the constant. To count rank i matrices, multiply a full column rank k by i matrix by a full row rank i by t matrix. The ordered independent column and row choices give the numerator. Every factorization differs exactly by a basis change in the middle space, giving the denominator. This is the dimension needed beyond constants to contain these signed functions with their actual inner products. It is neither a bit count nor the sum of separate scalar defects. A common invariant carrier for unlimited sign multiplication containing the constant must eventually contain all 2^(tk) functions by dimension. With support deleted, the rank calculation must instead use the restricted functions.

## Small exact witness

[Matrix.obl](Matrix.obl) uses a star with centre B, leaves A,C,D. The radical has basis A+C,A+D and both translations preserve S by the equal-row fibres, so H=R. On initial AB and A the input coordinates B(−,A), B(−,A+B) give 10 and 01 respectively. Here AB denotes the positive sum. The four chronological words AC, AD, BACB and BADB implement the four elementary maps (the last two conjugate by B). Choose or omit each once. All sixteen words act identically on profiles. The recorded parities of fired C and D on those two inputs give the four independent entries. On B the two columns XOR, on zero both vanish. Reading A gives the sum of C and D. Thus the nine nonzero single-question characters are directly present.

The diagonal sum C0 XOR D1 has rank two as an index. Each of the nine questions individually fails to recover it. Keep weights 2 everywhere or replace them by 3 at even diagonal sum and 1 at odd, with total 32. Every single test stays balanced. The probability of an even diagonal sum changes from 1/2 to 3/4. Joint residual ranks are 9 and then 15. The lossless binary record costs four bits and a one-bit equality flag costs three products. The diagonal XOR itself is free **after** two answers are available. [Enumeration](census.py) checks these claims about weights and character counts separately from the native coverage tests.

## Restricting experiments

If only x in a subset E of X are allowed (still allowing all a), replace rank of M by the minimum size of a subset of E spanning its row space, or infinity if none. Indeed collect the coefficients of those spanning rows into columns a, and conversely any sum uses just those x. For E a basis and k=1 the all-ones character costs t requests despite rank one. If the available output probes are also restricted, use shortest sum of allowed outer products. With a single permitted pair the visible information can stay one bit forever. This separates spanning by a menu, joint observation order, and cost of physically acquiring a reading.
