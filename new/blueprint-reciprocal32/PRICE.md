# 32.3 · Which kind of loading?

[Compiler](compiler/load.py) · [Elimination checks](compiler/price.py) · [Finite results](logs/price.log) · [Writable native example](native/Writable.obl) · [Benchmark](logs/race.log)

Count one **scalar** product for a two-input Boolean AND. XOR, constants, fan-out and wiring are free in that metric only. Each product can increase the span of the supplied columns by at most one. Bit width, installed columns, scalar products, actual turns, writable cells and processor instructions answer different questions.

## A fixed relation

Restrict to the 231 active keys and set $P$ to the span of one and the ten key bits. Let $U$ span the 512 raw delta columns, one per request and reply bit, after XORing out the identity key in positions 48 through 57. Let $S=P+U$. Elimination confirms the [earlier result](sources/QUOTIENT.md) from raw bytes.

| Domain | $\dim P$ | $\dim S$ | Extra linear features | Product lower bound | Loader products / XORs |
|---|---:|---:|---:|---:|---:|
| Live |11|58|47|49|220 / 2485|
| All |11|64|53|57|291 / 2220|

These lower bounds price producing a **bank** from which all commands have affine readouts. They do not apply to a selected bit evaluated once. The upper bounds are the exact costs of two generated loaders, with linear decoding and the operation of selecting a command still payable. The pin convention is fixed and the delta domain includes zero responses on inactive keys in the second row.

**Why two extra products are unavoidable on live inputs.** For spaces of Boolean functions let $A^k$ denote the span of pointwise products of $k$ members. All our base spaces contain one. Form $V=S\cap P^2$. The [check](compiler/price.py) gives $\dim V=12$ and $S\cap V^2=S\cap V^3=V$. It performs elimination on products of bases, retaining exact combinations in $S$. Suppose at most 48 products suffice. The total span of pins, unit and intermediate signals has dimension at most 59 and contains $S$, hence at most one direction outside $S$. Before the first outside product every signal lies in $V$ by the square test. That first product $z$ lies in $V^2$. Subsequently every product is both in $S+\langle z\rangle$ and, by induction, in $(V+\langle z\rangle)^2\subseteq V^3$ since $z^2=z$. Subtracting its $z$ component leaves an element of $S\cap V^3=V$. Thus no later step escapes $V+\langle z\rangle$, a contradiction. This argument covers arbitrary auxiliary linear combinations and any choice of the 47 features.

**All keys.** The intersection of $S$ with every Boolean degree space through degree five equals $P$. The first product that increases the dimension inside $S$ must bring a degree-six combination into span. A circuit with $k$ scalar products has degree at most $k+1$. Eliminate the gates from the last to the first in an affine output, treating each product as a separate Boolean variable. Substituting its two affine factors increases multilinear degree by at most one after reducing squares. Thus the first four products cannot increase the intersection. Remove every linearly dependent gate before counting. At least $4+53=57$ remain necessary. Both exact fixed-instance minima are open.

The live constructive loader grows a full key basis and linearly projects it onto 47 directions. The unrestricted loader builds 32 indicators of each five-bit half and multiplies only the 231 pairs present. It uses these indicators for zero extension. The resulting complete circuit generates all 64 reply bits **and** the return packet with a command mux at runtime. Its [52,754-byte JSON](generated/Controller.json) has 381 products and 2,427 XORs. The earlier 181/989 implementation has the smaller gate count for its own reply task. Our code does not read its gates, masks or coefficients. The [5,255-byte decoder](generated/decoder.json) lists the coordinates of all delta columns against the live basis. The 47 outputs are transient. Ten raw key pins are charged.

## An independently replaceable table

**Theorem.** With a legal address among $m$ distinct bit strings and all $mw$ writable data bits supplied independently, returning the addressed $w$-bit row takes **exactly $w(m-1)$ scalar products** in the XOR/AND model. This includes any preprocessing charged to the same circuit. Address-only functions may even be free. Data-dependent RAM indexing is a different primitive.

The upper bound splits the set by a distinguishing pin and recurses, with no unary nodes. At each internal node output $u+b(u+v)$ bitwise for the two subtrees. This is $w$ products, $2w$ XORs. The construction works on irregular promised addresses. The [emitter](compiler/price.py) constructs the actual circuits at full sizes and checks every input of a four-row two-bit table in the original interpreter. The latter includes an inverted claim that the address by itself suffices.

For the lower bound consider any target $L_aD+c_a$ affine in the data $D$ for each fixed address $a$. Stack the matrices $L_a-L_{a_0}$ vertically. Their joint rank is a lower bound. To see this, simultaneously restrict the data at address $a$ to $b_a+W$ for a common direction space $W$, initially the entire data space. Offsets are an analytical device. All processed products are now constant in the residual data and every available affine signal has a common linear part on $W$, with its constant allowed to depend on $a$. At the next product, if both operands are constant in those data do nothing. Otherwise choose an operand with nonzero linear part $\ell$, choose $v\in W$ with $\ell(v)=1$, and shift each $b_a$ by $v$ exactly where its operand constant is one. Restrict $W$ to the kernel of $\ell$ within $W$. This zeros the operand simultaneously while losing one dimension and preserving previous restrictions. At exit all output directions agree across addresses. Hence $W$ lies in the stacked kernel and codimension is at most the number of products. For independent table data the kernel consists of constant tables of dimension $w$, proving the result.

| Supplied object | Payload bits | Products | XORs in construction |
|---|---:|---:|---:|
| Arbitrary $231\times47$ writable features |10857|10810|21620|
| Arbitrary $8192\times64$ writable replies |524288|524224|1048448|

For a reversible read into an arbitrary XOR buffer with a restored writable table, transform the data rows in place along the tree by controlled swaps, copy the selected row and undo. Each conditional swap uses one nonlinear toggle and linear CNOTs, so this clean construction costs $2w(m-1)$ toggles. The exact theorem above is for ordinary circuits. The in-place comparison is an upper bound on a different resource. No free erase is used on the clean route.

The fixed raw table is a single point of the writable problem. It cannot justify a writable lower bound on all fixed circuits. Conversely fixed coefficients do not select an unknown independent table. The distinction also applies to the 47-bit result.

## Time comparison

The [peer measurement](sources/QUOTIENT.md) for the direct compiler was 16.118 and 16.420 ns per call on its two streams. Those figures include indexed register permutations over padded 1,536-byte features and vector instructions. The [actual peer emitter](sources/build.py) is used only by the optional [separate harness](compiler/race.py) after synthesis. It accepts the same raw bytes. All three functions return the same 64 bits on all 8,192 inputs. Seven runs of 131,072 calls per stream used a fixed pseudorandom request sequence, either with independently supplied live keys or chaining the literal returned key starting at 5. Loop overhead is included. The checksums agree. Compilation with GCC 14.2 and native instruction selection allows dead-output elimination of the 13 partner bits.

| Measured median ns per reply on this host | Independent keys | Chained keys |
|---|---:|---:|
| Direct memory, 65,536 bytes |1.884|3.775|
| Peer vector program |25.417|33.464|
| Scalar C from the generated Boolean circuit |513.429|486.296|

The host and streams differ from the peer timings. Timing is variable, with ranges and executable text sizes recorded in the log. The peer executable wins the circuit comparison here. Neither C timing includes reversible F18, the original interpreter, installation or a physical measurement. The fastest RAM method assumes the very lookup being priced. The byte and gate ledgers are reproducible independently of timing.
