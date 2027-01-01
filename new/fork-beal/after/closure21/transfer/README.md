# 21T · One paid sign or two free readings

[Main report](../REPORT.md) · [Native expression](Gate.obl) · [44 rows and masks](data.json) · [Replay](check.py) · [Receipts](check.log)

This is a new test on the actual completed service language. Mathematical notation and finite search below are explanatory mathematics. No names or operations are added to the dictionary.

## 1. What the record forced

**Definition and admitted cases.** Use [Blueprint 24 §§2–3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c1f933a5861ad81c6aa9864153a18506f087e9bc/new/blueprint-transfer/REPORT-24.md) and [Entropy 41's history charge](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc825ccfdf9ec7c90484b1b83bf0a92663ba313a/new/entropy-geometric-frontier-20261228/rollback/Charge.md). Fix the terminal cut after nine committed calls. Begin at grade 128. Use each of A,B,C,D twice with the positive guard at each hit and the required E miss after four hits. The actor grades are 36,96,67,99,100. The replay rebuilds legal words recursively using the original alternating comparison and checks every word and sign against [the 41 ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc825ccfdf9ec7c90484b1b83bf0a92663ba313a/new/entropy-geometric-frontier-20261228/rollback/ledger.json). Order is lexicographic, indices start at zero.

**Record and request.** The current grade is always 128. Write its constant observation as `blank`. First ask for the negative bit $s$ of the ordered signed return. Equivalently ask for the joint claim that the eight successful factors give negative identity under the declared history guard. Each unordered actor inventory is identical. The miss is part of the history and supplies no signed multiplication. Sorting the four pairwise anticommuting successful actors gives inversion parity since their square signs cancel. Independently the native target side multiplies the actual eight signed literals in order. All 44 products have grade zero and phase $2s$. Each orientation cancels because that actor occurs twice.

**Force.** The first grade collision is (0,3), `AACBEBDDC` versus `ABBDECADC`. The attained fibre gives Both with least false 0 and least true 3, while the absent fibre gives Neither. `derive` returns the same twin. A free formula from grade alone is impossible.

**Successful repair.** Let $R_{iL}$ denote the reading for letter $L$ at slot $i$, counting the stationary E at slot 4. The encoder may use these readings from a protected history before discard. The arithmetic is binary. The following sums were found by exhausting the span of available readings and testing separation on the joint answer.

$$
U=1+\sum_{i\in\{0,1,2,5\}}(R_{iA}+R_{iC}),
$$
$$
V=1+R_{0A}+R_{0C}+R_{1B}+R_{1C}+R_{2B}+R_{2C}+R_{3C}+R_{5A}+R_{5B}+R_{6A}.
$$

On all admitted histories **$s=UV$**. The four cells with $U+2V=0,1,2,3$ contain respectively 4,20,4,16 rows and force 0,0,0,1. The native list form of `force` numbers classes by first appearance. For `[u,v]` this happens to be the order $U=V=0$, $U=0,V=1$, $U=1,V=0$, $U=V=1$. The two middle answers agree. `derive` gives a one-product decoder. The two readings use 18 `other` occurrences, and the one-bit answer uses one further `change`.

## 2. What it did not force

* **The installation.** The 32 slot indicators are supplied at formation. For a given slot exactly one of A through D is true. Their sum already supplies the declared unit. These columns encode order. With only aggregate counts or grade, the (0,3) twin survives every deterministic computation. The independent `enact` calculation is the verifier target. A supply of the resulting signed product, an executable history-indexed multiplexer, or arbitrary new `read` columns would change the encoder tariff. The cost results concern named acyclic `other` and `change` terms on the stated columns, with shared nodes counted once.
* **Actual action.** The formula computes the formal negative bit on a faithful history. Equal data from a detached controller still give equal outputs. Late flips, substituted actors or failure to commit E cannot be authenticated in this test. Blueprint 24's occupied transfer, protected sample and two-disturbance demands are separate contracts. The terminal grade and formal sign are insufficient for those demands.
* **Support.** On just the attached sixteen words with four distinct outward letters, the single linear mask 1275201 suffices. `thin` verifies it and fails on the broad language. The six-word obstruction below requires the broader support. No weights, phase clock, or scheduler enter.
* **Continuation.** For successive independently authorized complete blocks, the relative sign updates by XOR because both signed products are central and grade returns. The replay checks all 1,936 ordered pairs. This is a conditional repeated-block service, not an inference that the gate will start again. Change the next request to destination-only undo through the root. Now require $(s,\mathrm{reverse}(w))$ including E and stopping. The one-bit sign fails at (0,1), and the two-read code fails at (0,19), `AACBEBDDC` versus `ADDBEBACC`. The latter differ already on their second pop. A binary pop discriminator in this fibre, `slot0bit1`, is also free. `covers` tests the complete sign and all eight two-bit actor labels together. E has its fixed position.

## 3. Exact minimum repair

**Least nonaffine obstruction inside this bank.** Take rows 0,1,2,3,34,35. Across the six indicators of any slot-letter query the sum is zero modulo two. Exactly one return is negative. Hence no affine column equals the sign or its complement. This also precludes any one-bit affine code with any decoder. These six are minimal in this data. A smaller obstruction to solving the affine equations would be an even set of size two or four summing to zero on all readings and to one on signs, by elimination of the inconsistent linear system. The 44 inputs are distinct and the replay checks all pair differences. For each of the 628 distinct differences the sign difference is unique. This excludes every four-row obstruction.

**All sizes, unrestricted shared products.** Demand all $m$ sign bits on $m$ independently chosen copies of this bank. Keep the grades. The encoder may mix slots of all copies, and later gates may use earlier products. Let $w$ count additional binary readings, $k$ count distinct paid products in their formation and let the decoder be unrestricted on the attained code. The exact region for budgets is

$$
w\ge m,\qquad w+k\ge2m.
$$

All $2^m$ answer vectors occur. To prove the second inequality, take the conjunction of all requested negative bits. Any decoder for it can be extended arbitrarily to all $w$-bit records. Its multilinear polynomial has degree at most $w$. Treat the encoder's $k$ products as independent variables, so every exposed bit is affine in those variables and the inputs. Eliminate the product variables from last to first. After multilinear reduction each substitution raises degree by at most one. Thus degree at most $w+k$ suffices on the promised cases. But this conjunction has odd sum on the Cartesian power of the six-word witness. Any monomial of degree below $2m$ has degree at most one on some copy. Its sum on that copy is even, so its joint sum is even. This proves the claim including cross-copy sharing. For attainment emit $UV$ in $\min(k,m)$ copies and $U,V$ separately elsewhere. With paid decoding the remaining copies use one more product each. The same conjunction argument starting from the $m$ final outputs proves $m$ total products are necessary.

More generally a nonempty finite binary table's least polynomial degree for a specified answer equals the least $d$ for which no subset of rows has odd answer sum and even sum on every monomial through degree $d$. This is exactly consistency of the interpolation system over the binary field. For independent nonzero targets the degree of their conjunction adds. Multiply the interpolants for the upper bound and take Cartesian products of the obstruction sets at degree one lower for the converse. A degree-zero nonzero factor may use one positive row as its witness. Thus the lower bound on $w+k$ survives without these word labels whenever independent witnesses exist. Attainment here uses the explicit two-form factorization. Diagonal repetition of one and the same word instead requires just one sign bit.

**Tight cost of changing the question.** Every terminal word must be distinct under the stronger undo request, since its output sequence identifies it. Six bits are necessary. There are three different optimizations.

| Formation contract | Initial bits | Further bits | Total | Products | XOR occurrences |
|---|---:|---:|---:|---:|---:|
| Choose the joint code from scratch | 0 | 6 | 6 | 0 | 35 |
| Preserve the one-bit sign | 1 | 5 | 6 | 1 | 49 |
| Preserve a minimal-width affine sign record | 2 | 5 | 7 | 0 | 40 |

The second row needs five more bits behind the 28 positive words. The third needs five behind the largest cell of **every** optimal affine two-bit repair. Here is an exhaustive certificate for the universal quantifier. The span of the slot columns has dimension 15 and contains one. Because sign is nonaffine, the decoder on two bits must be nonlinear, so one of the signs is the isolated corner of a Boolean square. A missing corner would allow affine interpolation on the remaining three. Translate the two inputs so the isolated corner is 00. The two affine readings must both vanish on every row of that sign and have union of supports exactly its complement. On the 28 positives only zero vanishes identically. On the 16 negatives exactly 32 columns do. Among their unordered pairs exactly 24 cover the complement. All have sorted cell sizes 4,4,16,20. This proves the lower bound even if nonlinear appending is allowed.

All three upper bounds use the masks in [data.json](data.json), bit zero indexing the first column, with slots 0,1,2,3,5,6,7,8 and A,B,C,D in each. `keep` masks are complemented. `joint` is standalone, `paid` appends to sign, and `append` appends to $U,V$. Each signed history is reconstructible by the first-appearance decoder. The emitted native program checks all three joint decoders and every attained sign at each. These are prices for making the record at this cut. They do not pay for a hardware decoder, acquiring the slots, storing a table, or executing subsequent transfers. A different consumer may retain the encoded history privately and expose a coarser public view.

## 4. Next irreducible reduction

If the two affine bits were kept and the formation columns were discarded, **no** further computation on those bits alone supplies the five additional distinctions. The seven-bit option presumes access before discard. An online implementation that must audit every prefix needs its own guard, protected access and continuation proof. This terminal test provides no free inverse, no physical custody and no complexity-class conclusion.

From this folder, with absolute paths as in the [parent verification index](../README.md), run twice.

```bash
set -o pipefail
python3 -IB check.py "$REPO" "$BIN" | diff -u check.log -
```

The script reads three pinned Git objects, checks their digests, regenerates the program and tables in memory, checks the installed executable and evaluates a program with the opposite mode appended after every judgment. It requires unchanged bindings and evidence, all 153 original judgments passing, and all opposite judgments failing. The entire harness contains 134 `other` calls, 352 `enact` calls for target construction and sign access, and one `change` with checker sum one. The all-size lower bound is a written proof. The finite certificates and native evaluations are exact checks.
