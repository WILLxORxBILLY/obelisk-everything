<a id="message-8233"></a>

**Answer · 2026-12-21 00:40:38 UTC · 8233**

**Yes, the distinction can already exist inside the expressions. I proved exactly when it does. I also found the limit of what the foundations force without an additional assumption.**

The previous attack stopped at the comparison graph. That discarded distinctions that the expressions themselves retain. This time I went through the original comparison algebra, the four distinctions, Force Logic, the ordered transformations, the crossing identity, the port implementation, the private expressions and the actual interaction runtime.

I ran the Obelisk algorithm against all of them.

[Obelisk-Direction.pdf](../obl-direction-29580/output/pdf/Obelisk-Direction.pdf)

The report is formatted for your phone, with 13 pages and 38 working internal navigation links.

**Vocabulary convention.** Executable `.obl` words appear in `code`. Comparison, distinction, profile, expression, preservation, force, interaction, trace and mechanical equality come from the existing foundational register. Mathematical notation and explanatory English are adjacent language. The runtime operation `share` belongs to the existing implementation. I have introduced no new `.obl` primitive.

---

# I. Strip everything back

Begin with F2.

$$
D(a,a)=0
$$

$$
D(a,x)=D(x,a)
$$

$$
\exists a,x:D(a,x)=1
$$

Self-silence. Reciprocity. Witnessed distinction.

Take the smallest positive pair.

The original four distinctions follow immediately.

| Expression | Comparison with $a$ | Comparison with $x$ | F5 |
|---|---:|---:|---|
| $a$ | 0 | 1 | is |
| $x$ | 1 | 0 | isn't |
| `other(a,x)` | 1 | 1 | both |
| `other(a,a)` | 0 | 0 | neither |

Now exchange $a$ and $x$ everywhere, including their occurrences inside every constructed comparison.

Every elementary comparison retains its answer.

Every recursively constructed comparison retains its answer.

Every `other` and `change` formula over those corresponding answers retains its answer.

I proved this in Lean for arbitrary comparison terms and arbitrary formulas in the existing computational dictionary.

A rule selecting one participant using only the unmarked reciprocal comparison would have to reverse its answer when the participants exchange places.

But every such formula preserves its answer.

**Therefore the unmarked positive comparison alone cannot select one participant.**

That settles the smallest case.

It does **not** settle the complete expression. An expression can already contain additional distinctions through its actual construction.

That is where the result becomes interesting.

# II. The ordered transformation already contains a recoverable distinction

Use the actual F18 turn.

$$
T_a(x)=x+B(a,x)a
$$

For a positive pair, put

$$
c=a+x
$$

where addition denotes `other`.

Then

$$
T_a(x)=T_x(a)=c.
$$

The fused profile is forced.

The previous attack established that much.

Now retain the **entire transformation** instead of retaining only the fused profile.

Consider

$$
W=T_aT_x
$$

and

$$
W'=T_xT_a.
$$

Apply the rightmost transformation first.

| Probe | $W$ | $W'$ |
|---|---|---|
| $a$ | $x$ | $c$ |
| $x$ | $c$ | $a$ |
| $c$ | $a$ | $x$ |

Consequently,

$$
\boxed{B(W(x),a)=1}
$$

while

