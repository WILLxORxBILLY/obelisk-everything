# 20S · Which signed transformations can actually be expressed?

## Native audit

I used [the Report 19 snapshot](https://github.com/WILLxORxBILLY/obelisk-everything/tree/4c81047f170bcc0ee74dfa3381156a393cdfd3c2/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052) as the implementation and [the language ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c7ccfe4f8a025c30eb146bb9a4a9d58c10a84fb/obl-20261223/WORDS.md) for its numbering. Ledger signatures alone omit some native overloads. Each number below indexes that ledger. Locations are starting lines in rust/src/engine.rs unless P marks parser.rs. The last column answers what the operation can contribute to the signed order test.

| # | word | location | operative boundary |
|---|---|---|---|
| 1 | model | P 350–520 | Declares the finite installation and chart. Cannot establish that a physical parent occurred. |
| 2 | port | 1110 | Named chart endpoints or supplied coordinate data. |
| 3 | line | 1129 | Oriented endpoint data, subject to collapse. |
| 4 | case | P 374, 520 | Declared carrier or aligned list. Word endomorphisms look up equal targets in this list (818–863). |
| 5 | word | 1164 | Literal signed monomials and products. |
| 6 | bit | 1189 | Zero or one. |
| 7 | read | 1198, P 374–382 | Formula coordinate or declared reading. |
| 8 | compare | 1214 | Chart comparisons, also aligned responses. No phase reference. |
| 9 | other | 1263 | XOR of profiles or Boolean data, including formulas and aligned columns. |
| 10 | change | 1292 | Boolean product including formula and column forms. |
| 11 | branch | 1315 | Boolean multiplexer n XOR c(y XOR n), or formula construction. |
| 12 | turn | 1341 | Profile transvection, its transform or graph update. |
| 13 | braid | 1379 | Tuple action or corresponding transform. |
| 14 | produce | 1434 | Profile B(x,y)(x+y), or transform. In particular this loses signed order. |
| 15 | witness | 1449 | Traceless junction invariants from given triples. |
| 16 | compose | 1462 | Shared-end line composition or transform. |
| 17 | compile | 1511, 2393 | Total finite transform quotient, or judgment on it. |
| 18 | enact | 1536 | Word multiplication, sandwich, dual, inverse, high phase bit, and word-domain transforms. |
| 19 | covers | 1590, 2071 | Functional dependence on a finite carrier. |
| 20 | force | 1596, 2140 | Fibre status. Test inconsistent, mixed and determined fibres separately. |
| 21 | switch | 1602, 2197 | Finite CNF status. |
| 22 | perp | 1607, 2216 | Joint reading collisions. |
| 23 | cancel | 1619, 2258 | Parity cancellation over supplied masks, optionally a given subset in a judgment. |
| 24 | derive | 1626, 2309 | Reading-to-target derivation or failure. |
| 25 | reuse | 2465 | Partial transition congruence, including agreement of definedness. |
| 26 | reversible | 2552 | Total-transform record and view test. |
| 27 | build | 2658 | Budgeted Boolean truth-mask test. |
| 28 | encode | 2739 | Budget and record-width test on masks. |
| 29 | decide | 2788 | Supplied clocked machine on finite test cases. |
| 30 | perp_inf | 2826 | Finite barrier or panel checks, with explicit inputs. |
| 31 | prove | P 363 | Positive judgment on this installation. |
| 32 | refute | P 367 | Negative judgment on this installation. |

The signed result constructors are exhausted by rows 5 and 18 plus passing a value through a name. A list may contain words. There is no dynamic selection of a list entry returning a word here. Reading a quotient ID, reordering case labels outside the program, choosing a different literal at elaboration or inspecting a printed trace cannot act as an in-expression word constructor. Named transforms and successful domain lookups can simulate restricted actions on declared indices. They do not implement arbitrary word-valued substitution. In particular one must track missing targets, duplicated labels and refusal separately.


## S1 · Complete signed term classification

Use a fixed width $n\ge 1$ and $r$ independently variable named word operands. This is uniform substitution in a single expression, with the literal bindings varied across inputs. All other word bindings are fixed or defined from these. The theorem concerns successful, word-valued expressions, with any number of references to the operands. No native unknown-source reading is being postulated.

Write $W=(x,z,p)$ for $i^p X^x Z^z$ and $u=(x,z)$ for its grade. From dictionary.rs 789–896 and lean/ForceDictionary.lean 141–177,

$$
(x,z,p)(y,t,q)=(x+y,z+t,p+q+2z\cdot y),\qquad
D(x,z,p)=(z,x,p+2x\cdot z).
$$

Grade arithmetic is binary and phase arithmetic is modulo four. Let $J(x,z)=(z,x)$ denote the **global** grade swap, distinct from the literal letter J meaning XZ. Set $B((x,z),(y,t))=x\cdot t+z\cdot y$. The tuple has $4\cdot4^n$ values by construction. The factor 2 in the old Lean comment just above the structure counts only even phases. The declared Fin 4 phase, parser and actual one-site count 16 agree.

**Theorem.** Fix increasing order in the following product. Every signed term has exactly one functional normal form

$$
C\left(\prod_{j=1}^r W_j^{a_j}D(W_j)^{b_j}\right)(-1)^P,
\qquad
P=\ell(u_1,\dots,u_r)+
\sum_{j<k}\left(s_{jk}B(u_j,u_k)+t_{jk}B(u_j,Ju_k)\right)
$$

where $C$ is a constant word, $a_j$ is modulo four, $b_j,s_{jk},t_{jk}$ are binary and $\ell$ is an arbitrary binary linear form. Conversely every such function is executable in the signed fragment.

**Proof.** The above multiplication gives $W^4=1$, $D(W)^2=W^2$, $D^2=1$ and $D(UV)=D(U)D(V)$ by expansion. Eliminate inverse by cubing, distribute D and collect operands. Interchanging two factors costs the central sign $(-1)^{B(u,v)}$. The identity $B(Ju,v)=B(u,Jv)$ leaves just the two displayed cross terms. A self-pair with J contributes $x\cdot x+z\cdot z$, linear over binary grades. Constant pairings are linear or constant. In reverse, every sign required can be made by a group commutator $UVU^{-1}V^{-1}$, using constants and nondegeneracy for arbitrary linear terms. Multiplication, inverse and dual are native, and all constants have literals.

Evaluate all arguments at identity to recover $C$. Vary a single grade to read off $a_j\bmod2$ and $b_j$ from the independent matrices $I,J$. Vary just its central phase by 1 to recover $a_j+b_j\bmod4$. Finally take the mixed second difference of the residual sign exponent at the origin, using one site's X and Z on two parameters to isolate $s_{jk}$ and X and X for $t_{jk}$. Single directions give every linear coefficient. These tests also establish uniqueness. The number of distinct functions is therefore

$$
4^{n+1}8^r\,2^{2nr+r(r-1)}.
$$

The independent finite check starts from the identity response table and closes under right multiplication by a generating set of constants, variables and their duals. Closure here suffices by the automorphism identities above. It exhausts 512, 8192 and 65536 tables for $(n,r)=(1,1),(2,1),(1,2)$. This checks a count of functions, with no assertion about shortest programs.

## S2 · A fixed positive pair obstructs even padded encodings

**Rigidity theorem.** Compare grades relative to one common root. If the grade differences from this root to two points are each unchanged by a single word-valued term and pair positively under B, *every* grade difference is unchanged. The same term must act on the root and all points, with any auxiliary word arguments held fixed.

**Proof.** On differences the only matrices in S1 for one variable are $0,I,J,I+J$. Only I can fix a positive pair. The first and last have square zero, and the J-fixed subspace $(x,x)$ is totally isotropic. This also follows directly by structural induction in WordBoundary.lean. Its theorem rigidity proves the statement using the XOR sum of the local symplectic comparisons.

**Consequences.** Suppose a single signed word of **any** width encodes each element of a nondegenerate binary symplectic chart. Let grade differences from the encoding of zero preserve B, even if the encoding is nonlinear. These relative grades must distinguish chart points by nondegeneracy. A transvection $T_a(b)=b+B(a,b)a$ with $a\ne0$ fixes $a^\perp$ pointwise and moves a complement. In rank at least four, choose $b$ with $B(a,b)=1$. The orthogonal complement of their plane is nondegenerate of rank at least two, so it contains a positive fixed pair. Rigidity contradicts movement of $b$. The argument needs only the root, the positive fixed pair and the moved point with its distinct image. It permits a common output translation, arbitrary phases and extra constant sites.

In particular, take a complete off-diagonal four-mark chart with independent grades $\gamma_1,\ldots,\gamma_4$. A parent contact on 1 and 2 fixes both 3 and 4, which pair positively, and moves 1 to 2. The obstruction already holds for these labels **when the zero root is retained as above**. Discarding the root changes the test. On the standard one-site chart the transvection with actor XZ has grade action J and dual implements it, including the positive signed swap on X and Z. The other two nonzero actors give neither I nor J. Both other matrices are singular. This makes the rank threshold sharp.

This targets the signed action required by [the parent-conditioned proof, §1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/PARENT-CONDITIONED-F18-20261231.md). The two lifts there agree on grades. Neither is a uniform native word endomorphism in the chart above. Even the one-site dual does not return a coherent sum of two distinct grades. The native signed type has one grade and one phase. These obstructions leave room for a profile turn, a Boolean implementation of a finitely encoded action, external sparse expansion, multiple output wires with permuted roles, or replay on a restricted domain. They give no no-go theorem for all possible graded implementations.

## S3 · The opposite direction and its exact interface cost

**Readout.** A disclosed word is fully observable. Put $h(W)=\lfloor p/2\rfloor$, directly available by enact with mode sign. Then

$$
p\bmod2=h(W)+h(WiI),\quad
x_j=h(W)+h(Z_j W),\quad z_j=h(W)+h(W X_j).
$$

Each equality follows from the phase law, with binary addition of answers. Thus $2n+2$ binary sign answers suffice and are necessary in the worst case if answers are the only observation channel. The lower bound counts leaves, allowing adaptive questions. This count is unrelated to querying a physical effect or reading a CLI dump. Once those bits are available, a finite Boolean decision on literals can be expanded using other, change and constants, with potentially exponential cost. In particular distinguishing opposite *exposed* signs takes just one sign read. If two proposed physical histories give the same installation and the same literal operands, every deterministic operation in the audit has identical input, including all tests of refusal. No readout creates the lost distinction.

**Reverse interface, diagnostic only.** Suppose all external inputs are bits, a fixed expression must synthesize arbitrary signed monomials, and the only hypothetical new connection is a one-bit gate returning either identity or its own fixed word C. Count distinct choices of C separately from gate executions. Exactly $n+1$ kinds and $2n+2$ binary activations suffice together and are necessary for surjective synthesis.

Project onto grade and phase parity. This is additive, inverse acts trivially and dual swaps the two grade halves. Each gate kind contributes at most two generators, itself and its dual, to the affine span. Full dimension $2n+1$ requires at least $n+1$ kinds. Each activation has two outputs, so the output count requires $2n+2$ activations, allowing shared intermediate values. Choose the $n$ single-site X constants and $iI$. Use the X gates twice per site on independent bits and dualize the second outputs to Z. Multiply all X outputs before all Z outputs. Apply the phase gate on the low bit and square a shared phase gate output controlled by the high bit. This realizes the exact tuple. The control count does not price multiplication, Boolean preparation or physical routing. It is a diagnostic for the missing bit-to-word direction only. No such gate was added or used in Readout.obl. Even this extension would select a monomial and leaves coherent recombination and source binding separate.

The language derivation at the linked language commit, DERIVATION.md §§32–33, needs a positive cross interaction for a port transfer. Multiplying signed literals from a shared chart presupposes those operands and their common representation. It cannot authenticate a common source on genuinely silent sides. The resource counts for a calibrated coherent query in the shared ledger concern a different interface.

## S4 · A sharp native alias and reversal law

Let $q:I\to S$ send an index in a finite word list to its literal value, where $S$ is the distinct support. Write $j:S\to I$ for the first index of each value. In engine.rs 818–863 the three native word transforms (dual, inverse, right multiplication) all locate a target by first matching value. A missing target causes an evaluation error. On a successful installation every action $f$ restricts to a permutation of $S$, since each is injective and $S$ is finite. Its indexed action is exactly

$$
A_f=j f q,\qquad A_g A_f=j g f q,\qquad A_{f^{-1}} A_f=j q.
$$

These follow from $qj=1$. Thus every positive-length action string has image exactly the first representatives and kernel exactly the duplicate relation. The forward-and-inverse trace returns each index precisely when the original list has no duplicates. In contrast, a zero-length trace fixes even a duplicate.

For a **nonempty** set of such closed transforms, a record W passes the two-sided reversible test with view V exactly when W factors through $q$, V factors through W, and the induced record on $S$ is two-sided congruent for those permutations. Indeed, equal literal values coalesce under any one step, so backward congruence forces equal W. Substitute the factorization into both congruence directions and use surjectivity of $q$ to obtain the remaining claims and the converse. For an empty family this argument imposes no duplicate test. If the task demands literal identity as a record and distinct ancestral indices, the largest multiplicity $d$ needs $\lceil\log_2 d\rceil$ extra bits, attained by local occurrence numbers retained on a separate wire. The native target lookup alone deletes these numbers on its first step.

Alias.obl is the minimal two-index reversal. The list [I,I] with voice [0,1] passes forward reuse under dual and fails reversible on a backward collision, although dual fixes I. The replay reverses both judgments individually. It also tries right multiplication by X on the same support and verifies that the missing target fails evaluation. Therefore a missing branch cannot serve as a successful refusal certificate. A physically retained root must survive with its own independently established identity. An index chosen by first match supplies only a canonical representative.

## S5 · Replay and limits

From this directory, using the parent bundle's exported REPO, BIN, M and Lean toolchain, run

    set -o pipefail
    python3 -IB check.py "$REPO" "$BIN" "$M" | diff -u check.log -

The checker hashes the named implementation and language files, verifies the dictionary numbering, rebuilds twenty kernel imports from the pinned source into a fresh temporary directory and verifies five dependency reports. WordBoundary.lean uses the original SignedWord definitions. It proves uniform grade response by induction, rigidity, a direct two-site transvection obstruction from basis tests, the one-site exception on grades and exact phase readout. The full sorted normal form, cardinality, padded-chart application and interface bounds above are mathematical proofs with finite controls. No parser correctness theorem or physical apparatus is assumed.

Readout.obl independently enumerates the 16 literal one-site operands. The verifier compares each native phase, grade and binary reading with the specified tuple. Dropping any one coordinate loses determination. Full readout permits reuse under dual, inverse and right multiplication by X. High phase alone fails under dual on I and J. The replay reverses each of nine judgments separately and requires that only the modified judgment fails. Six more probes check the attempted word branch, bit-to-word, profile production, XOR, line composition and profile turn on invalid types. Their failures are checker or evaluator rejections, distinct from refusal in a well-typed partial machine.
