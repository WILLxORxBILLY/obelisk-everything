# A three-block packet with observable sign parities

[Exact check](check.py) and [output](check.log). Run `python3 -I check.py` in this directory. Python 3.12.14 returned zero. This is an independent finite test using integers and fractions. It reads no other program or table.

## What was counted

Use the [cyclic registers](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/hardness.md#L19-L37) with nine elements in blocks of three, and the [indexed family convention](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Cover.lean#L7-L15). Take the triples $012,345,015,234,678$ with multiplicities $269,1,17,1,1$. Each triple uses all three register colors. The search chooses an uncovered counter and branches over every disjoint packet that hits it. Every feasible completion follows exactly one branch at each step. It checks all 36 final unit hits independently for each returned history.

The early history contains all nine $z$ and three $c$ packets. Every flat cover uses $678$ and either the complementary pair $012,345$ or $015,234$. Asking whether **any selected triple spans two blocks** gives 269 negative and 17 positive flat answers. This predicate survives any permutation of the copies of a triple. The multiplicities are a choice of instance. A record distinguishes the actual covers only when it retains sufficient packet identities.

## What the sign readings preserve

Use the [conditional fair glide model](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/prediction.md#L19-L30) on the 12 early events. Encode a negative glide by one. Record the three parities on $z_j,z_{j+3},z_{j+6}$ for $j=0,1,2$. The hidden bit $h$ is the parity of the three $c$ signs. Each visible triple occurs on 512 of the 4096 sign words, including 256 of each hidden value. Flipping any one $c$ sign is a bijection between them.

A product of distinct signs averages to zero on any such fibre unless its support is a union of the measured triples. Indeed, in a partially occupied measured triple flip one member inside the support and one outside. If the support contains an unmeasured member, simply flip it. Either action preserves the measurements and reverses the product. Thus all products of sizes 1, 2 and 4 average to zero, even if $h$ is also disclosed. The script independently computes every Walsh sum. Third moments can survive. Replacing one measured triple by a single sign, a pair or a four-sign product exposes a protected moment.

On the early branch the total minus-sign parity equals $T/2\bmod 2$ for signed sum $T$, and equals the XOR of $h$ with the three retained parities. On a flat branch the early word is empty and only the mixed-block answer remains. The two commands on flats are inert. They do not assert the presence of an early glide. With this response the derivative equals the curvature bit everywhere.

## The weight test

Keeping history and visible sign triple when present gives 294 contexts. Equal context mass gives $U=4/147$ and $r^2=16/21$. Equal history mass instead gives $U=1/287$. Counting every early sign word equally across histories gives $U=4096/(4096+286)$. Both alternatives preserve the conditional fair law within the early history and miss the crossing. The signed product check independently verifies the geometric coordinates. Matching them supplies no distribution.

Ignoring the $c$ signs destroys pivotality. If responses to an external command on flats are allowed, moving the eight pivots to four flat histories of each answer preserves even the full histogram of ordered answer pairs. It fails the local identification on sixteen contexts. This last control expressly changes the allowed response on flat histories.
