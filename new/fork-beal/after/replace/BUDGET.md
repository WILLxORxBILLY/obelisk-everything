# 1. An exact cost for changing seeds while respecting a start

[Handwritten Lean](Pack.lean) · [Small native controls](native/README.md) · [Shared products](../../ALGORITHM.md) · [Previous obstruction](../glue/FILTERS.md#42-an-obstruction-even-with-the-whole-syntax-available)

## 1.1 Contract

A disclosed sampler circuit has an enable and a payload. At least half the seeds enable, and enabled outputs agree. $D_m$ is the existence of a single deterministic, polynomially clocked program that returns one incorrect colour among $m+1$ choices on each such promised input. More precisely its **returned** colour must differ from the unique enabled one. For two colours complement the reply to recover the answer. Use [Report 05](../exclusion/PROMISES.md) for the serialization, joint list theorem and off-promise convention.

We first impose just one link to an original uniform tape. A successful trial must start at an enabled tape. Its replacement can be any valid seed anywhere in the cube. It may discard every original bit. There is no upper bound on the number of different replacement words here. For fixed source syntax and extra independent coins, charge the circuit deciding **whether the trial reports success**, on the original seed variables, $s$ shared binary products, free constants and XOR and an arbitrary final decoder of $w$ exposed bits. A later uncharged check that can turn an apparent success into a blank would change this model. The original unrestricted search problem allows choosing the start and need not respect this link at all.

Use the $2b+1$-bit source $(x,y,z)$ for $b\ge1$, with constant payload 1 and enable
$$ z = q(x,y)=\bigoplus_{i=1}^b x_i y_i . $$
It is exactly half dense. Each successful seed uniquely extends through the tagged gate clauses to prefix 1. All zeros is a known replacement. There is never a need to reconstruct an unknown answer on these examples.

## 1.2 Exact frontier

The **maximum fraction of all starting seeds** that can report success is
$$
P_b(s,w)=
\begin{cases}
0 & w=0\ \text{or}\ s+w<b+1,\\
\min(1/2,\ 2^{2s+w-2b-2}) & \text{otherwise}.
\end{cases}
$$

In the second case one fixed output seed suffices. For a start drawn conditionally from the enabled set, double the displayed fraction, keeping the same requirement of a sound flag on all raw inputs. The extra coins can be fixed and averaged. The result is unchanged if different implementations are chosen by those coins with the same bounds. The bound concerns the charged path from the **start** to the success flag. Section 3 charges computation from the **source description**.

**Proof.** Split the domain according to one operand of each product in a topological order. Inside each resulting leaf all computed wires are affine in the original seed, since one factor of each product is fixed. There are at most $2^s$ leaves, each an affine space of codimension at most $s$. On a nonempty leaf with some success, let $K$ be the common direction kernel of the $w$ exposed wires inside the leaf, with dimension $k\ge 2b+1-s-w$. All accepted points remain accepted under every translation by $K$.

Project away $z$. Projection is injective on the accepted set since $z=q(x,y)$. It is injective on $K$ because a vertical direction would flip just $z$ at an accepted point. Let $A$ be the projected accepted set in this leaf. It contains at least $2^k$ points. Fix $a_0\in A$. For any $a\in A$ and $(v,t)\in K$,
$$ q(a+v)+q(a)=t=q(a_0+v)+q(a_0). $$
Here and below this identity uses the binary field. Consequently
$$ B(a+a_0,v)=0,\qquad B((x,y),(u,v'))=x\cdot v'+y\cdot u .$$
The form is nondegenerate. The allowable differences occupy a subspace of dimension $2b-k$. Thus
$$ 2^k\le |A|\le 2^{2b-k}.$$
This forces $k\le b$, so even a single success requires $s+w\ge b+1$. The upper bound per leaf is $2^{s+w-1}$. Multiply by the number of leaves and divide by $2^{2b+1}$. Density caps this at half. Zero exposed bits give a constant flag, which must always fail.

[Pack.bound](Pack.lean) checks the counting step in its character form. Index rows by all $a$ and columns by $K$, with entries $(-1)^{B(a+a_0,v)}$. The zero column consists of ones. Every nonzero column cancels by translation by a coordinate pairing to one with its nonzero projected direction. Every row is all ones or cancels by translation by a direction giving a minus sign. Every accepted row is all ones. Summing in both orders gives $|A|\,2^k\le 2^{2b}$. [Pack.leaf](Pack.lean) checks the dimension and exponent implications. Building this character table from the affine circuit decomposition is the written argument above.

**Attainment.** Take $s'=\min(s,b)$, $c=b-s'$ and $w'=\min(w,2c+1)$. In the positive case expose the residual bit
$$ z\oplus\bigoplus_{i=1}^{s'} x_i y_i, $$
the remaining $c$ left bits and $w'-1-c$ of their matching right bits. Demand that every left bit whose partner is missing be zero. On the other exposed pairs the free decoder checks the residual equation. There are $2c+1-w'$ required zeros and one independent equation on $z$. The fraction is $2^{-(2c+2-w')}$ as claimed. Emit the fixed valid replacement on every success. An unconditional replacement and a constant successful flag would also work **if the start link is dropped**.

## 1.3 Consequences

* Positive success first becomes possible at $s+w=b+1$ for $w\ge1$. On this line it is $2^{-(b-s+1)}$ for $s\le b$. Full coverage needs $2s+w\ge2b+1$ with $w\ge1$.
* Success at least $1/p$ needs $2s+w\ge2b+2-\log_2 p$. Thus a procedure can have a single checkable output and still need nearly all the full-coverage budget for inverse-polynomial success.
* At $w=1$ this recovers the sharp $b$ products. Exposing the entire seed allows zero products. Any claim of paid cost must specify the decoder's inputs.
* These results are unconditional. The measured resources are linear in the seed count, compatible with polynomial time. The [local path theorem](HOPS.md) makes a different restriction and the [syntax theorem](SYNTAX.md) does not require a starting witness.
