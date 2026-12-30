# Reversible execution of the waiting kernel

[Clock study](README.md) · [Previous occupation theorem](../reciprocal/README.md#43-a-single-stream-clock-that-gives-the-raw-ratio) · [Native circuit](GatePacket.obl) · [Proof checks](gatecheck.log)

## 1. An open realization and its exact budget

Take the [actual packet](../intrinsic/packet/README.md). Names $0,\ldots,268$ are positive flats, $269,\ldots,285$ negative flats and $286,\ldots,293$ varying. Their raw multiplicities $n_i$ are respectively $1,1,512$ by class. On a varying name a nine-bit rank consists of the sign bit, $z_0,\ldots,z_5,c_1,c_2$. The three visible parities determine $z_6,z_7,z_8$ and total parity fixes $c_0$. Rank bit zero toggles exactly that hidden leaf. On an ordinary flat the single rank is zero.

Supply two independent guest words per attempted tick, independent across ticks and of the held input, with the same arbitrary positive name law $p$ and conditionally uniform ranks. Give the first guest alone a uniform nine-bit pad on flats. Its register $u$ has 512 values at every name. Let $(i,x)$ be the held word and $(a,u),(b,y)$ the guest ports. Test $h=[i=a]$. Keep all ports on a miss. On a hit perform

$$
((i,x),(i,u),(b,y))\longmapsto ((b,y),(b,u),(i,x)).
$$

The new first address still matches. The same operation recovers the inputs. This is an involution on actual word ports with no private information retained inside the device between ticks. Both outgoing guest ports must remain available for inversion. The external stream is a resource. For the held process this schedule spends a second guest on every tick even if there is a miss. It realizes the waiting kernel of report 17, with a different input consumption schedule from its renewal parsing.

**Sharp padding bound.** Demand the indicated address exchange on every matched triple, identity on misses, and a permutation of the complete admitted port states. Without padding the source and reverse address blocks have sizes $n_i^2 n_b$ and $n_b^2 n_i$. A constant full Cartesian private register multiplies both equally and cannot help. More generally allow each raw input triple between one and $M$ legal private labels. The image of the larger block must fit into the opposite block. Taking $n_i=512,n_b=1$ gives $M\ge512$. The first-guest pad alone attains this bound. This counts peak label multiplicity for these exact port obligations. Extra transcript wires, restricting inputs to clean ancillas whose outputs are discarded, or requiring only an address distribution changes the question.

## 2. Stationarity at the word level

At the proposed stationary law the probability of a hit microstate and the probability of its partner are equal,

$$
\frac1{294n_i}\frac{p_i}{512}\frac{p_b}{n_b}
=\frac1{294n_b}\frac{p_b}{512}\frac{p_i}{n_i}.
$$

Every miss is fixed. Thus the entire product measure survives the operation, including the outgoing guest laws and independence of the three outgoing ports. The held transition is

$$
W_{ix,jy}=(1-p_i)\mathbf1_{(i,x)=(j,y)}+p_i p_j/n_j .
$$

It is positive, obeys detailed balance and has unique stationary raw masses $1/(294n_i)$. From arbitrary held preparation it converges to that law. On record functions it is the name kernel of [Wait.lean](../reciprocal/Wait.lean). Functions of conditional mean zero supported at $i$ have eigenvalue $1-p_i$ with multiplicity contribution $n_i-1$. These orthogonal spaces exhaust the word space in stationary $L^2$. Together with the [name spectrum](../reciprocal/README.md#44-exact-stability-and-the-spectrum-of-this-clock) this gives the full spectrum. In particular the gap is at least $\min p_i$ and equals it when that minimum is repeated or occurs at a varying name.

These statements concern the pre-attempt word. At stationarity the name of a receiver conditioned on a hit has law $p_i$, even though its time share is $1/294$. Successful service can be read at the intervening stage below. Replacing the receiver by the second guest by itself makes no promise to reproduce the first guest's sign.

## 3. A reversible reply between the ports

On a varying hit save the disagreement of sign bits $x_0,u_0$ in a temporary bit initially zero. Otherwise save zero. Toggle rank bit zero by this saved bit. On every hit, including a forced flat, the new temporary answer equals the request. The sign toggle is the same effect as the [public star turn](../enact/README.md#which-operation-is-physically-allowed). Read the answer, undo the toggle, and erase the temporary bit by recomputing the disagreement on the restored input. Apply the port exchange only then. An external copy of a reply can use XOR into a supplied blank wire. Retain it in the reversible interface and undo the copy in inverse order if reversing the whole exchange. Copying need not leave the new output independent of the ports.

Without the saved bit the two opposite old signs can give the identical temporary answer to the same request. One bit is therefore necessary when the overwritten sign is the only old information lost and the rest of the inputs are unchanged. Restoring the bit and uncomputing it works for arbitrary lengths of use. This is logical reversibility with the stated access. No fixed product-preserving F19 braid, thermal cost or actual device is inferred.

All update expressions use the supplied constant one, XOR and AND. A constructive reversible compilation computes each Boolean node into a fresh zero bit by controlled XOR, copies the output vector and uncomputes all nodes. Denote the resulting map on ports by $F$. Starting from $(q,0)$, compute $(q,F(q))$, exchange the banks, then XOR $F(F(q))=q$ into the second bank. The result is $(F(q),0)$. The finite work space is fixed across ticks. The 512-fold lower bound of section 1 concerns legal port multiplicities, distinct from computation scratch initialized and returned clean.

## 4. Two fresh draws are necessary for a universal path law

Even an irreversible finite machine generally cannot economize to one new draw per tick here. Fix a time-homogeneous controller of finite state, including its retained record and all private memory. It may use arbitrary additional randomness independent of $p$. The controller itself is independent of $p$. Permit the distribution of its initial state to depend on $p$ arbitrarily. Require the exact name **path law** of $W$ for every positive preparation in an interval with two flat masses $p_i=t,p_j=c-t$ and all other masses fixed. Start at $i$ or condition on that observed name with positive probability.

Suppose every block of $d$ ticks, $d$ even and positive, uses at most $D$ fresh independent samples from $p$. Adaptive requests within the bound can be padded with ignored draws. The restricted transfer matrix $B(t)$ for the observed alternating path $i,j,i,\ldots,i$ of $d$ steps has polynomial entries of degree at most $D$. Indeed condition on the entire ordered sample list. Its probability is a product of $D$ affine factors. The remaining transition probability at each fixed controller state is independent of $t$.

Let $m$ be the number of hidden possibilities over $i$ and $v(t)$ the initial conditional row. Concatenation gives

$$
v(t) B(t)^k\mathbf1=\lambda(t)^k,\qquad
\lambda(t)=[t(c-t)]^d .
$$

Cayley–Hamilton applied between $v(t)$ and $\mathbf1$ forces $\det(\lambda(t)I-B(t))=0$. Only $k=0,\ldots,m$ are needed. The leading power $\lambda^m$ has degree $2dm$. Terms with $j\ge1$ matrix entries have degree at most $jD+2d(m-j)$. For $D<2d$ the leading term cannot cancel, and a nonzero polynomial cannot vanish throughout an interval. Thus **$D\ge2d$**. The open gate attains the bound for every even block. Even a cap of $rd+O(1)$ with $r<2$ fails at sufficiently large even $d$.

The bound applies to a worst-case budget and exact repeated transitions. It leaves open average consumption and supplied laws or external advice encoding the parameter on each step. For instance, on two names a fixed fair coin choosing whether to replace by one fresh guest realizes $W$ at $t=1/2$. At $t=1/3$ the alternating return probability is $1/18$, above the required $4/81$. A stationary marginal alone does not determine this path statistic.

## 5. Certificate scope

[GateSlice](GateSlice.obl) tests all 16 assignments of one address slice and equality on the remaining wires. [GateReply](GateReply.obl) tests all 16 correction inputs including inadmissible flat conflicts, guarded in its success statement. [GatePacket](GatePacket.obl) is the full 54-wire circuit on 16 explicit fixtures, with collisions on omission of output information. [Native replay](native.log) gives 21 correct judgments and 21 isolated reversals failing at exactly the changed index. The documented missing import in raw certification is handled on temporary copies as in the [prior replay](../reciprocal/Replay.md). The [independent evaluator](independent.log) checks all 21 with no omissions.

[Universal control](gatecheck.py) parses the circuit directly, lifting the fixture bits to variables and retaining the constant. A reduced ordered decision diagram checks the complete port map and self-inverse property on $2^{54}$ bit strings. At each earliest variable the procedure combines the respective low and high children recursively, collapses identical branches and interns identical ordered triples. Induction on remaining variables gives exact Boolean equivalence by root identity. On 2,890,427,215,872 legal states it checks domain preservation and gated reply values. Removing the first-guest pad produces 598,614,016 invalid outputs from legal unpadded inputs. Every one of the 4,096 active words and all seven earlier source laws are tested. See [results](gatecheck.log). These are finite computations. The general multiplicity, spectrum and polynomial budget bounds are written proofs.

Run from this directory with Python 3.12.14 and the prepared native build, Lean and independent evaluator described in the main replay ledger. Use [words.py](words.py) to check regeneration, [native.py](native.py) with the verified build directory for judgment and reversal checks, and [gatecheck.py](gatecheck.py) for the symbolic controls. The joint source digest of the circuit is the same in both logs.
