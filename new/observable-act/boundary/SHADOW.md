# 01 · A silent event can make its own durable record

## 1. What is forced

The earlier [24-pair obstruction](../Atlas/README.md) concerned the target X alone. Reopen the cases, retain one other operand W, and require each actual command to turn both by the same F18 actor. No new algebra word, transcript bit or external clock is used. **A single existing basis root suffices.** On the first silent E, the unchanged X is accompanied by a necessarily moving W. An explicit two-product read of W detects the event at every later cut, regardless of the number of intervening paid operations.

[Formal argument](Receipt.lean) · [Native turn program](data/Shadow.obl) · [Core repair](data/resident.core.json) · [Full search](receipt.py)

Use the original [form](../Atlas/src/contract.json), X=128 and A,B,C,D=36,96,67,99. These span a nondegenerate 4-space V since their comparison matrix has zeros on the diagonal and ones elsewhere, and its square over the binary field is identity. E=100=A⊕B⊕C⊕D. For coefficients r=(a,b,c,d) in that basis define

    Q(r) = Σ rᵢ ⊕ Σ_{i<j} rᵢrⱼ
         = (a⊕b)(a⊕c) ⊕ d(a⊕b⊕c) ⊕ b ⊕ c ⊕ d.

The polar form of Q is B on V. This is the unique quadratic refinement on this space assigning one to each paid actor. It is a derived read, with no identification with another installed global charge. The five nonzero zeros are E and its four sums with a paid actor. Each two distinct ones compare positively, as direct substitution shows. Take W=64=E⊕A. Then Q(W)=0 and B(X,W)=1.

Every co-turn preserves B(X,W), by expanding both updates and cancelling the two equal cross terms. For an actor u in V,

    Q(Tᵤ W) = Q(W) ⊕ B(u,W)·(1 ⊕ Q(u)).

Thus every Q=1 actor preserves the mark. For a nonzero Q=0 actor s silent on X, B(X,W)=1 ensures W is neither zero nor s. If the mark is still zero, the five-point property forces B(s,W)=1. The same F18 turn fixes X and changes W. Q becomes one. Veto further silent services while Q is one. Induction proves the mark equals whether service occurred for **every finite path**, including arbitrary interleavings of Q=1 actions. In [Lean](Receipt.lean), x is the four current comparisons with X, w is the coefficient vector of W. The variable seen is ghost state only. The gate uses mark w. The initial vectors are 5 and 14. The reduction from the 8-coordinate form and roles is additionally checked by the Python and .obl inputs.

## 2. What is supplied

The common command is a real added coupling. Two independently callable turns could affect W without contacting X. The theorem detects the shared command under that coupling, and cannot distinguish two mechanisms with identical effects on every observed operand. A silent attempt ignored everywhere remains invisible. The act here is stationarity **on X**, not global inactivity. The fresh root is consumed as working memory, so simultaneous use as an independent unchanged reference would need separate provision.

* Strip co-turn routing. [NoCoupling](data/NoCoupling.obl) omits the update of W at E. AACB and AACBE then coincide.
* Strip the veto. [Replay](data/Replay.obl) compares AACB with AACBEE. A double turn erases its own evidence. Core [closes on two classes](data/steady.core.json) for Q-preserving actors but needs [sixteen](data/unrestricted.core.json) when unrestricted E can be used in the future, including the zero vector.
* Strip historical access. [Twins](data/Twins.obl) compares AACBEBC with AACBEBDDC. The adjacent D pair cancels on **all 256** possible co-turned roots. Even the full resulting transformation cannot reconstruct those two issuances.
* Strip the five-point hypothesis. In the orthogonal direct sum of two such spaces put W and s in different summands, choose X hot on W in the first summand, and both W and s nonzero singular. Then s misses both. More generally, for a permitted singular menu the exact one-step condition is B(s,W)=1 for each reached pending pair. If every ambient X with B(X,W)=1 and B(X,s)=0 is allowed, separation of distinct nonzero singular vectors by positive comparison is necessary as well as sufficient for this universal argument.

## 3. Minimum repair

[Algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5916a44cee81ec9ebc35de7abfbc3126b5c01e90/algorithm-20261223/ALGORITHM.md#L1283-L1336) is applied before choosing W. X-cases are all 251 locally generated prefixes and the same prefixes with E erased, deduplicated to 431. S initially contains the target grade, T is factual E issuance, allowed constructions are fixed co-turns and final comparisons, and cost is carried operands followed by fixed linear probes and Boolean products, accounted separately. The erased controls include continuing after an omission. They are more demanding than the viable language alone.

The [search](data/witness.json) tests all 256 candidates. Exactly 32 suffice **alone**, with response patterns 10001 or 00101 on ABCDE. Of the eight original E-basis roots only 64 works alone. Swift selects root 64 when X is also available. On its attained 15 nonzero states [four installed comparisons](data/withX.core.json) suffice even without an issue bit. Four fixed binary linear taps of W are necessary **even given X**. For each of the fifteen possible nonzero differences there is an [equal-X opposite-answer pair](data/differences.json) with that difference. Any three linear taps have a nontrivial common kernel. Conversely four coefficient reads use anchors E⊕A through E⊕D. This last basis is algebraically available from profiles. Physical taps still have to be installed.

The [native program](data/Shadow.obl) evaluates actual nested turns from root p6 on representatives of all fifteen states. It compares, computes Q using two changes, and refutes a one-change build on the four coefficient bits. A one-product affine circuit has polar rank at most two versus four for Q. Omitting the zero input cannot save a product either. Changing only the zero value adds the degree-four indicator of zero to a degree-two polynomial. This lower bound is for the stated W-only inputs.

## 4. Next reduction

At ABC versus CBA the target and counters agree. The same W now gives 4 versus 100. At ADC versus CDA it gives 7 versus 100. A **single** comparison B(E,W) identifies whether A or C opened first on both fibres. See [Order.obl](data/Order.obl). This allows closed feedback before E, with a later E witness using the same moving register. What compels any actual transition must be answered separately.

Related prior results are [Origin 63](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e3ae071595d1329ad9a86692a4549a8bebdcf9b9/new/relational-origin/REPORT-63.md), [Origin 77](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e3ae071595d1329ad9a86692a4549a8bebdcf9b9/new/relational-origin/REPORT-77.md) and the [paired-hit grammar](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9482c83c9a6ad3cfd634c27f2df10d38a773f95f/new/joint-acquisition-frontier/PAIRED-HIT-STRUCTURAL-REDUCTION-20270101.md). Here W moves deliberately. The protected object is its incidence with X.
