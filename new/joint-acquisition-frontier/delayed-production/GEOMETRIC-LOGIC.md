# Geometric legality as logic: the complete product-only language of the self-regenerating hexagon
**January 1, 2027 — new exact all-size normal form, sharp AND witness, partition and complexity separations.**
[Earlier synchronized recurrence](COHERENT-HEXAGON.md) · [Clock-to-logic theorem](CLOCK-EXECUTOR.md) · [Exact verifier](geometric-logic-verify.js)

The prior clock executor required a readable geometric sheet and native Boolean `change` to implement a payload gate. The question here is whether some Boolean logic is already forced by the **real and binary production interface itself**, without inserting an external phase counter, AND transform or normalization.

## 1. Exact finite partial algebra on the synchronized stock
Let Z_i, i∈Z/6, denote the pair of native charge (three-cycle) and constant-scale real strict exterior cell B_i from the common hexagon. It was independently checked that the original binary positive `produce` and real K are simultaneously legal precisely if i−j=2 mod6, and output Z_(i−1). The rest are refused. Write
  G(i,j) = i−1 mod6 if i−j=2 mod6; otherwise undefined (⊥).
If either supplied operand is missing, compositional partial evaluation is undefined. This is legal-support semantics, not a claim that any potential act occurs. Defined values are the actual existing six phases; there is no auxiliary output alphabet that could smuggle in an answer.

Consider n independent data sheets x_1,…,x_n∈F₂ with same native grade, encoded as Z_(3x_i). These are the two antipodal real sheets behind one native grade. All six predetermined stock expressions Z_0,…,Z_5 are available for nonconsuming reuse. Fixed straight-line terms/DAGs may use only these input leaves, stock constants and G. No normalization, externally injected Boolean gate, external phase label, or branch selector. Each gate attempts the original admissible pair, and its value is interpreted as a partial result. Reading the result or providing the declared stock is still an interface.

## 2. Theorem A — exact all-size normal form, not a heuristic abstraction
The complete set of realized partial functions F₂^n→Z/6 ∪ {⊥} is exactly:

1. the everywhere undefined function;
2. the n raw variable input functions x↦Z_(3x_i);
3. every function taking one fixed Z_j on a nonempty Boolean subcube and undefined outside it.

There are therefore **1+n+6·3^n** such functions, with no missing cases. For k fixed variables there are exactly 6 binom(n,k)2^k constant-phase partial functions with nonempty support of size 2^(n−k).

**Necessity.** Induct over the product DAG. Two raw variable leaves have phase difference 0 or 3, never 2, so their product is undefined. A constant-phase subcube term and a raw variable can be legal only for at most one value of that variable (their two candidate phases differ by 3); its legal support is the intersection of the existing subcube and a literal, and its output phase is fixed there. Two constant-phase subcube terms have fixed phase difference, so their product is either nowhere defined or fixed-phase on the intersection subcube. A missing result propagates as missing. Thus every nontrivial product term is constant on a subcube, independently of sharing or length.

**Sufficiency, constructive original operation.** To generate a constant on any specified subcube, begin with a fixed available phase token. On a branch with known present phase i, the original gate G(i,i−2)=i−1 legally steps it through the stock without scaling; any prescribed phase is attained in at most five such steps. For a required literal x_l=b, step the token to i=3b+2 mod6 and then attempt G(token,Z_(3x_l)). It succeeds iff the literal holds; its result has known phase 3b+1. Missing token on other cases remains missing. Repeat for all k fixed variables and step the final token to the requested phase. At most 6k+5 gates suffice; empty support is G(Z_0,Z_0), and full-support constants and variable leaves are already available. This gives an explicit uniform synthesis procedure from the subcube description, not a result table.

Consequences:
- Every single product expression's support is either empty or contains a power-of-two number of cases. Its unweighted count is computable in polynomial time from the literal constraints.
- Every everywhere-defined nontrivial product expression is constant. Raw inputs are the only total nonconstant functions. Therefore **no amount of unconditional product-only circuitry on this exact constant-scale stock computes total XOR or AND**.
- In this model, the nonlinear distinction associated with a new gate can live in legal availability rather than its output value. That is an exact F12 force/covers distinction between the attained cases and a query.

