# 10B · What each interface can recover

[Report](REPORT-10.md) · [Exact capacity](PROOF.md) · [Pinned peer files](peers/README.md)

## 1. Why a line cannot split itself

[Origin 23](peers/O23) supplies a minimal example. With four distinct **declared ports** $p,q,r,s$, both $E_{pq}E_{qr}$ and $E_{ps}E_{sr}$ return $E_{pr}$. The right test $E_{qr}$ accepts the first possible left operand and refuses the other. Even the future legality of an operand is missing. Three ports leave at most one interior junction for fixed distinct outer ends, proving minimality for the unrestricted label-only binary join.

Fix the outer ends. If the attainable junction set is $J$, a reading suffices for both line **values** exactly when it separates $J$. Necessity follows from the far end of the restored left line. Sufficiency uses the junction with the outer two labels. The exact additional capacity on that fibre is $|J|$. In [Junction.obl](native/Junction.obl) the column `supplied` explicitly offers the two junctions. Comparison with $q$ gives the missing bit. The constant reading fails both forced answers. With the corresponding reversed named lines available, the program actually constructs $E_{pr}E_{rq}=E_{pq}$ and $E_{qp}E_{pr}=E_{qr}$, and both analogues at $s$. The reverse lines and the extra observation are charged. The native trial does not synthesize a port from the bit. The compiler explicitly refuses [ProfileIsNotPort.obl](native/ProfileIsNotPort.obl) with status 2. [Log](evidence/controls.log)

**Which bracketings count?** With actual lines, even a legal path need not admit every shape. On a specified path of port labels $p_0,\ldots,p_n$, put $D(i,i+1)=1$ for an admitted edge and zero otherwise. For $j>i+1$ use

$$
D(i,j)=[p_i\ne p_j]\sum_{i<k<j}D(i,k)D(k,j).
$$

The test assumes the unrestricted label-only line contract. Additional line admissibility conditions must enter at that node. A root split is precisely a legal pair of child parses with legal outer ends, proving the recurrence. This counts only attainable bracketings. For all paths over $m$ unrestricted named ports, a fixed tree and fixed distinct outer labels give $m-2$ independent junction choices at every internal node, recursively from its parent's endpoints. The exact number at $n\ge1$ is $m(m-1)(m-2)^{n-1} C_{n-1}$. For four ports at ten edges this gives 29,872,128. That count and the last column of [counts.csv](evidence/counts.csv) are separate from the six-bit guarded profile experiment.

In particular repeated actor 1 from 2 takes the target through $2,3,2,3$. Either two-call chunk returns to its start. Interpreting it as a native line with identical ends would fail. The successful tree joins in Report 10 act on **records of guarded calls**. They are explicit data computations. They add no implicit ability to split the ordinary outer line, no right to call a newly generated endpoint a port, and no requirement on nature to create exterior memory. If the operation is required to be literally associative on all retained data, the two three-leaf parses coincide, making the requested inverse impossible.

## 2. The directed relation at three

Use [Origin 21](peers/O21) on the attained image. To compare programs, send adjacent bit $2j$ to $j$ and bit $2j+1$ to $j+d/2$ in its split-half chart. Relabel every bank row and column too. Write $K_{ii}=0$, $K_{ij}=2+B(i,j)$ otherwise and $L_a(c)=I+cK_{:a}e_a^\top$. Start at $K$. A leaf left-multiplies by $L_a(3)$ and a join, after its children, left-multiplies by $L_y(18)$ with the actual final target $y$. The coefficient 18 is part of Origin's exterior convention. It is neither a self-hit nor an instruction added to the new language program.

**Conversion from one actual column.** Suppose the exact integer vector $h=X(3)_{:x}$ of the actual successful start is accessible with labelled rows. Its column name need not be supplied. At every last step the pivot value is positive. It survives unchanged and every other entry grows strictly above it. The unique minimum names the pivot. Parity distinguishes a leaf from a join because the former hits and the latter is the current target. Subtracting the corresponding multiples of the minimum undoes the step. A join in reverse expects precisely two subtrees, right then left. After the root has been consumed, the unique zero in $K_{:x}$ gives the initial profile. Encode the recovered tree and start. Conversely the pointed packet determines every leaf and join pivot, hence the exact column and, with full-bank arithmetic, the table. The conversions preserve both operands and commute with legal join and split. Access to an arbitrary unrelated column has no such guarantee.

**Stronger result for a full table with no marked start.** On every proper join, even the designation of the actual column can be recovered. This uses the complete, labelled table, including columns corresponding to failed starts. Those columns are algebraic responses. They do not certify successful guarded execution.

1. All initial row sums equal $R=2(q-2)+q/2$, which is 156 at rank six. A shear leaves its pivot row sum fixed. Every other row sum becomes strictly larger than that pivot sum. Hence the final minimum row sum identifies the last pivot.
2. An empty table has all sums equal to $R$. A single leaf has unique minimum $R$. In a proper tree the final pivot is the target $y$. The last leaf actor hits $y$ after its own turn, hence differs from $y$ and strictly increased the row sum of $y$. Subsequent joins pivot on $y$. The proper tree therefore has unique minimum strictly above $R$, and the corresponding row label gives $y$.
3. Reduce the complete table modulo two. Each leaf transports every formal column by the same total transvection. Every join acts as the identity there. These transformations permute the nonzero profiles, and comparison profiles are separated. There is exactly one column with parity profile $B(-,y)$. Its label is $x$. Apply the one-column inverse.

