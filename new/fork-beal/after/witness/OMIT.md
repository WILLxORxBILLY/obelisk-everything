# Even omitting one possible number of surviving fixes has consequences

[Guarded formulas](Guard.lean) · [Total language consequence](TOTAL.md) · [Lean proof](Omit.lean) · [Eight reports](Omit.log)

## 6. A weaker proposed bridge

Fix $m\ge1$. Take $m$ independently supplied CNFs $G_1,\ldots,G_m$. On each [guarded base](README.md#2-one-proposed-fix-on-an-easy-base) ask whether fixing $s=1$ preserves the promise. Restrict attention to instances whose answers are nested, giving $1^t0^{m-t}$ for some $0\le t\le m$. Each base already has an explicit witness and forced prefix 1.

Suppose a proposed argument supplies polynomially bounded certificates, with a polynomial verifier, for **lists of at most $m$ possible words**, subject to two requirements.

* On every such nested instance at least one certificate is accepted.
* Every accepted list includes the true word. The verifier need not recognize nesting. Its behavior outside this domain is immaterial.

Then $\mathrm{BH}_m(\mathrm{NP})=\mathrm{coBH}_m(\mathrm{NP})$ in the nested-difference convention below. In particular the polynomial hierarchy collapses by the Boolean hierarchy collapse theorem. This uses a total-language conclusion about the Boolean hierarchy. It applies even if different accepted certificates give different lists. A deterministic list would satisfy the same hypothesis. A mere existential choice of one good list among arbitrarily many wrong lists would not.

**Sharp threshold under noncollapse.** Without such a collapse, the worst-case list bound is exactly $m+1$ in this certificate model on these nested inputs. The trivial list of all $m+1$ threshold words is always sound. More strongly, it would suffice to certify just **one excluded value of $t$**, total and sound as above.

## 7. Proof by shifting a nested rank

Represent a language at level $m$ by a rank $t(x)\in[0,m]$ with each cut $t(x)\ge i$ in NP and with membership exactly when $t(x)$ is odd. These are nested NP sets. Their alternating difference gives that parity, and ordinary successive differences can be nested by intersecting earlier sets. This is the usual difference hierarchy convention with level one equal to NP.

For **every** such rank, encode its $m$ positive cuts by the standard polynomial reductions from NP verifiers to satisfiability. Apply the guarded construction separately. The resulting tuple is nested on every input string. Thus totality of the certificate condition on the promise suffices here. For fixed $m$ the total bit length is polynomial by the circuit and guard counts in sections 2 and 5.

Let $E(x,a)$ mean some accepted list excludes the threshold word of rank $a\in[0,m]$. One rank is missing by cardinality, and no certified omission equals $t(x)$. The predicate $D_i(x)=\exists a\ge i\,E(x,a)$ is in NP. Only these upper cuts of the omissions are needed. Define a new mathematical rank

$$
u(x)=\begin{cases}
t(x)+1 & \text{if some certified } a>t(x),\\
t(x)-1 & \text{otherwise}.
\end{cases}
$$

At zero the first case is forced. At $m$ the second is forced. Thus $u$ is in the same range and has opposite parity. Crucially its cuts have a positive expression

$$
 [u\ge i]=[t\ge i+1]\ \lor\
 \left([t\ge\max(0,i-1)]\land D_i\right).
$$

If $t=i$ a certified $a\ge i$ must be strictly larger, by soundness. At $t=i-1$ any such $a$ is also larger. Outside those two boundary cases the expression is immediate. Thus all new cuts are in NP by union and intersection. This proves complement closure for every level-$m$ language. For the hierarchy consequence see [Chang and Kadin, 1996](https://doi.org/10.1137/S0097539790178069). Their result bounds PH by the corresponding Boolean hierarchy level over $\Sigma_2^P$ under this collapse. The rank shift concerns parity of the number of true nested predicates. It never counts satisfying assignments.

[Omit.lean](Omit.lean) proves `change`, `cut`, `complement` and `collapse` with the exact positive closure hypothesis. `hole`, `from_lists` and `list_collapse` connect the list condition to the shifted rank. The instantiation of the abstract predicate class with NP, the circuit translation and the cited hierarchy theorem are written arguments. With `Trace` on `LEAN_PATH`, `lean -j2 -DwarningAsError=true Omit.lean` reproduced `Omit.log` with exit zero.

## 8. Precisely what the cap lacks

Set $m=c$. A uniform translation of these independent validity tests into promised labels with a sound $c$-candidate output would meet the premise. The cap itself bounds answer sets **on promised inputs**. On $B_G$ all original labels are 1, and the surviving fixed formulas still have label 1. A failed fixing has no required label. A panel could inspect other syntactic information, but the cap alone supplies no correctness guarantee for interpreting that information as survival.

For $m=2$ the nested words are 00, 10 and 11, whereas the promised bases always return 11. A two-word list derived solely from those two guaranteed prefix labels must miss some case. Nor is the cap concerned with a count of possible assignments. A single answer can have exponentially many witnesses. This rules out the label-only inference and identifies the consequence of a much stronger general bridge. It does not rule out all other uses of CNF syntax, prove hierarchy noncollapse, or decide the actual cap.
