# A learned proposal with a proof obligation

A proposed frame is cheap to obtain if a model has already inferred one. It is not a proof. There are three interfaces.

1. **Unrestricted calibrated scalar source.** Freeze the learned frame before new queries. Its complete equality certificate requires all $\binom{r-1}{3}$ independent coefficient constraints. A held-out triple test has the explicit one-sided bound in [Sharp](Sharp.md). Optimizing against the validation triples invalidates the fixed-proposal argument.
2. **Bounded physical or compiled sum.** A checker can verify an actual computation graph with at most r+t shared binary linear factors, each used on all three legs of one product, and XOR as the only combining operation. The same allowance applies to independently counted physical lanes after [receipt verification](Receipt.md). Use the deterministic balanced verifier in [Compiler](Compiler.md). It accepts precisely equality to the proposed frame. On failure discard that proposal and run discovery if the goal is to decide existence. An unrestricted float layer followed by thresholding need not be trilinear, much less a bounded sum of cubes.
3. **Deployed carrier.** Install the certified F only. In atom coordinates $a=F^t p,b=F^t q$, the product is $F(a\odot b)$. With no exterior query, preserving the pair on each atom supports every future command on the two inputs. Discarding the pair and keeping only AND loses reversible continuation. The recovered chart is physically meaningful only to the extent of the separate evidence connecting its calls to the installed population.

## A precise single-layer limit

If a proposed compiler exposes $m$ separable **binary bilinear** gates, linear input rows and linear synthesis U, evaluating at the unit must realize identity. This forces $m\ge r$. At equality U is invertible, all unit multipliers are one and both row matrices must equal $U^{-1}$. Coordinate multiplication then makes its columns the intrinsic atoms. This is the result of [05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f48a454d78be135d4ee97a03005bf77e42b0e82/new/correspondences/05/Module.md). The new compiler can test a proposed chart against the separate source even when that **source** uses surplus gates.

## Executed composition

The CAN replay reuses the unedited upstream operator and the trained-site experiment from 05, now driven by the frame actually accepted through the current native checks. It tests a learned carrier, not a data-driven frame estimator. For signs u,v of two bits the nominal code is $(u+2v)/3$ with spacing 2/3. Two independent learned two-dimensional input maps give $(a,c)$ and $(d,e)$. The actual full shift-one CAN site has wedges $ae-cd,cd-ae$ and directed activations SiLU(ae), SiLU(cd). On each readout w with bias t, check
$$|(w_1-w_2)(ae-cd)+t-(u+2v)/3|+|w_3ae|+|w_4cd|\le1/12.$$
The bound follows from $|\mathrm{SiLU}(x)|\le|x|$. With either one output erased and absolute additional noise strictly below 1/4 on the survivor, nearest-level decoding recovers both inputs. [guard.py](guard.py) uses exact rationals at stored binary64 weights, for real evaluation. It does not bound floating-point rounding.

The fixed 18-parameter experiment reran 60 guarded SGD steps. The maximum deviation bound was below 0.035462. On frame 75 all 4,096 ambient pairs passed after local output deletion and ±0.24 injected noise. Using the identity chart changed 2,688 meets despite intact letter recovery. The simple directed readout loses one letter bit on deletion, while the recoded CAN baseline also preserves all four letters. The experiment proves neither a generalization advantage nor an end-to-end speedup. [Measured receipt](cpu.txt)

If weight drift or stochastic corruption invalidates a certified letter, the exact scalar proof must not be applied to it without a separate reconstruction contract. Checkpoint 05's noisy frame acquisition presupposes the valid class. This checkpoint removes that promise under a bounded source, but does not claim the same corruption budget for invalid sources.