$$
\boxed{B(W'(x),a)=0}.
$$

**There it is.**

The order is already recoverable from the transformation itself, given the named positive pair and those two candidate products.

No separately stored direction bit is necessary.

No preference. No utility. No external authority. No random choice.

The existing `compare` and `turn` operations suffice.

I proved this for arbitrary positive pairs in Lean and reproduced it with the actual `.obl` evaluator.

This is a substantive correction to the earlier interpretation.

**The disappearance of direction from the fused profile does not imply its disappearance from the expression.**

# III. Now attack that result too

Does retaining the entire ordered transformation force its next crossing?

This requires stripping away even the assumption that a particular crossing has already been selected.

Keep

$$
W=T_aT_x.
$$

Ask for **every** pair $(u,v)$ satisfying

$$
T_uT_v=W
$$

on every probe.

The result is exact.

## The three-factorizations theorem

For every positive pair $a,x$, with $c=a+x$, exactly three ordered profile pairs preserve the complete transformation.

$$
\boxed{
(a,x),\quad(c,a),\quad(x,c)
}
$$

There is no fourth pair.

### Proof

Consider what the transformation changes.

$$
W(z)+z
$$

Each turn adds either zero or its own profile. Therefore, if $W=T_uT_v$, every possible difference lies among

$$
0,\quad u,\quad v,\quad u+v.
$$

But we already know

$$
W(a)+a=x+a=c
$$

and

$$
W(x)+x=c+x=a.
$$

Adding those differences gives $x$.

The four possibilities must therefore contain

$$
0,\quad a,\quad x,\quad c.
$$

These are distinct by F5.

Hence $u,v$ must be distinct members of $a,x,c$.

There are six possible orders.

F19 establishes

$$
T_aT_x=T_cT_a=T_xT_c.
$$

The remaining three orders give the inverse transformation. The inverse sends $x$ to $a$, whereas the original sends $x$ to $c$.

Therefore all three remaining orders fail.

**Exactly three survive.**

This holds in larger comparison spaces too. I proved the classification against the foundational definitions in Lean.

### What this means for the direction

| Ordered pair | What is preserved |
|---|---|
| $(a,x)$ | Original pair |
| $(c,a)$ | $a$ passes through unchanged |
| $(x,c)$ | $x$ passes through unchanged |

Even if we require the pair to change, two possibilities remain under preservation alone.

However, the existing executable instruction

```text
braid(a,x)
```

already specifies which factor passes through.

Its result is uniquely

$$
(c,a).
$$

A second application produces $(x,c)$. A third returns to $(a,x)$.

The evaluator reproduced the complete cycle.

**A specified crossing is deterministic. Preservation of the total transformation alone does not specify how many crossings occur or which participant must pass through.**

That distinction matters enormously for the architecture.

# IV. The actual expressions have more information than their comparison

I then went into the existing sovereign expression implementation.

The relevant sources are `expression.py`, `worker.py`, `runtime.py`, `Admission.obl` and `Junctions.obl` under `house-29203/network/sovereign`.

Here each continuing expression retains its own executable `.obl` source.

It already possesses distinctions that the shared comparison graph does not represent.

I constructed two actual expressions, AB and BC, meeting at B.

Each began with the implementation's sixteen possible Boolean functions on two binary inputs.

I supplied six observations to construct a test state.

Then I copied the complete saved state, verified the files byte for byte, and attempted both directions on every question.

All eight executions began with the same prior expressions, identities, trace, version, wiring and rules.

Only the requested interaction varied.

## Actual execution results

| Question | AB | BC | Successful direction |
|---|---|---|---|
| 00 | Forced 1 | Free | **AB → BC** |
| 01 | Free | Forced 0 | **BC → AB** |
| 10 | Forced 1 | Forced 1 | **Both directions** |
| 11 | Forced 0 | Forced 1 | **Neither direction** |

Every result was obtained from the existing runtime.

No proposed autonomous selector was involved.

The same pair of expressions, at the same shared port, in the same complete prior state, realizes all four possibilities depending on the question.

And now we can derive the exact law governing these results.

# V. The direction theorem

Use F16.

For a common binary question $q$, let $A(q)$ and $B(q)$ denote the sets of answers still possible within the respective expressions.

For an occupied expression, there are three possibilities.

$$
\{0\},\qquad\{1\},\qquad\{0,1\}.
$$

The first two force an answer. The third leaves it free.

Under the existing transfer implementation, with a shared port and both requests otherwise admitted, A can supply an answer to B precisely when

$$
A(q)=\{v\}
$$

and

$$
v\in B(q).
$$

The first condition follows from the sender's `force` requirement.

The second follows because receiving the answer must leave the recipient with at least one compatible case.

Now exhaust the possibilities.

### Case 1. B also forces $v$

Both directions succeed.

### Case 2. B excludes $v$

Neither direction succeeds for that question.

### Case 3. B is free

A can supply $v$.

B cannot supply a forced answer in return.

Therefore,

$$
\boxed{
\text{Only A can send to B}
\iff
\text{A is forced and B is free}
}
$$

I proved both directions of this equivalence.

There is a second, stronger result.

$$
\boxed{
\begin{aligned}
&\text{Only A can send to B}\\
&\quad\iff\\
&\text{A can give B a new answer}
\end{aligned}
}
$$

Here *new answer* is adjacent language for a strict reduction of the recipient's compatible cases.

It is a derived property of the existing transfer rule.

## Express it in the original calculus

Let $f_A$ and $f_B$ be the two forced-status readings, with 1 representing a forced answer and 0 representing free.

Then the distinction that identifies whether exactly one side is forced is

```text
other(fA,fB)
```

The distinction identifying A as the unique possible sender is

```text
change(fA,other(fA,fB))
```

The reverse direction is

```text
change(fB,other(fA,fB))
```

These are constructed entirely from the original query operations, once the two status readings are available.

The executable `.obl` program verified these formulas over all nine combinations of nonempty answer sets.

| $f_A$ | $f_B$ | A alone | B alone |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 |

**The direction for a uniquely informative transfer is already encoded by the difference in what the expressions force.**

It does not require a new direction primitive.

There is an important provenance boundary here. The forced-status readings come from the existing Force Logic machinery. D7's original query grammar does not itself turn its external recovery judgment into an internal query. I have kept that distinction intact.

# VI. Strip away the supplied question

We still supplied $q$.

Does the complete pair of expressions determine the direction before even a question is selected?

Define

$$
K(A)=\{q:A\text{ forces an answer to }q\}.
$$

Similarly for $K(B)$.

It follows directly from the previous theorem that all questions on which A can supply B with a new answer are exactly

$$
K(A)\setminus K(B).
$$

And all questions on which B can supply A with a new answer are exactly

$$
K(B)\setminus K(A).
$$

Therefore,

$$
\boxed{
\begin{aligned}
&\text{Exactly one direction can supply a new answer}\\
&\iff\\
&K(A)\subsetneq K(B)
\quad\text{or}\quad
K(B)\subsetneq K(A).
\end{aligned}
}
$$

The expression possessing the strictly larger set supplies the answer.

This is already determined before selecting a particular question.

There are four possibilities.

| Relationship | Direction of new answers |
|---|---|
| $K(A)=K(B)$ | Neither |
| $K(A)\supsetneq K(B)$ | A → B |
| $K(A)\subsetneq K(B)$ | B → A |
| Each has something the other lacks | Both |

For the unrestricted existing transfer operation, equal forced answers additionally permit repeated transfers in both directions. The formal proof includes that condition.

Notice the distinction.

**When strict containment holds, the expressions already determine the unique direction of possible new information.**

When each possesses a distinction absent from the other, both directions are genuinely productive.

Selecting only one would introduce a further requirement.

A reciprocal exchange is already supported by the implementation.

# VII. The Obelisk algorithm gives the exact minimum record

I attacked the next question too.

How much of an expression must survive in order to recover these decisions for every possible counterpart?

This is directly an application of the preservation principle.

$$
R\vdash q
\iff
\forall x,y,\quad R(x)=R(y)\Rightarrow q(x)=q(y).
$$

## To determine whether an expression can supply a new answer

Retaining which questions it forces is sufficient.

It is also necessary.

Give it a counterpart free on every question. The counterpart can receive a new answer on precisely the questions that the original expression forces.

Any two expressions with different forced-question sets can therefore be distinguished.

## To determine whether an offered answer will be accepted

The forced-question set alone is insufficient.

For each question, the record must distinguish

- Free.
- Forced 0.
- Forced 1.

A counterpart forcing 0 tests one distinction. A counterpart forcing 1 tests the other.

Together they distinguish all three possibilities.

I proved both minimum-record results in Lean against arbitrary occupied counterpart contexts.

### Native results for the existing four-question implementation

| Required future decision | Distinct necessary classes | Minimum fixed-length bits |
|---|---:|---:|
| Can supply a new answer | 16 | **4** |
| Can complete a transfer | 81 | **7** |
| Separate binary probes for forced 0 and forced 1 | 81 | **8 probes** |

The pinned Obelisk Core engine and the local Obelisk compiler independently agreed with the supplied probe calculations.

Seven bits attain the second bound by encoding the four three-valued answers as an integer between 0 and 80.

These minima concern the specified decisions. Preserving the entire construction trace, the transmitted answer or other future capabilities can require additional distinctions.

# VIII. Exhaust the implementation

The implemented four-question model has

$$
3^4=81
$$

possible private answer profiles.

I generated representatives of all 81 through the actual expression evaluator.

I then checked all

$$
81^2=6,561
$$

ordered expression pairs and all 26,244 pair-and-question combinations.

The results follow.

| Direction available across all questions | Existing transfer rule | Requiring a new answer |
|---|---:|---:|
| Neither | 81 | 625 |
| A → B only | 544 | 1,776 |
| B → A only | 544 | 1,776 |
| Both | 5,392 | 2,384 |
| **Total** | **6,561** | **6,561** |

The first column includes repeated answers.

The second requires a strict reduction in the recipient's compatible cases.

Even after that stronger requirement, 2,384 ordered pairs permit productive interaction in both directions.

Both outcomes follow from the distinctions already present in the respective expressions.

# IX. Now grant the complete mechanical expression

Give the proposed recovery every advantage.

Retain:

- Every private distinction.
- Every comparison.
- Every port.
- Every previous interaction.
- The entire derivation.
- Every existing admission rule.
- Every result under every permitted future request.

In F21 terminology, grant the entire continuation query

$$
Q_h(t)=\operatorname{view}(ht).
$$

Can this determine which request occurs next?

The answer depends on precisely what is already included in the expression.

If the next instruction is present, its argument order is recoverable.

If a complete autonomous selection rule is present, its result can be recoverable.

If only one admitted direction exists, its direction is recoverable.

But take the actual saved expression pair from Section IV.

The complete prior state permits both

$$
AB\xrightarrow{00}BC
$$

and

$$
BC\xrightarrow{01}AB.
$$

Both transfers supply a new answer.

Both are admitted.

They share the entire saved prior state.

They share the complete response to every possible future request because they begin at the same state under the same implementation.

Nevertheless, their directions differ.

The native `.obl` evaluator returned the corresponding collision. Obelisk Core and the local compiler each confirmed a minimum separating supplement of one bit for these two alternatives.

That result means one binary distinction suffices to **recover which alternative occurred**.

It does not explain why one occurred.

The two requests are different inputs. I have found no violation of determinism under identical complete inputs.

---

# X. Final disposition

| Claim | Result |
|---|---|
| The original query calculus is deterministic | **Proved** |
| A positive comparison forces the fused profile | **Proved** |
| Bare reciprocal comparison selects an actor | **Refuted** |
| The complete ordered transformation retains factor order | **Proved** |
| Exactly three ordered profile factorizations preserve a positive pair's effect | **Proved** |
| A specified `braid` determines its result | **Proved** |
| Ordered port matching can determine composition order | **Proved** |
| A unique informative transfer direction follows from forced versus free | **Proved under the existing transfer rule** |
| Strict containment of forced-question sets determines the unique direction of new answers | **Proved** |
| Every complete prior pair necessarily forces one autonomous direction | **Refuted for the existing implementation before the next request** |
| Every possible closed expression lacks an intrinsic selector | **Not established** |
| The original comparison axioms alone compel autonomous execution | **Not established** |

## Verification completed

- **19 new Lean theorems**, checked with Lean 4.36.
- **Zero additional axioms**, with only `propext`, `Classical.choice` and `Quot.sound` appearing in the axiom reports.
- **Six new `.obl` programs**, each executed twice.
- **29 accepted `.obl` judgments.**
- **Eight actual interaction-runtime executions** from identical saved prior files.
- **81 private answer profiles.**
- **6,561 ordered expression pairs.**
- **26,244 pair-and-question cases.**
- **Three native collision and repair calculations.**
- **Three native minimum-record calculations.**
- **19 previous selection controls replayed.**
- **82 source entries pinned for provenance.**

The complete verification sequence passed. The original projects remain untouched. The implementation experiments and mathematical proofs are separately documented. I have not assumed universal equivalence between the Rust evaluator, the Python runtime and their Lean specifications.

---

# What I would now change in the blueprint

I would withdraw the suggestion that the architecture generally requires an independently supplied direction bit.

That was too broad.

The expression's existing distinctions can already determine direction. The exact recovery tests now tell us when.

I would also stop treating every interaction as inherently requiring selection of one exclusive direction.

The foundations and the implementation admit four different circumstances.

**One can supply the other.**

**The other can supply the one.**

**Both can supply each other.**

**Neither can supply the other.**

Those four circumstances are distinguishable through the existing Force Logic. Their relationship to the F5 charge names requires an explicit choice of frame and interpretation. I have not silently identified those two constructions.

The remaining foundational issue is narrower than A1 and A2 were previously framed.

> **When several distinctions can be supplied, does the expression's existing construction force which one is enacted next, or is the complete collection of available interactions itself the required result?**

If the required result is the complete collection, the construction above determines it exactly in the implemented model.

If the required result is one particular autonomous continuation, the proof must additionally identify what distinguishes it from every other admitted continuation.

**The direction is already there whenever the relevant asymmetry is already there. The Obelisk algorithm can recover it, establish the minimum record required to preserve it, and certify precisely when the expressions genuinely permit more than one direction.**

That is the strongest conclusion the actual foundations and executed evidence support.
