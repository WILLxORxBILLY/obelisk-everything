# 09A · A sharp reversible register for effective words

[Report 09](REPORT-09.md) · [Gate construction](src/joint.rs) · [Moving basis](src/frame.rs) · [Formal results](lean/README.md)

## 1. The experiment and the result

Use the [07A experiment](../blueprint-exterior/INDEX.md) and [08A coordinates](../blueprint-scan/PROOF.md). Work over the binary vector space $V$ of positive even dimension $N$, with the nondegenerate alternating form $B$ pairing adjacent positions starting at bit zero. A letter is any nonzero actor profile $a$. It acts where $B(y,a)=1$, sending $y$ to $y+a$. A word is effective when at least one nonzero starting profile survives every call. The empty word acts identically on nonzero profiles. Distinguish actual ordered actor words, even at equal duration and complete partial effect. Count each word once, independent of the number or measure of its successful starts.

**Theorem.** Let $H$ be a fixed horizon. Define

$$
I_r=\lfloor 2^r/2\rfloor,\qquad O_r=2^N-2^r,
\qquad G(0,r)=1,
$$

$$
G(h+1,r)=1+I_rG(h,r)+O_rG(h,r+1).
$$

Omit the last term at $r=N$. The exact minimum number of persistent states at an arbitrary cut of depth zero through $H$, without a depth input, is $G(H,0)$. A fixed binary port needs precisely $\lceil\log_2 G(H,0)\rceil$ bits. There is a polynomial construction of a single circuit for push and pop at that width. A command chooses the operation. Push takes the proposed actor as live input and can refuse. Pop takes no actor information and returns the removed actor. Operations are inverse on the indicated legal edges. There is no extra history receipt.

For $N=6,H=10$ the solution uses 56 bits. Its ordering differs from the conditional ordinals in 07B and 08A. The equality preserved here is equality of chronological histories, with the same actions, failed starts, legal extensions and exact undo. Preserving the numeric value of an older representation is a separate interface requirement.

## 2. Why rank determines the count

Write $W$ for the span of the previous actors, $r=\dim W$ and $d$ for their sum. If $x$ survives, the current profile is $y=x+d$. At every nonempty prefix there is a nonzero functional $\mu$ on $W$ such that the set of possible current profiles is **exactly**

$$
Y=\{y\in V: B(y,v)=\mu(v)\text{ for every }v\in W\}.
$$

At the root $W=0$, $\mu=0$, $d=0$ and zero is expressly excluded from $Y$. To prove the invariant, intersect the old set with the new hit equation and translate by $a$. On old rows the new values are $\mu(v)+B(a,v)$. On the row $a$ the value is one because $B(a,a)=0$. The hit excludes zero before and after translation. Conversely subtracting the same $a$ from a profile satisfying these new rows gives an old profile satisfying the hit. This proves exactness, including the root transition. The last actor witnesses that the updated functional cannot vanish.

An actor in $W$ is legal exactly when $\mu(a)=1$. At positive rank half the span satisfies this, since translation by the last actor exchanges the two halves. At zero rank there are none. For $a\notin W$, prescribing value one on $a$ is consistent with the old rows. Extend the resulting functional to a basis of $V$ and use nondegeneracy to obtain $y$. The hit makes $y$ nonzero. Thus **every** outside actor is legal. The two classes have sizes $I_r,O_r$ and move to ranks $r,r+1$ respectively. They never count actor zero.

These facts justify the recurrence by induction on remaining length. The singleton counts the existing prefix itself. It is an address for an already legal cut and supplies no operation or rule to stop. Equal rank is enough to count continuations. It is inadequate to **name** the legal actors. After $1,4$ the actor $5=1+4$ misses every survivor. After $1,16$ actor $5$ is outside and legal at the same rank. This distinction explains why the circuit reconstructs a moving frame.

