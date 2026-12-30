# Incidence width two · The exact threshold

[Finite checks](width_check.py) · [Report 05 wiring](../blueprint-one/WIDTH.md) · [Quantitative gap at width three](../blueprint-one/GAP.md)

**Theorem.** At two actual input letters and radix two, each of the designated-coordinate, total-copy and globally packed bit thresholds is NP-complete even on controllers simultaneously satisfying

* incidence treewidth at most **two**,
* ordinary undirected state treewidth at most **two**,
* at most three sources per incoming fibre, including any loop,
* primal treewidth at most eight,
* all labels admitted as starts, distinct required labels and known optimal receipt radix two.

Thus incidence width one versus two is sharp for polynomial exact allocation unless P = NP. There is also no FPTAS for total copies under the same assumption. The construction below does **not** give Report 05's fixed additive-bit gap at incidence width two. That approximation question remains separate.

A state variable has one capacity $c\ge1$. A nonempty target-letter fibre gives one row $2c\ge\sum c_{\rm src}$. The incidence graph connects a row to its target and every source, collapsing duplicates. The state graph forgets directions and loops. The primal graph makes all variables in a row a clique. At incidence width one, any directed cycle through distinct states would produce an alternating cycle of distinct target rows and variables. Removing self-loops by subtracting their contribution therefore leaves direct topological rounding. At fibre size two all ones always works.

## 1. A two-terminal integer circuit

Apply the [05B §2](../blueprint-one/WIDTH.md) wiring convention. Each wire consumes one of at most two outputs. A fresh positive source supplies at least one. A looped node consumes one output on its loop and covers the sum of its remaining one or two inputs on the other. A splitter has one input and emits two copies of its rounded-up half. Each module below is an **instance construction**. Its gates are ordinary required labels. No arithmetic instruction, free state, stored history or third letter is added to a running controller.

There are three modules with one incoming wire and one outgoing wire. Each stated transfer is the least output on a positive integer input $x$. All minima are attainable by feedforward evaluation with unit sources set to one. Every transfer is nondecreasing since its physical ingredients are.

1. A serial string of binary additions, each with a fresh unit, gives $x+c$ for a specified nonnegative polynomial-size $c$.
2. A balanced splitter tree sending out $m$ leaf wires with a mirrored return tree of binary additions gives $R_m(x)=m\lceil x/m\rceil$ for a polynomial-size power of two $m$.
3. A chain of $j$ splitters keeps one half-output at each stage, passing the other onward. Return the final passed wire too. Add up the returned wires in reverse chain order. Optionally inject **one** unit into the continued wire just before the $(r+1)$st splitter, $0\le r<j$. This last module is the key.

Let $e=0$ or $1$ indicate that injection. With $\operatorname{wt}$ the count of one bits and residues always least nonnegative, the transfer is
$$
 P_{j,r,e}(x)=x+e+j-\operatorname{wt}((x-1+e\,2^r)\bmod 2^j).
$$
Each halving increases the total value on the wires by one exactly when the halved input is odd. Without the injection the input to splitter $t+1$ is $\lfloor(x-1)/2^t\rfloor+1$, odd precisely when bit $t$ of $x-1$ is zero. At and after the injection the same rule uses $x-1+2^r$. Earlier bits are unchanged by that shift. The separate term $+e$ charges the actual unit sent in. In particular a polynomial chain reads a prefix of low binary digits through the **cost of rounding**, even when their period has exponential magnitude.

## 2. Encoding pairs

Take a 3-CNF with $n\ge3$ variables and $m$ clauses of three literals. Write $L=\lceil\log_2(64(n+4))\rceil$, $M=2^L$, $s=L+1$. The guard will enforce $Y\equiv M\bmod 2M$, so write
$$Y-1=M-1+2M W,\quad W\ge0.$$
Read successive pairs of bits of $W$ from the low end as base-four digits $a_i$ for $i=1,\ldots,n$. Require $a_i\in\{1,2\}$. The low bit $b_i$ of the pair gives the Boolean assignment. Each valid pair has exactly one zero.

Assume all earlier pairs are valid. Take $j=s+2i,\ r=j-2$. Use two tests with $e=0,1$. The surplus of $P_{j,r,e}(Y)$ over $Y$ is
$$
 1+(i-1)+e+2-\operatorname{wt}((a_i+e)\bmod 4).
