# 16 · When can a formula be one production word?

[Exact word theorem in Lean](realize/dictionary/Production.lean) · [Native plane](realize/dictionary/Production.obl) · [Independent search](realize/dictionary/audit.py) · [Evidence](realize/dictionary/evidence/audit.log) · [Replay](realize/dictionary/verify.sh)

**With a single live profile, fixed total productions and one freely chosen final comparison, a nonempty Boolean answer is possible exactly when the affine hull of its positive examples avoids both zero and every negative example.** All actors may be precomputed and the same word must work on every case. On the full space of dimension $r$, if the accepted set is a nonempty flat avoiding zero of codimension $c$, the minimum number of productions equals the minimum number of shared Boolean products for this realizable bit, namely $c-1$. Yet the entire updated profile after any nonempty word with some success costs exactly $r-1$ shared Boolean products. The dictionary charges `produce` **zero** intrinsically. These three counts answer different questions.

The obstruction already occurs on a comparison plane. Both AND and inclusive OR have a one-product formula. Only AND can be the answer to one comparison at the end of such a word. This separates the syntactic, semantic and operational directions of [O22.1](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) in a concrete fragment of the existing language.

## 1 · Which preservation problem?

[F1–F3](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md) give a comparison table. [D4](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md) and [F15](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) test whether equal records imply equal required answers on the specified domain. A two-item positive table lacks any primitive row encoding their disagreement, as [11](REPORT-11.md) showed. In this report the right to form and use new terms will always be specified separately.

### A. A finite expression

Let $R$ be a family of Boolean reads on cases $X$. The individual cases may be infinite in number. With constants, pointwise disagreement and a controlled product available, there is **one finite formula** for $f$ exactly when $R_0\vdash f$ for some finite subfamily $R_0\subseteq R$. A formula uses finitely many inputs. Conversely the attained bit patterns on $R_0$ are finite, so disjoin the indicators for those giving 1. These disjoint indicators may be added by disagreement. Without constant one, with at least one input, require also that the all-zero pattern of the chosen finite subfamily if attained give zero. Extend unattained values with zero and use the square-free polynomial with zero constant term. This is the finite-support version of [F17](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md).

For example take cases $0,e_1,e_2,\ldots$ with the single-coordinate tests of an infinite binary sequence. The question “does a one occur?” is determined by all coordinates, and every finite set of cases can be handled by one finite formula. Given any one finite formula, an unread $e_i$ agrees with zero on all its inputs. Thus neither full determination nor fitting every finite trial suffices for a finite expression in this generality.

### B. A free expression

Additional structure changes the domain on which to apply D4. Suppose the specified free calculations are constants, reads and disagreement. For a finite family $V$ of available columns on $X$, form the following record and requirement on **finite lists of cases** $L$.

$$
 R^+(L)=\left(|L|\bmod 2,\ \sum_{x\in L}V(x)\right),\qquad
 f^+(L)=\sum_{x\in L} f(x).
$$

Here and below the sums are in the binary field. Then

$$
 R^+\vdash f^+\quad\Longleftrightarrow\quad
 f\in\operatorname{span}(1,V).
$$

Indeed, concatenation adds the records and the desired bits. A well-defined decoder is therefore additive on the attained span. Extend linearly to the finite ambient space by completing a basis. Conversely the linear decoder there commutes with summation. Equivalently, every even set whose input columns cancel must also cancel the output. This recovers [the dictionary cancellation dual](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L86-L100). Pair tests see collisions. Four or more marks can witness the failure of an affine formula even on injective records.

One can use this argument in reverse. If all such cancellation identities must be respected on arbitrary case lists, a binary operation on two independent readings has to be affine. Requiring both inputs essential and silence on equal bits leaves exactly disagreement. The extra requirement of preserving cancellations is substantive. Binary outputs and D4 on individual cases allow every Boolean postprocessing. Neither the use of parity on lists nor a tariff for violating those identities follows from comparison alone.

### C. A paid expression

