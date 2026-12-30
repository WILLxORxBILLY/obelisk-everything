# A finite cap for every fixed number of colors

**Structural counterexample on a different promise.** For each $c\ge2$ there exists an explicit promise of visible histories for which **all ordinary polynomial-time questions** give $h(k)=\min(c,2^k)$. A single two-input panel keeps all independent lists within this cap. No polynomial-time question recovers the hidden bit everywhere. This shows that joint access, composition, ordinary padding and the list criterion by themselves cannot eliminate an intermediate finite cap.

The inputs here are synthetic. These histories have no supplied polynomial-size witness for their next color. The result says nothing about whether a finite cap occurs on the unique-extendible-prefix CNFs.

[Actual CNF profile](../../CAP.md) · [Repeated list criterion](../../LISTS.md) · [Lean proof](History.lean) · [Axiom reports](History.log)

## 1. Visible data and hidden answers

Fix a sequence $s$ in an alphabet $[c]=\{0,\ldots,c-1\}$. At width $k>0$ the visible input contains an integer $n$, the length-$n$ word $s[0:n]$, and an arbitrary table $T:[c]\to\{0,1\}^k$. The promise checks only agreement of the history with the prefix of the fixed sequence. The answer is $T(s[n])$, using the next color. Different inputs may be chosen independently, including repetitions.

One encoding uses Elias gamma headers for $k,n+1$, then $n$ fields of $b=\lceil\log_2 c\rceil$ bits followed by $ck$ table bits in row order. Its length is $g(k)+g(n+1)+bn+ck$, where $g(t)=2\lfloor\log_2t\rfloor+1$. Optional independent zero padding of length $p$ adds $g(p+1)+p$ bits. The observation can always choose to ignore padding, and the lower bound already holds at $p=0$.

## 2. Force one common record with all colors

Enumerate the jobs $(k,T,Q)$, where $Q$ is any fixed finite list of deterministic polynomially clocked Boolean programs on the whole encoding. Use all descriptions, all positive polynomial clocks with positive integer coefficients sufficient to dominate the running times, and a fixed default Boolean result at timeout. This countable enumeration can be made effective. Interpret the reply as a natural number bounded by $2^{|Q|}$. No common running-time exponent or common bound on the number of questions is needed.

Use a schedule visiting each job infinitely often. At step $n$, run the scheduled job $i$ on the already written prefix with its assigned table. If the reply is $r$, set

$$
s[n]=\#\{j<n:\ \text{job at }j=i,\ \text{reply at }j=r\}\pmod c .
$$

This specifies a computable sequence. Evaluation uses a finite machine clock at every step, even for a program attempting to simulate the history construction itself. The execution time used to define $s$ has no polynomial guarantee. Only the individual observations face their prescribed clocks.

Some reply recurs infinitely on each job. Along those visits the next color cycles through all $c$ values. Thus every prescribed table has one common reply realizing all its entries at arbitrarily large lengths. The witnesses for different colors can have different lengths. The converse upper bound uses the visible table itself as a $ck$-bit record. Choosing $T$ with $\min(c,2^k)$ distinct entries proves the profile. Already for $k=1$ a table containing both bits precludes an exact fixed polynomial-time answer.

## 3. One pair observation suffices

For two one-bit inputs $X,Y$, emit the $c$ entries of $T_X$, a bit saying whether $n_X<n_Y$, and a final bit which is zero unless that strict inequality holds. In the strict case the history of $Y$ visibly contains $s[n_X]$. Use that symbol to read the corresponding entry of $T_X$. The output width is $c+2$. This is a fixed polynomial-time operation on the ordinary input strings, without an oracle for $s$.

Take all $m^2$ ordered pairs of a length-$m$ list, including the diagonal. Every input shorter than some other input has its answer exposed. Every longest input uses the same unknown next color. The record therefore determines a table of at most $c$ possible answer vectors. Its columns for shorter inputs are constant. Each remaining column contains its own exposed table. This works simultaneously at every $m$ with the same pair test, even when different lists sharing a record have different maximum lengths.

For the matching lower bound choose an arbitrary list of $c$ target words of width $m$. Make these the rows of one table. Project its columns into $m$ one-bit inputs with the same visible history. All the pair replies now depend only on the columns. By the diagonal argument every prescribed word occurs together on the same record, even if a further fixed finite polynomial-time observation on the whole list is imposed. Such an observation composed with the split map at fixed $m$ is among the clocked jobs. The worst support is exactly $\min(c,2^m)$.

For instance, with $c=2$ take the rows $0101$ and $1010$. All ordered comparisons between equal-length inputs have the same last two output bits $00$. The two possible answer vectors are complements. Appending fixed extra histories cannot force the next symbol of arbitrarily long equal-length lists to be visible.

## 4. Closure and cost boundary

* A fixed change of target alphabet postcomposes the table. Splitting a width-$m$ table copies its history to each one-bit column. Packing an arbitrary nonempty list uses a longest visible history and the previous paragraph's $c$-row table. The new answer is exactly the old list of answers. Packing needs no access to an unseen symbol.
* At fixed $m$ all these transformations preserve polynomial time. Even with variable $m$, the pair transcript has exactly $(c+2)m^2$ bits and the packed object has $g(m)+g(n_{\max}+1)+bn_{\max}+cm$ bits before padding. Fixed polynomial-time adaptive compositions, including tests after padding or with added constants, are themselves clocked observations when their total time is polynomial in the original input size. An unbounded transcript may not be treated as a single constant-size lookup.
* For a fixed layout of lengths, the table and length flags are affine or constant. On arbitrary well-formed symbol fields, a shorter input's selected bit can be formed with a binary tree on the $c$ valid symbol codes. Suppress unary branches and use $u\oplus z(u\oplus v)$ at each binary branch, for $c-1$ paid products. Thus duplicating these trees gives a construction using $(c-1)\#\{(i,j):n_i<n_j\}$ products before free decoding. This is a construction count with no optimality claim. On the actual promise at a single fixed length layout all histories are constants, so a nonuniform layout-specific circuit can instead hardwire the relevant indices and use zero products. The uniform input parser and variable-offset queries are not declared free. A decoder applied only to the recorded bits can return the $c$ rows, with no further paid gates under the [original convention](../../../ALGORITHM.md).
* A simultaneous change of the promise to a different problem would need a separate proof preserving its witness structure. The history model cannot justify either direction of a complexity separation.

## 5. Machine check and scope

[History.lean](History.lean) takes $c>0$ and a sequence of bounded jobs. The schedule uses the first coordinate of Lean's natural-number unpairing. `clock` verifies the online recurrence, `recurs` the infinite response class and `rainbow` the cyclic next colors at arbitrarily large lengths. `prescribed` checks the lower bound for every included job. `fits_record` and `at_most` check the single-table upper bound for arbitrary independent lists. `list_lower` checks the simultaneous lower bound for a further observation whose split is included. The computability of the stated enumeration, the encoding costs and the specialization to clocked polynomial-time programs are written arguments. The Lean declarations impose no runtime assumption inside the recurrence.

Run in this directory with Lean 4.36.0 at `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` on `PATH` and mathlib at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.

```sh
sh verify.sh /path/to/mathlib4
```

The fresh local run used `/workspace/scratch/leancheck/mathlib4` and `lean -j2 -DwarningAsError=true History.lean`. Exit status was zero. All seven reports in [History.log](History.log) use only standard dependencies. No admitted theorem or native decision shortcut was used.
