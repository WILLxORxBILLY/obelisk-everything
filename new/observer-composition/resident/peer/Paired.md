# 01 · Testing who returns on the line

Follow [FOCUS, Check What to Pursue Next](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/FOCUS.md). The question here is what can safely be left for a later call. First establish **which return operation** can be tested without reading a hidden frame. All arithmetic in this chapter is binary.

### The admitted experiment

Use [Dynamics, Action §§1–3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80/new/elementary-action/Action.md). The public separated space has an invertible alternating pairing $B$. On $r$ lanes a common signal $y$ meets one actual first actor $v_i$ on lane $i$. These columns form an unknown basis $F$. The aggregate $L=FF^t B$ is known **for these same first encounters**. We are given the signal returned after the turn sequence
$$
               T_{v_i},\quad T_x,\quad T_{w_i},
       \qquad T_v y=y+B(v,y)v .
$$
The response $R(x,y)$ is the XOR of final differences from $y$ across the lanes. The last actor $w_i$ is arbitrary and fixed on that line. It may be a wrong resident, a repeated actor or zero for bypass. No assumption of invertibility or preservation of charge by the *assignment* $i\mapsto w_i$ is needed. Each turn acts on the actual continuing signal, with no splice or additional modification. The reader gets the true aggregate at the specified cut. The same wiring must apply to calibration and use. These premises define the fault class. They do not follow from writing three turns in a model.

[Origin 44](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c9462f7e/new/relational-origin/REPORT-44.md) tests reciprocal transfer and individual omissions in a rank-minimal two-bank circuit. Here the problem is different. We give no single-lane omission access. A public middle actor and its zero control modulate every lane simultaneously. [Observer 39](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abd3a7d3/new/observer-composition/REPORT-39.md) and [Blueprint 16](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ebb042b/new/blueprint-aperture/ACCESS.md) explain why actual coupling, a working return path and continued issuance must be checked in the installation.

### Theorem 18.1 · An exact anonymous calibration

Compute $S=\operatorname{diag}(LB^{-1})=F\mathbf1$ and $t=L^{-1}S$. Thus $B(v_i,t)=1$ on every first lane. Put $a_i=B(w_i,t)w_i$, forming the columns of $A$. For any public direction $z$ take $y=T_t L^{-1}z$. Then
$$
  \boxed{D z=R(t,y)+R(0,y)+B(S,y)t+z=(A+F)F^{-1}z.}
$$
In particular $D=0$ iff $w_i=v_i$ on **every** lane.

To prove this, set $b_i=B(v_i,y)$ and $c=B(t,y)$. Immediately before the last turn the two paths differ by $(b_i+c)t$. The return turn is linear, so their final difference is $(b_i+c)(t+a_i)$. On summation, $r$ is even and $\sum b_i=B(S,y)$. The coefficient vector $b+c\mathbf1$ is $F^t B T_t y=F^{-1}z$. This explains the compensating transvection in the launch. In general $B(t,y)$ is **not** the parity of $b$. Finally $a_i=v_i$ forces a nonzero return acting by that exact profile. No decomposition of the observed $L$ was used to prepare the trials.

**Sharp panel sizes.** Count one paired observation as the corrected difference of two executions at one launch. For unrestricted fixed return profiles the exact worst-case prices, even adaptively, are

| Returned per pair | Number of pairs |
|---|---:|
| Whole difference vector | $r$ |
| One specified linear bit | $r(r-1)$ |

For the lower bound restrict to $w_i=v_i+u_i$ with arbitrary $u_i\in t^\perp$ for the pairing $B$. These all hit $t$. Then $D$ ranges over **all** maps into a fixed $(r-1)$-space. On the honest transcript fewer scalar tests leave a nonzero common kernel. Fewer vector directions leave a map that vanishes on their span. The cost units exclude nonlinear flags combining many tests. The bound allows arbitrary computed return profiles, as the turn equation does. On a restricted menu of positive actors the construction remains sufficient but the necessity need not survive.

For sufficiency choose any ordered orthonormal chart of the public coefficient form $g=(LB^{-1})^{-1}$. Existence follows from the first basis. In its coordinates test every entry of $D$ **except** row $j+1\bmod r$ of column $j$. Every retained bit is a linear comparison by nondegeneracy of $B$. A passing $D$ maps each coordinate axis to zero or the next coordinate axis. Hence $D$ has no odd fixed vector. If any link is zero, a full cycle kills all vectors. Otherwise its only nonzero fixed vector is all ones, even since $r$ is even. But a silent return on $t$ would yield $Dv_i=v_i$, of odd weight in this chart. Thus all $w_i$ hit. Then every $Dv_i=w_i+v_i$ lies in $t^\perp$, the even subspace in the chart. Every column has weight at most one, so $D=0$. This saves one scalar per launch even against silent returns. There is **no** assumption that $t$ is itself a literal Port.

