# Equal encoder budgets and separate decoder costs

[CPU transcript](cpu.txt) · [Experiment](experiment.py) · [Stored weights](trained.json) · [Exact guard](guard.py)

## What was compared

All encoders use two separate bias-free 6×6 input projections, six oriented wedges, six activated products, and a dense 12→6 readout including bias. This is 150 parameters, 144 dense multiply-accumulates, 18 scalar multiplications, six differences, six SiLU calls and six bias additions per site. This accounting excludes data movement and treats dense weights identically even if initialized sparse. CAN is the pinned unmodified PyTorch class in full absolute shift-one mode. On row i it uses j=i−1 mod 6, computing $a_i b_j-b_i a_j$ and SiLU of $a_i b_j$. The selector uses the five-edge star of the continuation compiler plus edge (1,2) for equal width and uses activated diagonals. The two-triple grouped baseline on the old control is an equation-level reconstruction. Inputs, initialization and calibration matter throughout.

First replay the 03 fixed-anchor control with **six** signed coordinates at scales 1, 1/8, 8. Identity roll and two groups distinguish 4 and 8 of 64 full states. The star and CAN with the anchor broadcast and a task-specific activated readout each distinguish **64/64**. All are exact fibre capacities on this fixture. The sign decoders attain them and the cyclic next-arm and inverse tests are repeated. No benchmark improvement follows.

Now use a different declared task. The live anchor is $e_0$ and the context is $(0,z)$ with **five** continuous coordinates, specialized to ±1 for the five adjusted frame bits. The code reconstructs each of the 32 atom frames, simulates the corrected echo with an injected false third reply, recovers its frame and supplies the associated signs. Acceptance and the five-bit label are computed before the layer. All 32 sign tuples are used. Replacing that evidence by the same fixed code gives one record for every architecture. An ambient-only equal record or a fixed copy cannot classify more than 1/32 under this prior, by constancy. This is a control with stipulated equal inputs, without claiming equality of every possible ancillary bank observation.

| At initialization | Full labels | Worst after deleting one output |
|---|---:|---:|
| Task-projected CAN, one directed activation per coordinate | 32 | 16 |
| Same CAN recoded in its existing output projection | 32 | 32 |
| Star with simplex readout | 32 | 32 |
| CAN with cyclic difference inversion in its context projection | 32 | 32 |

The second baseline transmits S times the five activated coordinates using the simplex S of Learned §2. Every five rows invert. On ±1 the signs of SiLU suffice. For unrestricted real coordinates SiLU has a negative fold, so that baseline alone cannot certify arbitrary continuous recovery. For example with $r=1+\sqrt2$, $\mathrm{SiLU}(-\log r)=\mathrm{SiLU}(-2\log r)$ since $r^2+1=2(1+r)$. The third model uses S on the five star wedges. The fourth broadcasts the anchor and places $(\mathrm{roll}-I)^\dagger S$ in the context projection. The cycle difference maps onto the zero-sum space, so the raw wedges already equal Sz. This uses the existing linear maps. It neither adds a skip path nor edits CAN.

## Training and inversion

After that comparison, initialize the activated readout block of each of the last two models at 0.001 I. Optimize all parameter tensors independently by 80 full-batch SGD steps at rate 0.07 on the same 256 uniform samples in $[-2,2]^5$. The synthetic regression target is
$$S(z+0.015\,\mathrm{roll}(z)+0.003\,\mathrm{SiLU}(z))+0.012\mathbf1.$$
Evaluate MSE on the same 128 held-out points in $[-3,3]^5$. Seed 231, float64 CPU, one thread. Every initial and proposed parameter state passed the rational certificate, no rejected steps. Each parameter tensor moved. Some entries, e.g. unused anchor columns, have zero gradient. This is deliberately a local training test around a usable design. The two positive controls on binary signs are fixed, with no optimizer comparison to the trained continuous models.

| Model | Initial MSE | Final MSE | Minimum surviving linear singular value | Residual upper bound | Max error with noise |
|---|---:|---:|---:|---:|---:|
| Star | 0.000819 | 0.00000724 | 0.4458 | 0.000000032 | 0.44514 |
| CAN cycle | 0.000823 | 0.00000469 | 0.4460 | 0.04046 | 0.43716 |

The numerical errors use sixteen iterations, 160 sign rows (32 frames × five rotations, intentionally repeated states), 128 continuous points, all six deletion masks and one random direction per row and mask at Euclidean norm 0.2. All decoded signs were correct. Maximum observed clean error for either model was below $4.1\cdot10^{-15}$. The [proof](Learned.md) covers every noise direction in the ball in real arithmetic. A zeroed context projection fails the guard. An unannounced reflection of coordinate five agrees on four independent pilots yet collides all 32 opposite-calibration pairs. One cyclic pilot orbit spans the required five directions.

**Cost beyond encoding.** The repeat baseline uses signs only on complete outputs. The recoded sign baseline uses a precomputed 5×5 inverse and five signs. Both continuous models use the same decoder budget, storing one 5×5 inverse per deletion mask or factoring on demand. Per iteration the dense products C, retained V, and L cost 30+30+25 MACs and six SiLU calls plus subtraction. Sixteen iterations cost 1360 MACs and 96 activations, outside the encoder. Guard checks also cost computation during training. Binary comparison calls, branching, source receipts and any hardware routing are separately priced in Source.md. There is no latency, energy, benchmark or end-to-end cost advantage claim.