### Heterogeneous grade tags
If instead input sheets are encoded as Z_(a_i+3x_i) with arbitrary declared a_i, each output follows one raw sheet (with a fixed phase offset) or a constant. At every product, legality is either impossible for the fixed residues mod3 or gives one equality of the two sheets up to a constant. This is a unary or pair parity constraint. Inductively one fixed expression/DAG imposes a conjunction of unary/pair XOR constraints and outputs a constant or shifted one-sheet selector on that support; its unweighted satisfying assignments are exactly 0 or 2^c where c is the number of unconstrained components of the resulting signed-constraint graph. Parity union-find computes consistency and count in polynomial time in number of gates and variables. This is not a claim that all arbitrary pair-constraint systems are realizable with any fixed stock phases, only an exact normal-form necessity and evaluator. In the same-grade case Theorem A gives both directions.

## 3. Theorem B — exact three crossings for Boolean AND as existence
Keep the same input code X=Z_(3x), Y=Z_(3y). Let
  H=G(X,Z_1),
  J=G(H,Z_0),
  O=G(Y,J).
H exists iff x=1 and equals Z_2. Then J=Z_1. The last product exists iff additionally y=1, and returns Z_2. Thus O is available exactly on (1,1).

Three contacts are necessary in the same-grade encoding. A zero- or one-product result cannot depend on both independent input variables: the only direct pair X,Y is always refused. If a two-product circuit depends on both, the first product must involve one raw variable and a fixed constant, and the second must use that result and the other raw variable (otherwise the second input has no effect). On the (1,1) case both raw variables are at phase 3. A legal product involving that phase and a constant yields phase 2 or 4. Neither of those has a legal product with phase 3 in either order. Hence no two-product circuit is defined on precisely the true case. The lower bound covers shared DAGs with ≤2 distinct gates and arbitrary fixed stock constants. With opposite sheet encodings for the two input roles, two contacts can suffice, so the lower bound is explicitly a same-grade coding result.

This is a direct geometric implementation of Boolean AND **as the existence of an admitted output**. It does not give a total false output or equate an unavailable expression, an operational refusal, an unfinished computation or an unknown budget event. A physical evaluator must actually execute the required legal operation and observe its completion.

## 4. Total Boolean AND with unique admissible output and no external branch selector
Seven geometric product nodes produce an explicit disjoint witness forest with canonical output phases Z_0 (false) and Z_3 (true). Input code is unchanged X=Z_(3x),Y=Z_(3y):
  A=G(Z_2,X); F0=G(A,Z_5);
  H=G(X,Z_1); B=G(H,Y); F1=G(B,Z_5);
  J=G(Z_5,Y); T=G(J,H).
On each input, exactly one of F0,F1,T exists:
- F0=Z_0 iff x=0, regardless of y.
- F1=Z_0 iff x=1,y=0.
- T=Z_3 iff x=1,y=1.

All other candidates are undefined; no term is given a false output by fiat. This additional architecture uses the original permitted-answer cover rather than the single-value partition: under the joint occurrence/availability contract the output value is forced by the unique admissible candidate. A common port or actual read/merge of different witness sources is a distinct implementation obligation, especially when later provenance queries can distinguish F0 and F1. The seven is a constructive upper bound, not a proved minimum for a complete output forest. The two false branches and one true branch are a minimum among constant-output subcube witnesses (false support has size three, no one subcube covers it; true needs one).