The scalar upper bound uses $2r(r-1)$ raw echoes if no intermediate result is reused. With a retained full vector there are $2r$ raw echoes and a different readout bill. Each raw echo as written uses $3r$ turns, $r$ cancellations, $r-1$ XORs and the requested reader. Identity controls can be simplified when allowed. Restoration of the signal by the reversed sequence is another $3r$ turns if required, after capture. These are execution counts, separate from the number of observer states in Chapters 03–04.

### What is certified

Once the panel passes, the existing echo identity becomes applicable to the actual continuing signals. Expanding the three turns gives
$$
 R(x,y)= B(Lx,y)x+B(x,y)Lx+\sum_i B(v_i,x)B(v_i,y)v_i
$$
in even rank. After subtracting the public terms and substituting $x=L^{-1}p,y=L^{-1}q$ the result is $F((F^{-1}p)\odot(F^{-1}q))$. Thus repeated service of this **fixed** apparatus forces $M_p^2=M_p$ for all $p$. This conclusion does not rely on postulating a product and querying it for consistency. It gives a restricted operational way to discharge the hypothesis of [Reuse-rigidity](packet/Reuse-rigidity.md). In that proof polarization of the pair-sum tests forces commuting multipliers, hence associativity. Invariant nondegenerate $g$ makes the disjoint Boolean atoms orthonormal. The extra unit restriction is needed for the stated finite census, not for the implication from full reuse. None of the 20 rank-six false forms can pass as the calibrated echo of such a fixed first frame, although a simulator can return an associative product of a different frame. A rank-six arbitrary cubic table and a rank-six physical positive graph are different populations.

**Exact limit on source identity.** If admissible last occurrences are physical tokens, and only their applied profiles enter the experiment, a passing panel guarantees token-level return exactly when every admissible all-matching realization uses the required tokens. With independent local substitutions this is singleton preimage of each required profile among the allowed occupants of its return line. Singletons suffice by the theorem. Conversely replace just one return by a second equal-profile token. Every intermediate signal and every value-based adaptive continuation is unchanged, including the calibration, reversal and reuse. This two-token obstruction is minimal in the local substitution model. A fresh provenance observation must separate that substitution or the wiring must preclude it. If arbitrarily many indistinguishable tokens are allowed, recording more of these comparison bits cannot do so. In particular, identify a fixed lane with a unique resident only when the equipment really imposes that restriction. A switched panel that behaves honestly only on test requests is outside the theorem.

### Concrete controls

The [independent enumeration](echo.py) uses the published alternating matrices, hidden frames and the triple $(16,32,1)$ in rank six or $(16,32,64)$ in rank eight. Reversing the two launch roles still gives the correct frame bit. These are the two historical commands used later. The blind panel works for both first frames. Even a true scalar answer on one launch need not certify the return.

| First frame | Contact edges | Wrong permutations passing that scalar | Wrong permutations passing the panel |
|---|---:|---:|---:|
| Rank 6 E | 5 | 479 of 719 | 0 |
| Rank 6 U | 9 | 383 of 719 | 0 |
| Rank 8 E | 12 | 40,319 of 40,319 | 0 |
| Rank 8 U | 20 | 20,543 of 40,319 | 0 |

[Raw visits and rejection histograms](certificates/echo.json) also cover every single-line replacement by an ambient profile and the unobserved cyclic maps. The rank-six reader is an ambient profile. The native controls use literal assignments on **both** known fixtures to test the formulas. An outside experimenter need not read the list of hidden actors to issue the panel, but an installed device must still route to its real lines.
### Peer interface

The [new quadratic acquisition proof](packet/Quadratic-acquisition.md) at 6908bc54 assumes a stable reusable cubic. The orthogonal slice split can be applied after this test. In particular, given the separated aggregate and the stipulated fixed circuit, the scalar calibration costs $2r(r-1)$ raw echo bits. Each subsequent cubic scalar costs one raw echo bit plus known linear corrections. With freely routable launches and readers the combined expected bill is at most $3r(r-1)$ raw echo bits by that recursion. Its reset, randomness, adaptive controller and memory costs have not been included. This is an upper bound for these two stages. The panel necessity does not preclude savings by a different combined experiment.

The [first two packet checkers](packet/) were read and replayed byte-for-byte against 72909559. The quadratic controls were read and replayed against 6908bc54. Their numerical trials are checks, not a proof of the expectation. [Panel.lean](Panel.lean) checks the per-bit difference, compensation, cyclic propagation and auxiliary implications. Run the following in this directory with the pinned d92abba4 Rust executable as an absolute path in B.

~~~sh
bash panel.sh
~~~

The two native models supply actual named actors for the example cases. Each tests both probe orders, genuine inverse restoration, a swapped return, omitted return and one copy with the original comparison row. The data are native algebraic evaluations. The source identity labels used in the negative judgments are external targets, never calibration inputs.
