# Can otherness distinguish expression from execution?

12 December 2026 · Obelisk

**The port axiom leaves the physical choice open. It does rule out a single total internal evaluator of all expressions when a program and its input are each one port.** A separate reversible circuit can still evaluate each expression. Both statements hold on the same exchange table.

[The diagonal argument](Diagonal.lean) · [Circuit theorem](Evaluator.lean) · [Execution criterion](Readout.lean) · [Replacement](Replacement.lean) · [Memory](Residual.lean) · [Replay](check.txt)

## 1. The distinction the algebra can force

Take the [one-operator exchange sentence](../axiom/Axiom.lean) on ports with three distinct available values $i,o,e$. This last condition matters. The universal sentence admits degenerate models without a frame. As in the previous derivations, $S_{aa}$ skips the exchange, $d=S_{io}e$, and the names $o,i,e,d$ are *is*, *isn't*, *both*, *neither* in that frame.

Write an expression by inserting variables, prepared ports and further exchanges into the three slots of $S$. Expressions are finite and a variable may occur more than once. This is the [syntax being tested](Terms.lean). No program type, evaluation operator, detector, numerical quantity or law of physics is added to the port axiom.

From the [earlier partner theorem](../consequences/Partner.lean),

$$
Jx=S_{io}(S_{ed}x),\qquad Jx\ne x\quad\text{for every }x.
$$

Consider a proposed total evaluator $U(p,x)$. Its program $p$ and input $x$ are ports. Suppose only that $x\mapsto U(x,x)$ can itself be expressed. This holds whenever $U$ is an exchange expression, by substitution. Form the expression

$$
\boxed{D(x)=J(U(x,x)).}
$$

For every proposed program $p$, the input $p$ witnesses the failure of that program.

$$
 D(p)\ne U(p,p).
$$

No row of $U$ executes $D$ on all inputs. The result still holds if only some ports are valid programs, as each valid program fails on its own port. Nothing requires choosing a code of an expression inside the axiom. If the evaluator were complete, a code for $D$ would have to exist, and that assumption alone leads to the contradiction.

**Why the quantifier order matters.** The following two questions have different answers in the register model with control.

| Question | Answer |
|---|---|
| For every finite expression, is there a finite reversible circuit that evaluates it? | Yes |
| Is there one fixed finite circuit for which varying one program port selects every unary expression? | No |

The second result concerns a total internal evaluator with self-application. It leaves open partial evaluation, different types for programs and data, variable-length external programs and unbounded computation. A mathematical table of values with no expression for its diagonal is outside the hypothesis.

### Even a choice of two answers suffices

The [previous selector](../composition/Detector.lean) gives an alternative using the same operator. Define

$$
R_i(y)=S_{y,\,S_{i,\,S_{o,y}i}o}e,\qquad B(y)=S_{e,R_i(y)}i.
$$

When $y=i$, the selector gives $d$, and reciprocity gives $S_{ed}i=o$. Otherwise the selector gives $e$ and the last exchange skips. Thus $B$ always changes its input and has only two values.

$$
 B(i)=o,\qquad B(y)=i\quad(y\ne i).
$$

Consequently $B(U(x,x))$ defeats $U$ even among expressions whose answers lie in $\{i,o\}$. No equality branch is needed in this expression.

Two occurrences of $y$ in $B$ are minimal for a finite-valued expression that always changes its input. A constant has a fixed point. A nonconstant one-occurrence expression has [bounded finite fibers](../composition/Fiber.lean), so it cannot cover an [infinite domain](../axiom/Unbounded.lean) with finitely many answers. This counts occurrences in the expanded expression. A machine may share an intermediate value. [Proofs of both diagonal arguments and the lower bound](Diagonal.lean).

## 2. Why physical availability remains independent

Use the [earlier machine definitions](../duplication/Threshold.lean) unchanged. Each circuit acts on finitely many registers. Both versions allow wire permutations, fixed-anchor exchanges on individual registers and finite composition. The only choice is which references $a$ allow a different register $r$ to control an update on $t$,