The full effect follows from the address. A start $x\ne0$ survives exactly when $x+d$ satisfies the recovered rows and is nonzero. The output is then $x+d$. Reindexing a population by an exact bijection on words preserves count, count parity, sums of supplied weights, reachable support and universal tests over a declared support. This single-word register stores no population, distribution or physical starting profile. No legal history is removed on the basis of zero mass.

## 3. Name and recover the actor without a table

Start with the standard basis $E$ of $V$. Maintain an ordered basis whose first $r$ columns span $W$. Express the current functional as the bits $\mu(E_i)$ for $i<r$, zero elsewhere. Write $a=Ec$ with the low bit at position zero. Use this deterministic order.

* **Inside.** All coordinates above or equal to $r$ vanish. Select the lowest set bit $p$ of $\mu$. Remove coordinate $p$ from $c$ to get a digit in $[0,I_r)$. Inverse decoding inserts the unique bit that makes $\mu\cdot c=1$. Inserting a provisional bit and toggling it on a miss implements that inverse. There is no inside digit at the root.
* **Outside.** The integer $c$ is at least $2^r$. Subtract $2^r$ to get the digit in $[0,O_r)$. Add it back to invert. No digit of this kind exists at full rank.

Compute the ambient actor $Ec$ directly. Inside preserves the basis. Outside chooses the lowest $j\ge r$ with $c_j=1$, replaces column $j$ by $a$ and then swaps positions $j,r$. This is invertible since $c_j=1$. Precisely the old first $r$ columns followed by $a$ span the updated space. The old functional bits toggle by $B(E_i,a)$ and a new constrained bit is one. Update $d$ by adding $a$.

Push has an additional problem. Its proposed actor $u$ arrives in ambient coordinates before any prefix data has been decoded. Initially $b=u$. Keep $Eb=u$ during decoding. At a replacement, before swapping, set

$$
b'_j=b_j,\qquad b'_i=b_i+b_j c_i\quad (i\ne j).
$$

Indeed, summing the new columns against these coefficients cancels the extra $b_jc_i$ terms, leaving the old sum. Apply the same swap to the new coefficients. This also covers $j=r$. No inverse matrix, chosen start, input word or basis arrives from the caller. After the last active step $b$ is exactly the coordinate vector to test and encode. These chart conventions merely order the existing alternatives.

## 4. One address, both updates

At a node with $h+1$ calls available put $s=G(h,r)$ and $t=G(h,r+1)$ where needed. Zero denotes the current prefix with empty suffix. For a nonempty suffix use the following local addresses.

| Next step | Digit | Child address | Local address |
|---|---|---|---|
| Inside | $0\le k<I_r$ | $0\le j<s$ | $1+ks+j$ |
| Outside | $0\le k<O_r$ | $0\le j<t$ | $1+I_rs+kt+j$ |

These exhaust the positive integers below $G(h+1,r)$ without overlap. Subtract one, compare with $I_rs$, subtract that quantity on the outside branch, then take quotient and remainder by the proper stride. The quotient names the actor. The remainder descends to the next node. This computation selects a single stride and class from the actual residual. It never constructs a list of per-actor, per-effect or per-history intervals.

Induct on $h$. The only address at height zero is zero. The partition and actor bijections above give a bijection from legal words at every height to the consecutive addresses beginning at zero. Because previous choices and strides depend only on their prefixes and the fixed horizon, each address equals the sum of its edge contributions, the displayed local addresses with $j=0$.

**Push.** Scan the input, preserving the basis and fresh coordinates when the residual is zero. Capture $s,t,I_rs$ on the first unused slot. If all slots were used, refuse. Otherwise encode the proposed actor, refuse a miss, and add its edge contribution to the input address. The prefix terms remain unchanged.

**Pop.** Refuse at zero. During the same scan retain the most recent live residual and the corresponding decoded ambient actor. The final live residual has child remainder zero. It equals the final edge contribution exactly. Subtract it from the input address and return the captured actor. In particular, deleting the final digit requires neither a prefix sum table nor a second ranking pass. Replay of that actor restores the original address.

