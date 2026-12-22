# Can the algebra impose its own memory limit and clock?

[Rotate the comparison table](Pair.html) · [Lean replay](verify.log) · [Obelisk Core cases](cases.json) · [Receipt](core.json)

**Neither global finite capacity nor a compulsory next event follows.** There are two positive results. Any finite list of names generates only finitely many binary profiles. Also, an archive whose individual charges must be fixed by every exchange has only one configuration. These are different notions of capacity.

## Countermodel with unlimited distinguishable profiles

Grant even the [completed model](../minimum-recovery/lifting/README.md). Use a binary vector space with a nondegenerate alternating bilinear comparison. Let $W$ be all binary sequences and $W^*$ its algebraic dual. On $V=W\oplus W^*$ put

$$B((u,f),(v,g))=f(v)+g(u).$$

The diagonal is zero by binary cancellation. A nonzero $u$ has a nonzero coordinate, so some coordinate evaluation detects it. A nonzero $f$ detects some $v$. Thus the pairing separates every state. The marks given by single-coordinate sequences have distinct answers to the coordinate probes. No finite record can identify them all. This is an algebraic model, with no physical claim about available hardware. [Capacity.lean](Capacity.lean) constructs the space, and [Boundary.lean](Boundary.lean) checks failure of every finite identity record via the Obelisk recovery theorem.

On this very space set $T(x)=x$. All comparisons and distinctions survive forever. Every possible exchange is still defined. Even requiring a nonidentity event eventually permits any prescribed number of initial identity steps, then a reversible exchange moving a chosen nonzero charge. [Contrast.lean](Contrast.lean) proves this delay construction. A nonzero state always has an available move. Existence of a move supplies no schedule.

## What finite means here

A set of $k$ names generates under XOR a subspace of dimension $r\le k$, hence exactly $2^r$ profiles. The bound applies to the values of expressions on those names. An arbitrarily long log of those values is a separate resource. Even a binary alphabet admits arbitrarily long words.

Now specify which turns $T_q x=x+B(x,q)q$ a fixed register must withstand unchanged. Let their directions span $H$ of rank $h$ in dimension $d$. Since $T_qx=x$ exactly when $B(x,q)=0$, the fixed states are $H^\perp$. This gives the exact raw storage capacity of $k$ independently addressable fixed slots,

$$\boxed{C_{\mathrm{fixed}}=2^{k(d-h)}.}$$

Every additional independent direction halves the number of stationary values per slot. For all directions the only fixed charge is zero, even in infinite dimension. Any fixed collection of slots, of any prescribed cardinality, then has just the all-zero configuration. This statement assumes the slots themselves are fixed in number, with no separate information in a variable register length or labels.

## What can be carried forward

Under the [previous handoff contract](../Otherness-Reuse/README.md), the current charge is kept, the device sees just the report, all compatible inputs are possible, and the surviving data must reconstruct the old pair. The stop decision respects comparison relabelings. Any continuing output must be a positive partner of the current charge.

Suppose stopped storage must use only slots fixed under every native turn. The algebra now supplies the one-code limit directly. If one nonzero report stops, symmetry makes all stop. Two distinct reports have a common compatible current charge, so the sole stopped configuration loses a distinction. Stopping is impossible **at a required handoff**. The only legal continuing operand is the report itself. This proves the earlier reuse law without specifying a finite number of slots or finite dimension. See theorem `internal` in [Boundary.lean](Boundary.lean).

The premise that stopped slots must withstand every turn is substantial. A frozen register can simply remain untouched. More subtly, the physical slots may change while the answer remains constant.

## Memory in a relation

Fix $B(u,v)=1$. Encode a bit $b$ as $(u,bv)$. Comparing the two slots gives $b$. A simultaneous turn preserves their comparison, so the bit survives any finite sequence of common turns. Repeat independently for any number of bits. The reference pair and slot indexing are resources. This is **logical retention** even though individual contents can move.

There is a further limit for storing the identity of a lone active charge. If writing commutes with every relabeling and decoding is invariant under those same relabelings, all active inputs decode alike by transitivity. The bit construction escapes this obstruction because it uses a chosen reference pair and encodes a scalar. See `invariantAnswer` and `protectedBits`.

## Verification

Run `bash verify.sh` with the built v6 checkout at `$HOME/Developer/obelisk-v6` or `$V6`. All 20 new named theorems passed with warnings treated as errors. Kernel replay excludes two compiler-generated unsafe recursion helpers from the older Cone dependency. Run `python3 check.py` with the local Obelisk Core binary for [finite checks](finite.log). Python counts fixed charge values through dimension eight. The six native cases check frozen identity, preservation of a pair comparison under all simultaneous turns, and a collision when attempting to recover the whole pair from that bit, in dimensions two and four. These finite checks complement the symbolic proofs.

The remaining question concerns physical execution. A requirement that some allowed event actually occur must exclude the frozen model. No constraint on the static comparison table alone distinguishes two schedules on that same table.
