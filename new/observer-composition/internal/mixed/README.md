# One mixed question saves a call

[Report 34](../../REPORT-34.md) · [Verification in the actual coordinates](verify.py) · [Two finite trees](tree.json) · [Other sign](other.json) · [Patch witnesses](patches.json) · [Lean](Mask.lean) · [Replay](verify.sh)

Keep the stronger evidence rule. Actual polar hits on their own must determine $B$. Actual role responses then establish $Q$. The promise, addresses and unit prices are exactly those of 34. There is no extra query type.

## Sharp conditional prices

Take the following opening. Read the five polar entries of $a=e_1$, take the first hitting axis $c$ and read the four remaining entries of $c$. This is nine actual scalar calls including a genuine hit. Reading them in partner-search order gives the identical data. The first role question is $Q(a)$. Any following polar or role address is allowed.

**Theorem.** Among all continuations of this opening the exact worst-case price is **28**, including the opening. If the very next reading must be $Q(c)$ the sharp price becomes **29**. The 28 construction also works from the start without a promised opening. Only the conditional lower bounds use the opening restriction.

### Upper bound

Compute the four residual axes by the elimination in 34. Write $R$ for the restriction of $Q$ to their span, and $w$ for the first residual axis. Put $t=Q(a)$. Instead of spending a call on $Q(c)$, measure
\[
 \beta=Q(c+w)=Q(c)+R(w).
\]
In proof coordinates put $S(z)=R(z)+tB(w,z)$. The total sign is plus. Hence
\[
 \operatorname{Arf}(S)=\operatorname{Arf}(R)+tR(w)
 = tQ(c)+tR(w)=t\beta .
\]
The shift identity follows by translating the variable by $tw$ in the signed sum. In particular $S$ can be minus. Use the corresponding verified four-plane tree. At fixed $t,\beta$, the map back to $R$ is the same shift and $Q(c)=\beta+S(w)$. There is no ambiguity.

Each role node in the tree asks for $S(z)+eS(w)$ for $e=0,1$. With $k=t+e$ in the binary field, request the **single** actual role of $z+tw+kc$ and XOR its reply with $k\beta$. Expansion gives
\[
 Q(z+tw+kc)+k\beta
 =R(z)+tB(z,w)+tR(w)+kR(w)=S(z)+eS(w).
\]
Only the actual label on the left is evidence. A zero second field in the serialized node means $e=0$, a negative one means $e=1$. The first residual axis has local address 1. The two unused cases with a constant request are omitted. A positive second field denotes a polar call on the two stated residual addresses. Map both back to the original frame before asking. This is an addressed decision tree, with no assumption that moving a physical operand by that map is free.

The [search](Find.cpp) produces trees of 597 and 407 records. Each trial uses at most ten local calls, exactly four of them positive polar calls that already isolate the residual law. Add seven more actual hits indexed by sign and the four sorted positive addresses, with no hidden chart or target in the lookup. The initial pivot hit makes twelve. As in [the direct variant](../lift/all.py), the [patch generator](extend.py) uses the unique compatible local law to prepare witnesses offline. The [independent verifier](verify.py) discards this law field entirely. On each original-coordinate run it intersects just the twelve actual equations over all 13,888 possibilities, then intersects just the actual role measurements at that law. It also deletes every delivered hit individually. This avoids trusting a coordinate transformation, issuer order, or search routine as evidence.

The price is $9+2+10+7=28$. The finite check covers 499,968 pairs, 496 frames, 90 observed patch keys, 57,040 ordered proof lists and 684,480 single deletions. There are 338,272 worst inputs for this tree. The two local trees store eight bits of local address fields plus one discriminator for the role type and two ten-bit successors (including special values) per node in a simple common layout. The patch outputs alone take $90\cdot7\cdot12=7560$ bits before addressing. These are control descriptions. The 28 procedure has no measured turn or scratch optimum and no claim of a native 28-contact graph. The signed optimum and the thirty-contact staged network remain independently implemented.

### Lower bounds

Choose an input slice with $B(a,e_2)=1$, all eight cross entries zero and $Q(a)=0$. The nine scalar opening calls then include eight misses. The residual ranges over all 280 plus pairs. The bit $r=Q(c)$ is independent and unrestricted. For any future address decompose it into plane and residual parts. A polar request is constant or asks a residual polar question with possible answer complementation. This matters because the hit branch is free in the relaxation. A role request costs one and, up to a known constant, gives $R(z)$ or $R(z)+r$. All 560 possibilities have to be distinguished.

Give every polar hit cost zero. The remaining queries still cost one. [Lower.cpp](Lower.cpp) evaluates the truncated recursion in [the rank-four proof](../game/README.md) at seven, allowing both orientations of every polar split and both variants of every role request. Values at a fixed law may optimistically use arbitrary binary splits. The result is at least seven. Thus one branch costs at least $8+1+7=16$ in misses and roles. All twelve required actual hits occur on that same branch in addition. This yields 28.

If $Q(c)$ is also read directly, choose its value zero. Now the remaining 280 possibilities have only ordinary role queries and either polarity for polar questions. [Direct.cpp](Direct.cpp) gives the same seven bound in this smaller game. The extra paid read raises the lower bound to 29. The construction in 34 attains it.

**Separate reduction of the seven.** Hide the independent bit until the first masked role call. At that call force the answer zero after the known constant is removed. This costs one and spends the freedom in $r$ by setting it to the requested residual value. It does not restrict the residual population at that node. Every subsequent masked call is an XOR of two role values. Even allowing arbitrary such XORs from the beginning, [Expanded.cpp](Expanded.cpp) proves a lower bound of six. A branch that never uses the bit cannot distinguish its two possibilities. [Mask.lean](Mask.lean) formalizes this reduction for any Bellman lower potential, including the case where the first masked question depends on the previous transcript. Constants are allowed. A known role complement only exchanges equally priced children. The finite value six and the corresponding seven in the direct check are separate computations.

**Why the finite checks suffice.** A set of possibilities is represented by a bit mask. Every informative split decreases its size. At a polar question both orderings are considered. At a role question both branches cost one. To check a lower bound capped at $c$, a child needing at least $c$ after adding its own charge disqualifies that improvement without testing the other child. Nonconstant tests always distinguish some cases, and one unit is necessary on a two-world set. At a fixed polar law all actual polar answers are constant. The binary leaf bound is then valid even if no available role split balances the worlds. The caches in Lower and Expanded may substitute a set obtained by a common invertible change of four coordinates, and in Lower a uniform flip of the extra bit. Such maps permute the question families, preserving the prices, including both polar orientations. The cache only needs equivalent representatives, with no assumption that it finds an entire orbit. No finite recursion here supplies a lower bound of 28 on arbitrary openings.