$$
The low guard field contributes one, and earlier pairs contribute $i-1$. Require the surplus to be at most $T=i+e+1$. For $e=0$ precisely digit 0 fails, and for $e=1$ precisely digit 3 fails. Both valid digits pass both tests. For each test add $M-T$ units after the chain and apply $R_M$. Since $Y$ is a multiple of $M$ and the offset is strictly positive, the output is always at least $Y+M$, with equality exactly at a passing test. This lower bound holds even for malformed earlier digits. Detection of the first malformed pair suffices.

## 3. Testing a clause by serial composition

Suppose every pair is valid and $0\le\delta<M$. Feeding $Y+\delta$ into a chain leaves the high digits unchanged because $M-1+\delta<2M$. Put
$$
 \psi(\delta)=\delta+s-\operatorname{wt}(M-1+\delta).
$$
The function is nondecreasing. Its step from $\delta-1$ to $\delta$ has size the number of trailing ones of $M-2+\delta$, so the step is strictly positive when $\delta$ is odd. This follows by counting the trailing ones erased in a binary increment.

For a literal on variable $i$, take $j=s+2i-1$, $r=j-1$, and $e=0$ for a positive literal or $e=1$ for a negated literal. Its surplus relative to the **original** $Y$ is
$$
 P_{j,r,e}(Y+\delta)-Y
  =\psi(\delta)+(i-1)+e+\mathbf1_{\text{literal false}}.
$$
Indeed the final low bit of the pair is complemented exactly for a negation. The term $e$ again pays for the injection. The higher bit lies beyond the observed prefix.

Compose the three literal chains. Track an upper bound $u$ on the current surplus, initially zero. Before each chain add $p=0$ if $u$ is odd and $p=1$ otherwise. Update the bound to
$$u'=\psi(u+p)+(i-1)+e+1.$$
All bounds and padded inputs are below $M$, since each stage increases the bound by at most $s+n+2$ and $3(s+n+2)<M$. Equality at a stage means **every** literal so far was false. Indeed a previous strict deficit survives by the strict final step of $\psi$ at the odd bound, and a true literal creates a strict deficit itself. Equality here is a comparison to a precomputed upper bound and needs no actuator. Add $M-u+1$ after the final stage and apply $R_M$. The output is $Y+M$ when the clause is true, and $Y+2M$ when it is false. Even with malformed pairs the positive offset gives at least $Y+M$ on aligned input.


## 4. The common input and the gap

Let $t=2n+m$ count the pair and clause tests. Add $g=tM+1$ copies of the guard $R_{2M}(Y+M)$ to a test group. Each guard always has surplus at least $M$, and at least $M+1$ if the residue is wrong. Even with the wrong residue the other tests have nonnegative surplus by construction. Thus even if all $t$ of them lose their full intended baseline, the guards cover it with at least one unit to spare. Consequently the group has surplus at least
$$C_{\rm grp}=(t+g)M,$$
with equality exactly at the correct guard residue and a valid satisfying encoding. In all other cases it costs at least one more. The joint pattern of guard and assignment repeats every $B=2^k$ with $k=s+2n$. Every satisfying assignment therefore supplies an accepted $Y$ in any interval of $B$ successive positive integers.

Use $3(k+2)$ copies of the whole group, with combined baseline $C_0=3(k+2)C_{\rm grp}$. Choose $H$ the least power of two strictly above $C_0+k+2$, set $C=H-k-2$, and insert $C-C_0$ unit additions in the final return wire. Let $F$ be a power of two, chosen minimally to cover one input wire per installed test or guard and one additional loss wire.

The looped hub $X$ supplies a balanced $F$-way splitter with one leaf per module. Return unused leaves unchanged. On the loss wire use $k$ halvings, returning one output each time and leaving the final continued wire unused. Its least return on input $Y$ is
$$
 J(Y)=\sum_{h=1}^k\lceil Y/2^h\rceil,\qquad
 Y/B-k\le Y-J(Y)\le Y/B.
