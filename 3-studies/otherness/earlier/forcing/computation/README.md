# Computing with otherness

**With three active charges, networks of Obelisk’s otherness relation can represent every finite Boolean truth table. With just two active charges, they cannot represent NAND.**

The [Lean theorem](Fan.lean#L32) covers any finite number of inputs and outputs. It constructs a wiring for each truth table. For every input, exactly the required output is possible. The [two-charge obstruction](Binary.lean#L43) allows arbitrary hidden ports, arbitrary connections and fixed charges.

## What it takes to compute

The v6 table says two charges are other exactly when they are distinct and both nonneutral. [ChargeRefinements.lean](../ChargeRefinements.lean) verifies this on the actual table. The three active charges are $X$, $Z$ and $XZ$. Neutral cannot satisfy an otherness constraint.

Write $uv$ for one requirement that ports $u$ and $v$ be other. A network is a conjunction of these requirements. Joining uses the same port in more than one requirement. An output is possible if the input and output together extend to a satisfying assignment of the private ports. This is the [extension interpretation](../../inevitability/boundary.md) used in the earlier three-message construction.

Pick three reference **ports** $F,T,B$ and require $FT,TB,BF$. These roles mean false, true and spare. Wiring a signal to $B$ restricts it to the first two roles. Every permutation of the active charges gives the same logical computation. The roles are determined by use in the network, with no intrinsic truth value assigned to any charge.

This model allows the design of finite networks, connecting ports and leaving internal assignments hidden. Those are the assumptions that turn a table into a language for computation.

## A NAND gate and its proof

Give inputs $x,y$ and output $z$ the three constraints $Bx,By,Bz$. Introduce private ports $a,b,c,d$. Require just these further pairs

$$
Ba,\; za,\; Fb,\; xb,\; ab,\; Tc,\; xc,\; bc,\; yd,\; ad,\; bd .
$$

The constraints force $a=x\land y$ and $z=\neg a$.

* The three ports $x,b,c$ are mutually other. The restrictions $Fb$ and $Tc$ force $(b,c)=(T,B)$ when $x=F$, and $(b,c)=(B,F)$ when $x=T$.
* The three ports $a,b,d$ are also mutually other. If $x=F$, then $b=T$, so $Ba$ forces $a=F$. If $x=T$, then $b=B$, so $a,d$ are opposite Boolean values. Since $d$ is other than $y$, this forces $a=y$.
* The port $z$ is Boolean and other than $a$. That leaves its complement.

| $x$ | $y$ | $z$ | $a$ | $b$ | $c$ | $d$ |
|---|---|---|---|---|---|---|
| F | F | **T** | F | T | B | B |
| F | T | **T** | F | T | B | B |
| T | F | **T** | F | B | F | T |
| T | T | **F** | T | B | F | F |

Lean verifies [all hidden values and the output](ChargeGate.lean#L56) for every reference assignment. The [exhaustive search](search.py) checks minimality separately. With this shared reference frame, Boolean terminals and only pairwise otherness constraints, no NAND network with fewer than four hidden ports works. The search permits multiple hidden solutions. Its two successful maximal four-port patterns exchange the inputs and both have unique solutions. The enumeration covers 1,285,826 sets of witness columns, with the reduction to columns explained in the script.

## Composition and copying

A Boolean conditional can be wired using NAND. Split any truth table into the subtables for its first input, wire those recursively, and use the conditional to select the output. A leaf connects to a reference port. The [compiler and correctness proof](ChargeCircuit.lean#L69) work by induction on the input count. Separate formulas sharing the same inputs and references give an arbitrary vector of output bits. This construction can grow exponentially.

For any active input $x$, take two auxiliary ports $u,v$ and require $xu,xv,uv$. Every output other than both $u$ and $v$ is forced to equal $x$. The same two auxiliaries work for all outputs. This [fan-out proof](Fan.lean#L19) concerns separate ports. Fusing equal charges gives neutral, as the [copying study](../copy/README.md) requires.

## Why two active charges fail

With two active charges each constraint is Boolean disequality. Combine three valid assignments by taking their parity at every port. Every constraint and every fixed value survives, including on hidden ports. The NAND rows $001$, $011$ and $101$ would therefore force $111$, which NAND forbids. This [obstruction](Binary.lean#L24) is independent of network size.

## Scope and verification

The result is finite Boolean expressiveness under the stated wiring rules. Execution dynamics, unbounded writable memory, resource bounds for efficient simulation, and quantum universality require separate results. The proof does not claim a new general theorem about graph coloring.

The [verification log](check.txt) records the version and checkout. Replay against a built Obelisk v6 checkout with Python 3.8 or later.

    bash forcing/computation/check.sh /path/to/obelisk-v6
    (cd forcing/computation && shasum -a 256 -c SHA256SUMS)