With [D5](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md), [F9](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md) and [F11](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md) in force, pay one unit per reusable product of two available affine expressions. A shared construction of outputs $Y$ for at most $s$ units exists precisely if one can append at most $s$ such products successively until the enlarged record on lists determines $Y^+$. This follows by reading off the gates or by synthesizing their affine inputs using B. The tariff, reuse rights and access to the operands are supplied. The D4 test determines the resource obligation **given** that model. For instance if $B(A,Z)=1$, evaluating $B(pA,qZ)=pq$ requires the two controlled placements. A fixed pairing table alone supplies neither input-dependent operand.

The choice of a nonlinear binary primitive is immaterial at that tariff if constants and free affine wrappers are available. Every nonaffine two-bit truth table has form $xy+\alpha x+\beta y+\gamma$. One use of any such table can replace one AND, and conversely. On restricted cases the same target may already be free. Charging formula occurrences instead of distinct named products changes sharing. Supplying a nonlinear output decoder changes the optimization again. [F12](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md) explicitly separates data, required outcomes, permitted operations and costs.

## 2 · An exact characterization for the actual production operation

Now choose the generated profiles of [F4](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md) with the [F8](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md) pairing on a finite table. Quotient by equality of all comparisons. This gives a finite binary space $V$ of dimension $r$ and a nondegenerate alternating pairing $B$. Every linear form on $V$ is $B(a,-)$ for some generated actor $a$. This assumption about available actors is stronger than having the original input names.

