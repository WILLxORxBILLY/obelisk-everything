# Free additional bits change the nonlinear game to 26

This appendix concerns only the [abstract price-eight game](../reuse-capacity/README.md). Permit arbitrarily many free independent dummy bits together with **arbitrary permutations of the enlarged cube**. Its exact minimum worst budget is **26**. The earlier affine dummy argument still gives 34 for affine policies with free independent bits and the earlier port construction attains it.

Use density $k/2^n$. Dummy insertion preserves it. For nonnegative b define the following upper bounds on feasible density, taking $u_b=0$ at negative budgets.

$$v_b=\min(1,\max(1/2,4u_{b-14}/3,8u_{b-10}/7,u_{b-1},4u_{b-8}/3)),$$

$$u_b=\max(v_b,(v_b+\min(1,4u_{b-6}/3))/2).$$

The first bounds S and the second bounds A. Prove by induction on remaining finite tree height. A question averages its two conditional densities, each bounded by one. A purchase multiplies density by 3/4 or 7/8. Both secondary arms are bounded by v, including a preferred purchase at eight. For primary questions take the average of the secondary and discounted caps. Free questions and padding preserve the bounds. These are upper bounds even when the supremum cannot be attained.

From a full cube choose the undesignated half on every discounted question. Both halves stay full until a fresh issue, which is mandatory on a finite successful path. At 25 or less a first P leaves at most eleven with density 3/4, but $u_{11}=2/3$. A first T leaves at most fifteen with density 7/8, but $u_{15}=31/36$. This excludes 25.

For the converse supply seven dummy bits at the start and buy T. This leaves 896 words in dimension ten. The exact finite [recursion](../reuse-capacity/capacity.py) gives $A(10,16)=897$. Its constructive split proof supplies the policy with no further dummies. [tests.py](tests.py) checks both recursions and the budget sequence 34,30,30,28,28,27,27,26 for zero through seven initial extra bits without further free insertions. The nonlinear relabellings and the automatic terminal grant are game resources. There is no 26-call physical circuit asserted here.
