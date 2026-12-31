# Compile once, then use one shared geometric interaction per atom

## Representation theorem

After acquisition, sort the atom columns to fix a representative F. In the public g chart write $A=F^t g=F^{-1}$. Send binary operands p,q to $a=Ap,b=Aq$ over the binary field. The exact answer is
$$p*q=F(a\odot b),\qquad C(p,q,z)=(Az)^t(a\odot b).$$
An atom permutation permutes both operand lists and cancels at synthesis. A shared elementwise implementation is therefore independent of the arbitrary column order. Repeated multiplication by p is a projection. In this chart it costs r ANDs. A unary mask alone cannot undo erasure of its zero positions. Retain the operands if future commands require them.

There is a sharp size law here. Any implementation by m separable **binary bilinear** gates followed by linear synthesis has the form $\sum_{i=1}^m u_i\ell_i(p)h_i(q)$. On the unit p=S this is the identity on q, of rank r, hence $m\ge r$. The formula attains r. Moreover in the equality case, evaluation at either unit forces the synthesis columns to be a basis U and both input row matrices to be $U^{-1}$, since every factor at the unit must be one. In U coordinates the product is coordinatewise multiplication. Its unit-coordinate vectors are precisely the intrinsic minimal nonzero idempotents, hence U is F up to permutation. **A minimal exact separable compiler has to learn the frame.** This proof assumes binary linear synthesis, no nuisance bypass or free nonlinear preprocessing. It does not lower-bound arbitrary real networks.

Any program state that supplies every subsequent product without exterior queries needs at least $\lceil\log_2 M_r\rceil$ bits in the worst case for fixed-width storage. Distinct frames have different products by the atoms argument. The sorted frame uses $r^2$ bits in normalized coordinates. Thus acquisition and program storage are both quadratic up to constants. In contrast a fully arbitrary calibrated tensor has $\binom{r-1}{3}$ unknown bits. Dense chart conversion costs $O(r^2)$ binary operations in each direction. Keeping a sequence of coordinatewise commands in the learned chart costs $O(r)$ per command after conversion. Supplied dense transitions can still be quadratic. There is no claim that arbitrary dynamics become linear time.

## A trainable overcomplete carrier

At one atom lift its two bits to signs $u=2a_i-1,v=2b_i-1$. Use two independent real 2×2 maps on $(u,1)^t$ and $(v,1)^t$. At initialization the effective vectors $(u,1),(-2v,1)$ have wedge $u+2v$. The opposite roll gives the negative wedge. The two-channel unmodified CAN full shift-one class also emits two directed SiLU products, followed by its existing two-output affine readout. The nominal scalar on **each** output is
$$h=(u+2v)/3\in\{-1,-1/3,1/3,1\}.$$
Nearest-level decoding recovers the little-endian integer $a_i+2b_i$. The AND is one exactly at label three. The wedge here is an affine four-letter encoding. It is not a binary trilinear operation.

For acquired signs let $A'(u,1)=(a,c), B'(v,1)=(d,e)$ denote the independent learned site projections. For each output with weights w and bias t test
$$\left|(w_1-w_2)(ae-cd)+t-h\right|+|w_3ae|+|w_4cd|\le1/12.$$
Since $|\operatorname{SiLU}(x)|\le|x|$, the true output is within 1/12 of h. All eight checks use exact rationals for the archived IEEE binary64 parameters. The guard is sufficient. It treats the real evaluation of those weights, excluding implementation roundoff. Given any one surviving output per site and additional absolute noise strictly below 1/4 on it, the total deviation is strictly below 1/3. Recover both original signs at every site even when the surviving channel varies with the site. The same proof permits coordinatewise restoration and fresh encoding after every step, provided the guard continues to hold. In particular the reversible update $(a,b)\mapsto(a,a+b)$ undoes itself. Any finite supplied continuation on the recovered operands can now be computed, paying its own cost.

This margin is within a sharp alphabet limit. If a retained scalar is constrained to [-1,1] and **either** output alone must convey all four inputs, sort its four values. Some pair has gap at most 2/3. A disturbance of 1/3 admits an identical midpoint. The two nominal copies attain every strictly smaller radius. The trained guarantee is 1/4. The training guard itself allows output values slightly outside [-1,1], so the bounded-range optimum concerns the nominal construction.

## Controlled CPU run

[Source](train.py) · [Weights](weights.json) · [Receipt](cpu.txt) · [Exact guard](guard.py)

Shared weights over r sites. Each implementation has 18 parameters, 16 dense MACs, six products outside the linear maps, two subtractions, two activations and two bias additions per site. The counts exclude chart conversion, bit packing and host decoding. All use the **unedited** CAN reference implementation at [47bda79f](https://github.com/ParaMind2025/CAN/tree/47bda79f15f93918c8c78da85c84345e72107560). The baseline and recoding are fixed controls.

| Setting | Both outputs, distinct letters | Either one alone | Scope |
|---|---:|---:|---|
| Identity projections, directed activations read separately | 4 | 2 | Operands recoverable only together |
| Same projections, readout recoded | 4 | 4 | Exact nominal alphabet |
| Independent wedge construction, before and after guarded training | 4 | 4 | Uniform post-training erasure and perturbation certificate |

The second control works because $f(1)-f(-1)=1$ for SiLU f. Subtract the common offset and linearly combine the two directed values with weights 2/3 and 4/3. No superiority over a task-specific CAN readout is implied.

The training fixture uses the entire four-letter alphabet, no generalization split. Initialize the wedge readout at 0.31 per copy. Train all four parameter tensors with 60 full-batch SGD proposals at rate 0.025 toward $(0.975h+0.012uv,0.972h-0.012uv)$. All proposals passed, every tensor moved. MSE fell from 0.0011965 to 0.000144091. The final rational upper bound on absolute deviation is below 0.035462. On the native frame, [the CPU run](cpu.txt) checks every one of the 4,096 ambient operand pairs with alternating channel erasures and ±0.24 noise, verifies both inputs, meet and reversible update. Substituting the reference basis changes 2,688 of 4,096 meets. No regularizer on the output letters can repair a wrong source basis. For repeated Boolean products the direct AND kernel is simpler. The neural construction supplies a verified interface to a trainable representation.