The model uses the [dictionary definitions](realize/dictionary/upstream/ForceDictionary.lean#L205-L227)

$$
 T_a x=x+B(a,x)a,\qquad F_a x=B(a,x)(x+a).
$$

A program here is a **fixed ordered list** of total `produce` calls $F_a$ on one live profile, followed by one chosen `compare`. Each actor and the final probe are fixed before seeing the unknown input. No saved copy, branching, adaptive halt, new state or nonlinear terminal decoder is allowed. A miss maps to zero. This is the dictionary's total evaluation convention. A legal-only-on-hit interaction would give a different problem. A word specifies a procedure conditional on the calls being supplied. No assumption says it runs autonomously.

### Theorem 1 · Transfer in both directions

For any prescribed domain $E\subseteq V$ and $k\ge0$ the bits obtainable with exactly $k$ calls are precisely

$$
 \left.\prod_{i=1}^{k+1} B(u_i,x)\right|_E,\qquad u_i\in V.
$$

**Proof.** A miss kills every subsequent comparison. On a hit $F_a x=T_a x$. For any nonempty conjunction of linear tests on the output, the pullback through $F_a$ is thus the test $B(a,x)$ times the conjunction pulled back through $T_a$. By reciprocity $B(u,T_a x)=B(T_a u,x)$. This peels the first actor from any word and adds one factor. The empty word has the terminal comparison only.

Conversely take the first test $u_1$ as actor. Turn all remaining test vectors by that actor and compile those tests recursively into the rest of the word and terminal probe. Since $T_{u_1}^2=I$, pulling back undoes that turn on every test. This gives one fixed program for the entire domain. [Production.iff_checks](realize/dictionary/Production.lean#L88-L99) checks both directions on the original masked profiles even before quotienting, for all finite port counts, symmetric silent tables, domains and lengths. Witnessed positivity is unnecessary for this identity.

**Consequence for a promised domain.** For a nonempty positive set $P$ and negative set $N$ of demanded inputs, let $C$ range over affine subspaces with $P\subseteq C$ and $C\cap(N\cup\{0\})=\varnothing$. Every nonempty conjunction in the theorem cuts out such a flat. Conversely choose a basis of the normal forms for $C$. At least one has right side 1, since zero is outside. Add it to all basis equations of right side 0. This gives an independent system with all right sides 1 and the same solution set. Therefore

$$
 \boxed{\text{a word exists}\ \Longleftrightarrow\
 \operatorname{aff}(P)\cap(N\cup\{0\})=\varnothing},
 \qquad
 \boxed{\text{minimum calls}=\min_C \operatorname{codim} C-1}.
$$

Indeed the affine hull itself is feasible exactly when some flat is. It need not be the largest feasible one. A zero target uses the zero probe and no calls. For the whole space a nonempty target is executable exactly when its support is a flat avoiding zero. A family of experiments reduced to the **same** profile space and admitting the **same** fixed actors and comparison can pool all labeled input examples before applying this test. For state-changing contexts that observe more than this one bit, the extra requirements must also be imposed.

**A sharp failure.** On the four profiles $0,A,B,A+B$ with $B(A,B)=1$, let $p=B(A,x),q=B(B,x)$. Comparing $A+B$ with $F_A x$ gives $pq$. Inclusive OR has a one-product formula $p+q+pq$ too, yet its three positive inputs have affine hull containing zero. No word works. This is the smallest nontrivial full nondegenerate alternating profile space. Each proper restriction of its three positive examples together with zero can be met by one linear comparison. The obstruction is to a common word. [Native tests](realize/dictionary/Production.obl) cover the formulas and transition distinctions. The all-word negative follows from the theorem and the separate transformation search.

This extends the [survival observation in 09 §4](REPORT-09.md), [one-run access](https://github.com/WILLxORxBILLY/obelisk-everything/blob/03294f53/new/access/README.md) and [Entropy 22 §10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05c42853/new/entropy-geometric-frontier-20261228/gluing/Native.md#L161-L183). Those tests involve prescribed labels, intermediate replies or a nonzero detector. Here the universal converse rests on actor access at every step and a selectable final comparison.

### 2.1 · One word that also preserves every required future answer

Let $G(x)$ be the entire **specified** future record required of the original input $x\in E$. It can be a function on all contexts and continuations, including refusal distinctions where visible. Suppose the required comparison $f$ is read at the end of the word, and the resulting live profile alone must determine $G$ in the D4 sense. Arbitrary decoders for $G$ are allowed at this stage. Here is a criterion using only the examples and obligations.

Consider the whole space $C=V$ or an affine flat $C$ avoiding zero. Test the following conditions.

1. $f$ vanishes on $E\setminus C$ and on $E\cap C$ it agrees with a linear form on $V$.
2. $G$ is constant on $E\setminus C$.

**A common word exists exactly when at least one such $C$ passes. Its minimum length is the least codimension of a passing $C$.** For several terminal comparisons require condition 1 for each with the same $C$.

To see this, a word that survives somewhere is an invertible product of turns on its survivor flat $C$ and zero elsewhere. Each call adds at most one linear equation. If the word is nonempty, zero is outside $C$. The output is injective on survivors and every reject maps to zero. Thus the only lost distinctions are among rejects. The terminal comparison pulls back to a linear form on the survivors. An all-killing word can only meet this task with $f=0$ and constant $G$, when the empty word and zero probe suffice.

Conversely, realize the independent defining equations of $C$ with one actor each using the same turn construction as in Theorem 1, leaving no equation to the terminal probe. On $C$ the resulting invertible linear transformation lets one transport each desired linear form to a fixed final probe. Give $G$ its common value at the rejected output and recover the unique surviving input elsewhere. For $C=V$ use the empty word. This proves both existence and the optimum. The linear extension test in 1 is §1B without the list-length coordinate.

For the plane example $F_A$ with final probe $A+B$, the old $p$ survives while $q$ is lost between $0$ and $A$. If the future may ask **both** original questions, no production word can realize AND and meet that requirement. No empty word computes AND, and every nonempty word already merges two inputs at the first call. The D4 criterion above licenses prediction through the allowed decoder. If a prescribed device must physically enact the suffix or if no decoding is allowed, its command and observation laws impose additional tests.

## 3 · The exact cost of retaining the output

These are costs of forming **answer columns** with the shared Boolean bank of §1C. All linear readings of the input and constants are available. There is no free nonlinear decoder.

### Theorem 2 · One whole production word

Consider a nonempty word with at least one success on the full $r$-dimensional profile space. The set $C$ of inputs that survive all calls is an affine flat of codimension $c\ge1$, by the same guard pullback as Theorem 1 without the terminal test. A hit cannot yield zero, since $B(a,x)=1$ excludes $a=x$. The map of the word is

$$
 x\longmapsto \mathbf1_C(x)Mx
$$

where $M$ is the invertible linear product of its turns. This follows inductively because a miss gives absorbing zero and on a hit the two maps agree. Let $L$ be any linear panel of output readings. Put $U=C-C$ and $d=\operatorname{rank}((LM)|_U)$. For a panel that is not identically zero,

$$
 \boxed{\text{minimum shared products to form all readings}=c-1+d.}
$$

**Upper bound.** Choose linear coordinates $z_i$ making $C$ the set $z_1=\dots=z_c=1$. The guard $h=\prod_{i=1}^c z_i$ costs $c-1$. Restricted to $C$, all panel readings are affine combinations of $d$ independent varying readings. Multiply each of their ambient linear forms by $h$ once, then combine with $h$ for constants. This costs $d$ more.

**Lower bound.** Any shared program with $s$ products has square-free polynomial degree at most $s+1$. Treat its first product as an independent variable. The remaining program has $s-1$ products and degree at most $s$ by induction. Substituting a quadratic for that variable increases degree by at most one, because the variable occurs at most once in each monomial. For $d=0$ the nonzero panel includes $h$, of degree $c$. For $d>0$ its degree-$(c+1)$ pieces span dimension $d$. In adapted coordinates they are $h$ times the independent varying parts on the free coordinates. No such pieces can occur before gate $c$. Each further paid bit, counting gate $c$ itself, adds at most one dimension to their span. Thus $s-c+1\ge d$. The proof permits cancellations in arbitrary higher-degree intermediate gates.

* For the full live profile $d=r-c$. The exact cost is **$r-1$** regardless of how many calls the successful word contains. A word that kills everything costs zero to reproduce extensionally. That simplification can change its trace and intermediate observations.
* For a single nonempty comparison answer on the full space with support of codimension $b$, the cost is **$b-1$**, agreeing with Theorem 1. The degree lower bound already applies directly to that flat's indicator. This equality of two optima holds under the stated terminal and input assumptions. It cannot hold for inclusive OR, which has no realizing word.
* Requiring the original state to remain distinguishable under arbitrary original probes imposes a further constraint. Any first production on the full space collapses the whole silent hyperplane to zero. Even an arbitrarily long remainder cannot separate its $2^{r-1}$ inputs without extra information. This is a forward obstruction for the original questions, or a fibre lower bound for undo with known command. It concerns no elapsed time or occurrence law.

### Theorem 3 · Sharing across a menu of alternative calls

On **any** finite promised domain take a finite set of demanded one-step bits indexed by fixed pairs $(a,q)$. Put $H=\operatorname{span}(1,\text{available input columns})$ and require that $B(a,x),B(q,x)\in H$ for the listed pairs. By [Production.oneStep](realize/dictionary/Production.lean#L22-L31),

$$
 Y_{aq}(x)=B(q,F_a x)=B(a,x)\big(B(q,a)+B(q,x)\big).
$$

The exact cost to form the entire table of answers from **one** live input in **one** shared Boolean bank is

$$
 \boxed{\dim\big(H+\operatorname{span}\{Y_{aq}\}\big)-\dim H.}
$$

Each paid bit adds at most one dimension even if it depends on earlier products. Conversely take a basis modulo $H$ from these actual targets. Each costs at most one product by the displayed identity. The other demanded bits are free affine combinations. The reasoning works for any single-layer family of affine products. For a general nonlinear family outside this class, dimension alone can underestimate cost. For instance $xyz$ is only one column modulo affine inputs but requires two products on the full cube.

On the full space with all linear input and output readings, let the actors span dimension $k$. Take a basis of actor forms from that menu and complete it to coordinates. The quadratic parts span exactly the mixed monomials with at least one coordinate among the first $k$. Independence follows by reading their coefficients in the unique square-free representation. Hence the cost is

$$
 \binom r2-\binom{r-k}2.
$$

In rank four the five prices for $k=0,1,2,3,4$ are $0,3,5,6,6$. For a single actor promised to hit, the target becomes an affine translate at zero formation cost. A fixed turn is linear even without that promise. If a command is chosen before evaluation and only that one output is required, pricing all alternative columns can overcharge. If a live hidden choice must be decoded, selecting a column can cost extra.

### Theorem 4 · Restoring the successes

Replace the terminal comparison by testing whether the final profile is nonzero. On the **full** space fix a nonempty affine flat $C$ avoiding zero, codimension $c$. The minimum number of total productions for this acceptance test is $c$, one per independent guard in Theorem 1's construction. Further require every accepted input to finish at its original profile. Write $W=(C-C)^{\perp_B}$ for its $c$-dimensional normal space. Then the minimum is

$$
 \boxed{c+1+\mathbf1\{c\text{ even and }B|_{W\times W}=0\}.}
$$

**Necessity.** With prefix actor sum $A$ a surviving input is $x+A$. The next guard is $B(a,x)=1+B(a,A)$. On the full space these affine equations cut out exactly $C$, so the actors span $W$. Restoration even at one success requires their sum zero, which needs at least $c+1$ actors. Put $\ell(v)=B(v,x_*)$ for $x_*\in C$ and $v\in W$. This is nonzero since $0\notin C$ and independent of the chosen success. In the totally isotropic case every actor must have $\ell=1$, forcing an even word length.

**Sufficiency.** When $B$ vanishes on $W\times W$, take a basis with all $\ell=1$. For even $c$ repeat its first vector once. The accumulated sum now has $\ell=1$. Use that sum as the last actor to restore all survivors.

Otherwise choose $u\in W$ with $\ell(u)=1$ and $B(u,-)|_W\ne0$. Such a choice exists because the vectors with $\ell=1$ span $W$. For $c=2$ start with $u$ and follow with $v$ pairing to one with $u$, choosing $v$ or $v+u$ to have $\ell(v)=0$. Both calls hit on $C$ and their sum has $\ell=1$. For $c\ge3$ start with $u$, then choose $c-3$ further independent actors in $W\cap u^\perp$ modulo $u$. The current hit condition is $\ell(a)+B(a,A)=1$. Adding $u$ to a prospective actor toggles this condition since $B(u,A)=0$ so far. Next choose $v$ with $B(u,v)=1$, again toggling by $u$ if necessary. There are now $c-1$ independent actors. The preceding actor $v$ still hits and $u$ now misses. Choose an independent last basis vector, add $v$ if needed to make it hit and add $u$ if needed to make the total sum have $\ell=1$. This last adjustment leaves the hit unchanged. In each construction the first basis of guards suffices to select exactly $C$. The resulting sum $A$ hits all successes because $B(A,A)=0$ and $\ell(A)=1$. One production by $A$ restores them.

This prices restoration on successes alone. [Entropy 22](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05c42853/new/entropy-geometric-frontier-20261228/gluing/Native.md#L161-L195) uses a **restricted input slice** with extra listener actors, so the ambient normal-space argument need not apply there. Its repeated reversible rejection price concerns an additional obligation. [Blueprint 06 §1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7e352f8/new/blueprint-port/COMPILER.md) specifies the actual inverse fibres, and [Integration 07 §I](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1c4deb1e/new/integration/report-07/05-junction.md) separates binding shared endpoints from choosing an executable call.

## 4 · A premise ledger for all 32 words

This table classifies the **mathematical job** of every word in the [numbered dictionary](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L107-L144), cross-checked against [Lean's enumeration and costs](realize/dictionary/upstream/ForceDictionary.lean#L724-L771), [Rust's entries](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs#L19-L345) and the [language walkthrough](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6af2b68b/obl-20261223/OBL.md#L145-L201). Every keyword, literal encoding, indexing order and certificate format is a language choice. “Construct” below means derivable once the named data or laws are supplied. “Test” is a judgment external to the pointwise language. “Task” adds a demanded behavior or an optimization objective. “Model” introduces data or structure. Multiple roles can occur in one word.

| # | Word | Job and exact additional premise |
|---:|---|---|
| 1 | `model` | Model. A declared scope, available objects, relations and rules. Isolation between scopes is a type discipline. |
| 2 | `port` | Model. Supply a label or direction. A binary partition alone gives no attachment map or coordinate chart. |
| 3 | `line` | Model. Require distinct ends and reject collapse. The traceless realization needs an appropriate scalar domain. A general F22 residual need not be a line. |
| 4 | `case` | Model. Explicit finite aligned domain. A fixed order selects least witnesses and canonical names, beyond extensional equality. |
| 5 | `word` | Model plus construction. The signed alphabet, phase extension and multiplication convention permit a normal form. F20 traces need no such phase. |
| 6 | `bit` | Model for available constants. As a comparison outcome a bit already exists. A constant-zero expression can be built with disagreement on a duplicated read. A global constant-one expression is extra in general. |
| 7 | `read` | Model plus projection. An F3 row or supplied aligned column, with access specified. Existence of a property grants no simultaneous access to its arguments. |
| 8 | `compare` | Model for the original F2 table. Construct the bilinear extension on generated profiles using F4 and F8. Two variable arguments may require nonlinear work. |
| 9 | `other` | Construct the predicate of separation on two answers. F4 admits the result as a term. Zero formation charge is a convention of §1B. |
| 10 | `change` | Additional capability. Pointwise conjunction is a semantic function. It needs a nonlinear constructor or equivalent resource for unrestricted formation. [F9](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md) supplies one at unit cost. |
| 11 | `branch` | Construct $n+c(y+n)$ with one candidate product. Identical branches may fold away. Branching over destructive actions requires an execution model. |
| 12 | `turn` | Construct the transvection using pairing and addition, conditional on [F18](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md). Using it as an event requires an admitted call. |
| 13 | `braid` | Construct the ordered replacement $(T_a x,a)$ under the [F19](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) factor-passage task. Effect equality does not authorize a swap. |
| 14 | `produce` | Construct a gated sum given positive production and the silent-to-zero convention. These are model choices. Actual invocation and restoration are further tasks. §§2–3 price its answers. |
| 15 | `witness` | Construct the shared-port test from a specified bracket, lines and third test object in the geometric realization. It is distinct from an arbitrary existential witness. |
| 16 | `compose` | Task plus model. Identify an authorized common end, check compatibility and distinct outer ends, then eliminate the junction in the line model. Unit intrinsic charge is declared. |
| 17 | `compile` | Task plus construction. Given legal transitions and observables with fixed refusal semantics, compute a stable finite future quotient. [F22](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) gives the residual argument. |
| 18 | `enact` | Construct a signed left/right action or dual in the chosen word model. Evaluation of this operator by itself establishes no physical occurrence. |
| 19 | `covers` | Test. D4 or F15 on the aligned data. The decoder and least collision are constructive for ordered finite cases. |
| 20 | `force` | Test. Restrict to the indicated fibre and check nonemptiness and constancy, as in [F16](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md). |
| 21 | `switch` | Construct a fallback bit and satisfying alternatives for supplied 3-CNF, then apply force. Encoding and search are separate resources. |
| 22 | `perp` | Test. Compute hidden pairs for given reads. Native judgment asks for absence of such twins. |
| 23 | `cancel` | Test. Use the additive record of §1B on even subsets. This requires the parity convention beyond the two-case collision test. |
| 24 | `derive` | Construct from coverage under the finite-read, constant and product assumptions of §1A. This synthesis need not minimize products. |
| 25 | `reuse` | Test a task. Apply D4 to the successor record and permissions for given actions. Legality and visibility must be supplied. |
| 26 | `reversible` | Test a stronger task. On the native finite total menu, require view sufficiency plus forward and backward preservation of record equality for each named action. Partial promises and auxiliary receipts need their own criteria. |
| 27 | `build` | Task. Search shared affine banks under a fixed gate tariff, targets, authorized inputs and budget. A zero keyword charge does not make the synthesized gates free. |
| 28 | `encode` | Task. Search bounded-width panels sufficient for a target with the final decoder unpriced. This can give a different cost from `build`. |
| 29 | `decide` | Model plus task. Supply machine, encoding and time bound. Testing a finite list of cases proves no arbitrary all-length statement. |
| 30 | `perp_inf` | Test in an extra asymptotic model. Sequence, machine family and eventual quantifiers are external. Distinguish finite prefix evidence from a proved tail theorem. |
| 31 | `prove` | Verification task. Request a positive judgment. Soundness beyond that instance requires the relevant proof and trusted validation path. |
| 32 | `refute` | Verification task. Request the negative judgment. A counterexample depends on its domain. A timed-out search supplies no such witness. |

The native judgment forms for [perp and cancel](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L2216-L2308), [compile, reuse and reversible](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L2393-L2657) and [finite machine tests](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L2788-L2911) fix the scope of these claims. No strength is inferred from the list having 32 members. The [D6](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md) and [D7](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md) distinctions can be justified directly. Holding all comparison and formula data fixed, one can admit no call or admit a call. Even if two calls are enabled, one can choose either first. Algebra alone settles neither availability nor selection.

## 5 · Scope and independent replay

Run `bash realize/dictionary/verify.sh` from the report directory with `B` the absolute interpreter path from [build-native.sh](build-native.sh). Set `CHECK_REFS=1` for [the source comparison](realize/dictionary/audit.py) in a checkout with the peer commits to compare all four included source files byte-for-byte against their pinned objects. The default checks the [included source digests](realize/dictionary/sources.sha256) offline. The full script exited 0 using Lean 4.36.0 and Python 3.12.14. No randomness is used.

* **Lean.** The [script](realize/dictionary/verify.sh) replaces the dependency import of [ForceDictionary](realize/dictionary/upstream/ForceDictionary.lean) with Std and the only needed [verbatim definition](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/UnifiedDots.lean#L267-L268) following the [framework approach](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e4a3ef1f/framework-20261223/checks/build_obl_bridge.sh). It keeps the remaining body untouched, includes [OblBridge lines 1–119](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e4a3ef1f/framework-20261223/checks/OblBridge.lean#L1-L119) with `lemma` spelled `theorem` in Std, closes the namespace and builds [Production.lean](realize/dictionary/Production.lean). The [log](realize/dictionary/evidence/lean.log) contains ten upstream and seven new dependency checks, using at most propext and Quot.sound, with warnings treated as errors. No added axioms, proof holes or native_decide. Theorem 1's conjunction equivalence and the one-step formula are formal. The linear-algebra translation, cost and restoration theorems are written proofs.
* **Independent enumeration.** [audit.py](realize/dictionary/audit.py) closes full transformations under all actors by breadth-first search, allowing zero, then all linear probes. In dimensions two and four it finds 17 and 1,367 maps and just 7 and 241 predicates including zero. It checks all 81 partial assignments and all 625 choices of domain, target and binary future on the plane, and all 65,536 total predicates in rank four. It checks every success and restoring minimum, including 60 nonisotropic and 45 isotropic codimension-two flats in rank four costing three and four restoring calls respectively. It checks the guard and highest-degree ranks on 18,948 nonzero coordinate panels in total and all 32,768 subsets of nonzero actors in rank four for the one-step price. These check the rank certificates, without searching all possible Boolean circuits. [Exact masks and shortest words](realize/dictionary/evidence/data.json) use bit $i$ for input $i$ and adjacent binary coordinates as symplectic pairs.
* **Native.** The [plane](realize/dictionary/Production.obl) and [pinned entropy control](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05c42853/new/entropy-geometric-frontier-20261228/gluing/Guard.obl) gave [22 and eight judgments](realize/dictionary/evidence/native.log) respectively, exit 0. The [checker](boundary/native.py) verifies each source digest and each individually reversed verdict, exit 2 at precisely its own index. The same original interpreter snapshot and repository replacement core as before are used. No full original v8 replay, compiler verification or hardware claim is implied.

The all-length test in Theorem 1 concerns one finite domain, a prescribed family of deterministic actions and a single terminal bit. It supplies no universal stopping bound for inferring or realizing a hidden carrier. [Hidden Return 08](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af3a4ee9/new/hidden-return/08/REPORT-08.md) gives a recurrent family with physical undo and exact rational obligations where every finite horizon passes and finite realization is undecidable.