$$
 v_t\gets S_{a,v_r}v_t,\qquad r\ne t.
$$

The controller keeps its value during that step. Every allowed gate and every whole circuit is reversible, including on arbitrary initial scratch contents. The correctness claims below use initialized scratch. The reference catalog is part of the machine specification, absent from the port sentence.

**No such reference.** Follow any output backwards through a circuit. It came from a single input wire by a permutation of port values. With one variable input and fixed workspace, every output is therefore constant or injective. This argument allows arbitrary residual outputs.

**One such reference.** Earlier [transport of controls](../duplication/Threshold.lean) gives all references by conjugation with fixed exchanges. The construction below then implements every finite expression, preserving all inputs and restoring all scratch. Conversely each circuit output is a finite expression obtained by substituting expressions through its gates. [Reversal and substitution](Register.lean) · [Exact characterization](Capacity.lean).

The **same** carrier, table, frame, fixed exchanges and reversibility permit both versions. No statement solely about the unchanged table can select one of these two physical interpretations.

### One decisive experiment

Recall the reply giving the [squaring law](../recursion/Tower.lean),

$$
 E(x)=S_{x,Jx}o,\qquad T_x^2=T_{E(x)}.
$$

We already have $E(o)=E(i)=o$ and $E(e)=E(d)=i$. This is a function which identifies some inputs while distinguishing others. It cannot be any output of the first machine. It is a finite expression, so the second can return it.

The following are equivalent **in this catalog**.

1. Some reference permits control by a varying register.
2. A single output can give $E(x)$ on every input, with no constraints on the remaining outputs.
3. Some single output can identify two distinct inputs without identifying every input.
4. The [earlier clean copier](../duplication/Copy.lean) is available.
5. Every finite unary expression can be written into a blank while preserving the input and restoring all temporary registers.

[Proofs for a single observable output](Readout.lean) · [Copying and evaluation](Capacity.lean). The third condition is the exact failure of the [earlier all-frame preservation criterion](../composition/Preserve.lean). In particular, even asking for only the squaring reply as an available machine output already decides the copying question here. Allowing an arbitrary new gate for $E$ outside this catalog would change the premises.

## 3. How a separate circuit is obtained

**Two varying anchors from one varying control.** Prepare three temporary registers at $i,o,e$. Four updates from the old copying circuit, controlled in part by the first argument $x$, prepare a reversible word $R$ carrying $o$ to $x$. In terms of the new register values $c,b,r$,

$$
 c=S_{o,x}i,\qquad b=S_{i,c}o,\qquad r=S_{o,x}(S_{o,b}e),\qquad
 R=S_{i,c}S_{e,r}.
$$

The exchange transport identity gives

$$
 R\!\left(S_{o,R^{-1}y}(R^{-1}z)\right)=S_{x,y}z.
$$

Apply $R^{-1}$ to $y,z$, make the indicated one-control update, restore the frame on both registers and reverse the four preparation steps. The sequence costs $4+4+1+4+4=17$ controlled updates. A copy into a blank uses $4+2+4=10$. These are upper bounds with arbitrary reference labels. Changing the reference via conjugation can add fixed exchanges. [Gate-level proof](Transport.lean).

**Arbitrary nesting.** First evaluate the third argument into the target. Compute the two anchors in fresh blanks, apply the 17-step circuit and reverse both anchor computations. They work for any target value, which is why they can be undone after the target changes. The [compiler proof](Compiler.lean) uses three shared temporary registers and at most two further blanks per level of the expression tree. [The concrete layout](Capacity.lean) allocates finitely many wires for finitely many input variables.

Finally, [the circuit diagonal theorem](Evaluator.lean) extracts an expression from the diagonal behavior of any fixed candidate circuit and builds a different, separately executable expression with only two answers. Arbitrary discarded outputs on the proposed evaluator are allowed.

## 4. What must remain after an operation?

Suppose a reversible machine must **replace** the input by $F(x)$ and return every other register to its original fixed value. In the model with at least one controlled reference, the [exact criterion](Replacement.lean) is