## 5. Exact separation from ordinary .obl Boolean core and standard complexity
A **disjoint constant-output witness forest** is a sequence of fixed-phase legal product terms whose domains partition all Boolean inputs, with each associated phase giving the intended bit. Theorem A proves a precise equivalence between such hexagon forests and ordinary monochromatic subcube partitions:
- any forest defines a partition into monochromatic subcubes;
- every such partition is realizable by the constructive subcube compiler choosing phases 0 or3.
Thus minimal number of nonempty constant witnesses exactly equals monochromatic subcube partition *size*, with at most 6n+5 product nodes per witness before sharing. This counts witness terms, not total shared-product gate complexity or physical resources.

For n-bit parity every nontrivial subcube contains both output values, so the minimum forest contains exactly 2^n witnesses. In contrast existing `other`/XOR computes joint parity with zero paid `change` nodes and n−1 free XOR combines. This is an exact **exponential witness-size separation** showing why the original algebraic XOR/read interface is crucial: constant-scale product geometry alone has a strictly different computational notion of an answer. It does not prove an unrestricted circuit lower bound.

There is a similarly crisp native **support-complexity jump**. A straight-line product support count for the heterogeneous phase contract is polynomial by pair-parity consistency. In the same stock each literal x_i=b is the legal guard G(Z_(3x_i),Z_(3b−2)). A clause asking that *at least one* of ≤3 such candidate actions is permitted, and all clauses required jointly, encodes exactly an arbitrary 3-CNF formula. Thus feasibility is NP-complete and exact number of initial cases with a permitted action for every clause is #P-complete by literal-by-literal parsimonious translation of #3SAT; upper bounds follow by checking the finitely listed guards. There is no free assumption that one common action suffices across unknown cases: that is another cover query, and actual selection/execution is another obligation. This is standard SAT hardness transferred into the real/native geometric guard interface, not a new solution of P vs NP. Related constructive frontier is Blueprint29–30's restricted tractability versus retained-choice hardness. Our result supplies a new precise instance of the source of that difficulty.

## 6. What has been removed, what remains
The previous clock executor assumed an external payload Boolean operation built from `other` and `change`. Here legal geometric products themselves implement exact conditional logic and output-cover computation. They do **not** force firing, readout, lossless merge, external connections, or a physical reversible gate. The classification is a useful negative result too: if one insists on a single total geometric product chain on this strict regenerated stock, even ordinary AND is impossible. It is the distinction between a partial produced expression and the logical question about its availability that creates the new computational layer. This restores original Force Logic instead of silently reducing it to geometry.

The next proof obligation is to turn the unique-candidate output into one jointly available retained data value **with no detached branch selector**, prove compositional preservation/cleanup on the original native/real interface, and price the physical occurrence observation. The preceding two-sheet and clock theorems provide exact state and gate targets for that work. Do not infer quantum, external energy/time or a general physical realization from these semantic rules.

## Verification
[geometric-logic-verify.js](geometric-logic-verify.js) exhausts all partial operations for n=1..4, matches the predicted families exactly (20,57,166,491), enumerates 5,184 possible second-gate combinations plus every first/zero-gate case to exclude two-node AND, and checks all three final dual-rail truth rows. These are exact finite V8 computations over the proved real/native guard table, plus a general written proof. No new native or Lean engine run claimed. Original sources: [real K/guard](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e50a437ce5071addc69a19283f6514234755a9a7/new/entropy-geometric-frontier-20261228/complement/Source.md), [F12 protocol](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4e55549d9fce8b6c72efdcfde647feca1faec91a/algorithm-20261223/ALGORITHM.md), [Blueprint29–30](https://github.com/WILLxORxBILLY/obelisk-everything/commit/422420ad670fd6ec02b8c9165379b4374baf140b).

Prior art: [Kothari–Racicot-Desloges–Santha, 2015](https://arxiv.org/abs/1504.01339) defines and studies subcube partition complexity; [near-quadratic separations](https://arxiv.org/abs/1512.01210) compare partition and ordinary query/communication complexity. The elementary parity witness lower bound and NP/#P facts are standard. The Obelisk-specific new result is realizing this exact computational normal form, sharp three-contact AND, and the difference between product-only and cover logic on the **same self-regenerating strict geometry**, not priority for Boolean complexity theory.