This separates access levels sharply. For an empty table all 63 starts give the same $K$. For a fixed leaf actor the 32 legal starts give exactly the same table. They require an actual column, an endpoint, or equivalently enough information to select the correct start. No whole-table decoder can supply a missing start there. At $t=1$ the join factor vanishes even on the full relation. Both three-leaf parses give identical chronology and start. A cut at the root may still leave ambiguities below it. A spelling packet can be pointed without additional information exactly on populations with a unique compatible start, or when a supplied observable distinguishes the starts. A known final profile also suffices by XOR with the displacement. Only when that endpoint is actually available may this be used.

[The Rust bridge](tests/origin.rs) checks both directions on 13,837 pointed gate joins and splits. This includes all 4,862 shapes over each of two ten-call words. It checks the unmarked-table inverse on all plane pairs and triples and selected rank-six tables. The largest observed actual-column entry was 96,000,181,965,805,427,232,165,965. The upper bound $3\cdot10^{10}\cdot55^9$ follows from the maximum per-step multipliers. Both need 87 bits. Uniform raw fields therefore cost 5,481 bits for one rank-six column or 345,303 for the complete table, before workspace. The bridge is an exact Rust comparison. The native packet circuit works directly, without a directed table or a bank of 63 ports.

## 3. From a Boolean record to a live rank-four executor

[Observer 24](peers/B24) separates minimum information, installation, update and readout. Its affine-register and in-place permutation bounds are contract dependent. Our joins use nonlinear products. The one-bit control rails of [Observer 26](peers/B26) provide a possible realization **if** the physical interface offers them.

Encode bit zero as profile 1 and bit one as 2. Use fixed actor names 3, 5 and 8. A command addresses one recipient, can present a held control profile repeatedly as a live actor, permits temporary excursions from the rails, and can reverse the schedule. The letter order in the table runs left to right.

| Flip condition | Word | Turns | Peak different recipient values at any stage |
|---|---|---:|---:|
| Always | `3` | 1 | 2 |
| Control $x$ | `x358x5x5x853x3` | 14 | 3 |
| Controls $x$ and $y$ | `x5x538x358y5x853y835y5y` | 23 | 4 |

The peak is the largest simultaneous image size at a single position in a word, including both original polarities. It is different from the union of visited states or the number of live Boolean wires. The [native rail controls](native/Rails.obl) verify the last two words and their exact reversals against a separating four-name panel. The [Rust turn test](tests/rails.rs) checks every control assignment, including pure constants through the rail values. Observer 26 proves sharp peaks on this one-recipient interface. We make no minimality claim about the expanded whole program.

**A clean reversible realization on the legal image.** Let the two child slots together hold 138 bits and the parent slot 69. For a Boolean circuit with $p$ products and $s$ XORs give each gate an initially zero rail. A product needs one double-controlled toggle. XOR needs two controlled toggles. Copy the $k$ data outputs by XOR into existing destination rails, then undo the computation in reverse order. This implements $(u,v)\mapsto(u,v\oplus f(u))$ on the data outputs and clears all temporary gates. The fixed schedule costs $2(23p+28s)+14k$ turns. The acceptance bit is computed and uncomputed. This transformation assumes an accepted request. A separately requested legality output costs another copy and a place to hold it.

For split, first XOR the packet's two children into blank slots. Next XOR their join into the occupied parent, clearing it. Reverse all letters for a clean join. The valid-domain inverse laws make both cleanups exact. Neither socket retains a hidden receipt. The Rust replay executes 694,496 plus 638,688 turns, **1,333,184 per direction** on each of the sixteen native root packets, including restoration of the original input and of every scratch rail. This is a literal rank-four turn simulation of the gate computation. The entire million-turn expansion is not a native source test. Its local words are checked natively.

The conservative reversible implementation reuses a blank workspace of $\max(12{,}352,13{,}364)=13{,}364$ gate slots. The two children, parent and public mode add $138+69+1=208$ slots. Including the two constant rails gives **13,574 profile slots**, or 54,296 directly stored binary coordinates at four coordinates each, plus the fixed actors, addressing and schedule. This intentionally avoids assuming free erasure at last use. A Boolean liveness budget cannot be substituted for this reversible workspace. Conversely those slots need not be stored between an accepted join and a later split once cleared. Only the 69-bit result and any required type information cross that boundary.

The rails are large enough for the following conversion only with explicit access.

* A supplied binary value already encoded on a live rail can serve as a control. At readout comparison against 1 separates 1 and 2. A literal profile actuator, routing and an initialized recipient are additional resources. A Boolean reading alone does not install a profile on a writable slot.
* On arbitrary raw rank-four profile inputs, Observer 26's stronger predicate acquisition theorem adds a fourth independent fixed name, using $1,3,5,8$. The three-name rail theorem alone does not provide that raw interface. A port carrying just a quotient of the value cannot split two cases still tied on every available test.
* At peak two a recipient remaining on the rails cannot perform the required general controlled action with these letters. With fixed actors alone the total profile transformation is linear. The nonlinear construction explicitly uses a **live** profile as actor. Neither the rank-six arithmetic circuit nor the turn simulator supplies physical sensors, line ports or an autonomous command source.