$$
All module outputs are added through the mirror joins, then the filler is added and the total enters the hub. Every fanout wire has value at least $Y=\lceil X/F\rceil$. The transfer functions of all modules are monotone, so unequal larger inputs cannot reduce the **total** return below the sum evaluated at that common $Y$. Therefore
$$
 FY\ge X\ge FY+C+\text{excess}-(Y-J(Y)).
$$
Conversely, when the loss covers $C+\text{excess}$ at $Y$, choose $X=FY$ and evaluate at the simultaneous least values in the forward direction.

* If satisfiable, choose an accepted $Y$ in $[B(H-2),B(H-1))$. The loss is at least $C$. Thus $X\le FB(H-1)$ is possible.
* If unsatisfiable, the excess is at least $3(k+2)$ on every input. Hence $Y/B\ge H+2k+4$ and $X>F(Y-1)\ge FB(H+1)$.
* All instances are feasible at radix two, since the excess is bounded in $Y$ while the available loss grows. Radix one is impossible at the hub because a positive arrival shares its loop.

## 5. Width, size and packing

All ordinary modules have a single sender and receiver. Require a root bag containing the two terminals. Serial joins need only the two terminals and their intermediate vertex. A split at $S$ with branches returning to a common join $A$ has, for external terminals $U,V$, bags $\{U,S,V\}$ and $\{S,A,V\}$. Attach the branch decompositions with terminals $S,A$ at the latter bag. A wire needs only its endpoints, and a unit input into a looped adder is a leaf. An unused final wire adds nothing. This covers every edge with connected occurrences and works when $U=V=X$ at the hub. Hence state width is at most two.

Use the [05B §2 color conversion](../blueprint-one/WIDTH.md). Originals receive on letter 0. If an original uses both slots, keep one direct, always keeping its loop if present. Send the other to a fresh looped delay on 1, which forwards on 0. Parallel wires therefore arrive as distinct physical sources. Projection by dropping delays preserves feasibility, and exact extension is possible with each delay equal to its input. At the hub reserve a chain of $Q$ edges with $Q-1$ loop delays, those delays receiving alternately on 1 and 0 and the final splitter receiving on 0 for even $Q$. This colors the hub output already. Every declared transition uses one of two actual letters. No fibre has more than three sources.

In the incidence graph represent looped nodes by their rows and non-loop nodes by their variables. Each looped node has just one non-loop output, so its variable sits on this outgoing edge. Each non-loop node has at most one incoming wire, so its row, if present, sits on that incoming edge. Thus the incidence graph only subdivides wires, with possible pendant terminals. Subdivision preserves width two, including for parallel edges. Replacing each state in every state bag by itself and up to two non-loop predecessors gives primal width at most eight. Added occurrences meet the predecessor's old bags along an edge bag.

All constants inserted as actual wires have polynomial size. Per test there are $O(s+n+M)$ nodes including padding and the last full rounding. Each guard has $O(M)$ nodes. $F=O(k(t+g))$ and the filler is $O(H)$ with $H=O(k(t+g)M+k)$. Only the exponent $k$ of $B$ is needed to build the loss chain. With $N$ nonhub labels after coloring except the hub delay chain, choose $Q$ the least power of two strictly above $4NH$. Every nonhub value in the satisfiable equal-wire witness is at most $X$. Indeed partial returns and intermediate module values never exceed the full return, the loss-chain values never exceed $Y$, and the incoming fanout values are bounded by $X$. This follows also for half-split branches whose total is nondecreasing while both outputs are retained. Every feasible allocation has total at least $QX$. The yes witness has total at most
$$
 (Q+N)FB(H-1)<QFB(H-1/2),
$$
whereas every unsatisfiable total is strictly larger than $QFB(H+1)$. The separating budget $QFBH$ is an exact power of two. Relative error $1/(4H)$ for total copies would also separate the cases, excluding a copy FPTAS unless P = NP. These constants give a one-bit threshold crossing only.

Membership in NP uses the polynomial bit witness bound of [03A](../blueprint-cyclic/CERTIFICATES.md), min closure and direct integer checking. The implementation [width_check.py](width_check.py) checks the residue modules, validates actual incidence/state/primal decompositions and coloured operation tables, and prices whole symbolic instances. The graph and size proof above applies independently of the tested sizes.