Refuse either operation on addresses at or above $G(H,0)$. At depth ten a new push is unavailable. In the common physical interface the unused actor pins for pop are tied to zero and any other setting is rejected. Invalid data outputs carry no guarantee. The refusal flag itself is defined.

**Lower bound.** From any two distinct words, repeated pops expose a different actor or a different first refusal. A single state in a deterministic decoder cannot produce both transcripts. This forces at least one distinct state per word without a clock or history side channel. The constructed bijection attains the bound. Even with a free phase, length ten alone already contains more than $2^{55}$ words. The aggregate fits at the same binary width.

## 5. Bit cost and compilation

Take $H\ge1$ and $b=\lceil\log_2 G(H,0)\rceil$. The zero-horizon case has a singleton state. Every node has at most $2^N-1$ children. Induction gives $G(h,r)\le 2^{Nh}$, so $b\le NH$. The total child count $I_r+O_r$ is nonincreasing in $r$. From constant base counts it follows inductively that $G(h,r)$ is nonincreasing in $r$. Indeed all child weights at rank $r$ are at least $G(h-1,r+1)$, and all at $r+1$ are at most that much. The counts are nondecreasing in height by inclusion. Thus all required counts fit in $b+1$ bits, allowing a threshold equal to a power of two.

Use an internal arithmetic width $L=b+N+1$ in the general family. This covers speculative shifts, thresholds and carries. The $O(HN)$ count entries can be generated by binary shifts, subtraction and addition since $O_r=2^N-2^r$. This takes $O(HNL)$ bit operations. At a given height the rank is one-hot. Each bit of the two strides and the skip value is an XOR over selected rank wires. The cost is $O(NL)$ per slot. A comparison with a selected subtraction costs $O(L)$. The quotient is less than $2^N$. Restoring division tests the stride shifted by $N-1$ through zero, subtracting when possible. If $0\le x<2^{i+1}s$, after this test $0\le x'<2^i s$. At the end this gives the unique remainder below $s$ and all quotient bits. The final push product uses at most $N$ masked shifts and additions. A pop needs one subtraction. All live dividends have positive divisors. Unused alternatives are masked.

A matrix-vector product, all old pairing bits, replacement, transport and all swaps require $O(N^2)$ gates per slot using one-hot masks and shared column sums. The total gate count is

$$
O\big(H(NL+N^2)\big)=O(H^2N^2).
$$

This is polynomial in dimension and actual horizon, not in the logarithm of a binary-encoded horizon. Enumerating the acyclic gates takes polynomial time, including the logarithmic cost of writing wire indices. The argument does not require common-subexpression elimination. The working data of a sequential scan need $O(N^2+L)$ bits beyond public constants if trace outputs are streamed or omitted. The supplied straight-line evaluator can retain every named wire. Neither execution memory nor the optional diagnostic trace is bounded by the seven-byte persistent cut.

**Concrete arithmetic.** For six bits and ten slots [the exact table](evidence/counts.csv) gives $G(10,0)=70{,}964{,}974{,}101{,}017{,}809$. Even $32G(9,0)=68{,}780{,}329{,}892{,}412{,}800<2^{56}$. Thus every trial and active address fits 56 bits. Addends on an accepted push are nonnegative and their total is an occupied address. All taken subtractions are nonnegative. Discarded speculative differences are unsigned and their carry is the comparison result. At each stage the retained difference is at most the input residual, justifying the unused high bits cleared by the emitter. Overflow on a masked branch cannot change a legal output. The implementation checks bounds at generation and the [Lean arithmetic](lean/README.md) proves the rank-six inequalities.

The rank-six source uses 77 scalar counts in the construction, including base and terminal rows. It folds the constants into gates. No model input provides a count, table key, actor sequence, start, duration, offset or basis. The original language supplies the binary primitives `change` for AND and `other` for XOR. One constant and XOR give negation. A switch on bit $p$ between $x$ and $y$ is $y\oplus p(x\oplus y)$. Arithmetic, quotient tests and row operations are combinations of those gates. The address order is a representation choice. No new selector, word, scheduling principle or automatic execution has been added.