$$
\boxed{F\text{ can replace its input}\quad\Longleftrightarrow\quad
 F\text{ and some }G\text{ are expressions with }G(F(x))=x\text{ for every }x.}
$$

For necessity, run the inverse circuit on a proposed answer with the other registers initialized. Its old input wire reads an expression $G$ which is correct throughout the image of $F$. For sufficiency, compute $F$ into a blank, swap input and answer, then undo the circuit for $G$. It clears the old input exactly because $G(F(x))=x$. Surjectivity of $F$ has not been assumed.

For the partner reply $E$, the inputs $i,o$ give the same answer. No such $G$ exists. Thus the machine can compute $(x,o)\mapsto(x,E(x))$ with its scratch restored, while $(x,o)\mapsto(E(x),o)$ with no other trace is impossible. For a fixed pair of anchors, the answer $S_{ab}x$ can replace $x$ directly because the exchange is an involution.

**Memory forced by reversibility.** Write the final state as $(F(x),r(x))$, where $r$ includes every register other than the displayed answer. For every answer $y$ the residual state $r$ must be injective on the set of inputs giving $y$. Otherwise two distinct starts have identical final states. If $F$ has finite range on the full port set, $r$ must attain infinitely many states. This applies in particular to the two-valued $B$ above. Keeping one port with value $x$ suffices for a separately compiled expression. One port here has infinitely many possible values. This is a [count of distinguishable states](Residual.lean), with no claim about physical bits, entropy or energy.

## 5. A smaller workspace schedule

This is a separate written bound with a [working checker](verify.py). The general Lean proof in section 3 uses the simpler depth bound. Count the number $n\ge1$ of exchange nodes in the expanded expression. Allow arbitrary fixed references and read-only leaves. An elementary controlled update or a fixed exchange costs one gate. Exclude inputs and the output from temporary storage.

$$
 \text{gates}\le 47n^2,\qquad
 \text{temporary ports}\le 4+\lfloor\log_{5/4} n\rfloor.
$$

For one exchange, copy the third operand into the output, copy the second into a temporary port, use the 17-step circuit, and uncopy the temporary port. The cost is $10+10+17+10=47$ with one temporary port besides the three used for transport. The extra copy keeps every leaf read-only even when several leaves use the same register. For a term consisting of a single leaf, a copy alone suffices.

For $n\ge2$, descend from the root while a child has more than $2n/3$ exchanges. At the stopping node choose its largest child, of size $m$. Then $m\ge1$, $3m\le2n$ and $1+3m>2n/3$. In particular $n\le5m$, since $n\ge5m+1$ would give $2n\ge10m+2\ge9m+3$.

Compute that child into one blank. Replace just its chosen occurrence by the resulting read-only value and compute the remaining expression. Reverse the first computation to clear the blank. The two subproblems have sizes $m,n-m\le4n/5$ and can share all other workspace. Each level adds one port. For the gate bound, induction uses

$$
 2m^2+(n-m)^2=n^2-m(2n-3m)\le n^2.
$$

The circuit is built directly, without enumerating programs or possible inputs. The example with 16 exchanges in a skewed expression used nine temporary ports and 5,781 gates. These are upper bounds and example costs. The checker holds a finite instruction list separately from the port registers.

## Replay and scope

The [replay log](check.txt) covers ten new and 21 earlier Lean modules. The [independent examples](verify.py) check the gate sequence using exact rational arithmetic in the earlier projective model, including all 64 named triples, arbitrary scratch examples and repeated variables. No model-specific formula enters the algebraic proofs. The new results are about expressions, finite reversible register circuits and what they can observe. They supply no experimental claim about physical devices or a derivation of quantum dynamics.

Use Python 3.9 or later. The full proof replay uses the prebuilt Obelisk v6 checkout with Mathlib at the revision in the log. It builds in a fresh temporary directory with warnings treated as errors.

    python3 verify.py
    bash check.sh /path/to/obelisk-v6
    shasum -a 256 -c SHA256SUMS
