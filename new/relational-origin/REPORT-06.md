# 06 · Can occurrence itself be derived?

[The elementary changes](REPORT-05.md) · [Lean](Occurrence.lean) · [Native three-call test](Return.obl) · [Exact residuals](evidence/residuals.txt) · [Sources](JOURNAL.md)

**Otherness can be recovered by asking which three changes cannot all take effect.** This is strictly about possible histories. A second result explains why a deterministic, symmetry-respecting choice from one particularly natural F22 state cannot make that state advance.

## 1 · What an occurrence could mean

Work on the full generated F4/F7/F8 profiles $V$ of [05](REPORT-05.md), with binary comparison $B$. We recovered the elementary changes $T_a(x)=x+B(x,a)a$ as exactly the comparison-preservers with minimal nonempty moved sets. That is an identification of maps. Four propositions now have different types.

* The map $T_a$ exists.
* It moves this target $x$. Equivalently $B(x,a)=1$.
* A given list of changes **could** each move the evolving target from some common starting point.
* This particular interaction was enacted. F20 records enactments in a trace.

[F12](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md) specifies the problem. [F19](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) distinguishes an identity of transformations from executing a rewrite. [F20](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) includes the empty trace and leaves permission and selection open. [F22](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) asks explicitly about realizing a query as a trace.

A direct countermodel to automatic enactment uses a positive pair $x,a$. Keep the same comparison model, permitted calls, initial target and continuation law. Select the empty trace in one expansion and $aa$ in another. Both calls in the second move the target. Its endpoint, its entire future response to every target-based continuation, and even the overall map are identical to the first. If an initial performed hit is stipulated, put the same witnessed prefix before this comparison and choose a hitting actor on its output. The prefix still does not decide whether the two further calls took place. A trace-sensitive view can tell them apart. The information in that view is additional. See `no_current_witness`.

This rules out a logical implication from the static register to actual enactment. A separate mathematical question remains. How much of the register can be recovered from *possibility* alone?

## 2 · Three calls recover the comparison

Give each nonzero profile its elementary change. Test a word of these changes by asking whether there exists **one** initial target such that every call moves the then current target. Denote the resulting bit by $L(h)$. This is a defined F16 feasibility question over profiles. All names may be tested, with no requirement that any be selected. A silent call fails this test even though its enactment could appear in an F20 trace.

For any nonzero $a,b$,

$$\boxed{B(a,b)=1\quad\Longleftrightarrow\quad L(aba)=0.}$$

Every two-letter word is possible. After the first call the possible targets are precisely the points that hit $a$, since $T_a$ permutes this set. Some such point hits $b$. If individual witnesses do not already hit both, fuse a witness of each. Now the second move adds $b$, so the answer to $a$ becomes $1+B(b,a)$. The third move is therefore impossible on exactly the positive pairs. This argument includes $a=b$ and does not require finite rank.

Thus nothing about the comparison of two distinct labels is learned from bare feasibility through length two. At length three the forbidden returns give the whole comparison table, even with the original points deleted. Adjoin the neutral row. Separating rows reconstruct every fusion by disagreement. This inverse uses exactly the hypothesis that the language came from full generated profiles. Arbitrary trace languages need not have this property. [Lean return_test](Occurrence.lean) proves the iff. [Return.obl](Return.obl) tests all 16 ordered generator pairs at rank four on all starting profiles.

## 3 · The exact state of possible occurrence

Take the bit $L$ as the view in F21. From here to the end assume finite rank $N$. Keep all starting points possible, including zero at the empty prefix. Let $S_h$ be the set of possible **current** targets after every call of $h$ was effective. Thus

$$S_\epsilon=V,\qquad S_{ha}=\{x+a:x\in S_h,\ B(x,a)=1\}.$$

The empty set is a rejecting sink, included for total queries on all strings. For a nonempty feasible word $a_1\cdots a_m$, the initial conditions on $x$ are exactly

$$B(x,a_i)=1+\sum_{j<i}B(a_j,a_i).$$

The sum is binary. This is the positive-word calculation from [self-identification](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7e352f8774f4d212946f99c1a329663e626f0de/new/self-identification/Proof.md#L42). Translating by $\sum_i a_i$ gives the terminal set. It is affine of codimension $\dim\operatorname{span}\{a_i\}$ and excludes zero, since the last actor still hits.

**Every affine set excluding zero arises, and its codimension is its minimum word length.** Here and below an affine set in this assertion is nonempty. Write the desired set as $s+U$. In $U^\perp$ choose a basis $b_1,\ldots,b_k$ with every $B(s,b_i)=1$. This is possible since $s\notin U$. Choose one hitting basis element and add it to every silent one. The simultaneous tests $B(x,b_i)=1$ describe exactly the desired set. Compile them into effective calls in this order by taking the next actor to be $G b_i$ where $G$ is the composition of previously compiled turns. Indeed $B(Gx,Gb_i)=B(x,b_i)$. This defines a word with exactly the desired **initial** set. Reverse its letters to obtain the desired **terminal** set, since each effective turn is its own effective inverse. The rank bound proves minimality.

**F22 states for this view are exactly these sets plus the initial space and the sink.** More strongly, inclusion of continuation languages equals inclusion of terminal sets. For each nonzero point $x$, the preceding construction can test the singleton $\{x\}$ as an initial set of a continuation. Thus a point possible on one side only certifies language noninclusion. The only reachable set containing zero is $V$, distinguishable from every proper state by a nonzero point. The converse follows by using the same witness for a continuation.

**At most two more calls always distinguish distinct states.** For each nonempty state $S$ the possible single letters are the complement of $(\operatorname{span}S)^\perp$. This separates different spans and detects the sink. Suppose two distinct proper states span the same $H$. They are the value-one sets in $H$ of different nonzero linear forms $f,g$. Choose a point in the first where $g=0$. The two tests $f=1$ and $f+g=1$ accept it and reject the entire second. Extend the forms to $V$, represent each by comparison, and compile by the two-call rule above. If one state is $V$, use a form $f$ hitting a chosen nonzero point where the other state's defining form vanishes, and repeat this argument. One letter is insufficient since $V$ and a single-hit hyperplane have the same possible next letters. See `two_readings` and the [state enumeration](occurrence.py).

This answers a weak realization question from F22 with one fixed view. After a shortest prefix of length $N$ that isolates $x\ne0$, the one-letter continuation answers are precisely $a\mapsto B(x,a)$. The neutral test can be supplied as the identically false bit. The zero row appears at the rejecting sink, which has **no** effective realization. This construction concerns F4 profiles, with no claim about every F9 function, a chosen execution law or an actual run.

## 4 · What history forces if another move is requested

Let $S=s+U$ be a proper feasible state and $k$ its codimension. Among all nonzero actors, exactly

* $2^{k-1}$ hit every current possibility,
* $2^{k-1}-1$ hit none,
* $2^N-2^k$ each hit precisely half.

Indeed the first two classes lie in $U^\perp$ where the answer is constant, and $s$ is nonzero as a functional there. An actor outside splits the affine set evenly. In the third case observing an effective call raises codimension by one. Thus a confirmed independent call always halves the possibilities. No frequency model is used.

**The last effective call always leaves a guaranteed next possibility, itself.** Already $T_a$ leaves its own reading invariant. Immediately after one confirmed call it is the unique guaranteed actor. Repeating it changes each actual target back while preserving the entire set of possible targets.

Here is the stronger result. Suppose one asks for a deterministic single actor from this F22 state alone, respecting every comparison symmetry that preserves the state as a set. Require only that the actor hit *some* compatible target. Write $R=U\cap U^\perp$. Such an actor exists exactly when

$$\dim R=1\quad\text{and its nonzero member }a\text{ satisfies } B(s,a)=1.$$

In that case $a$ is forced, hits **all** compatible targets, and the successor F22 state is **the very same** $S$.

**Proof.** For every $u\in U$ the turn by $u$ preserves $S$ as a set, so any selected actor must be fixed by it. Thus $a\in U^\perp$. An enabled choice now hits every point of $S$. Every turn whose name is silent to $S$ also preserves $S$, forcing $a\in\operatorname{span}S=U+\langle s\rangle$. It cannot belong to $S$ because it would have to hit itself. Thus $a\in R$, and acting translates $S$ by a member of $U$. [Lean no_escape](Occurrence.lean) verifies this part with the finite duality alternative explicit.

If $R$ has dimension greater than one, take $0\ne r\in R$ silent to $s$. The linear map

$$v\longmapsto v+B(v,r)s+B(v,s)r$$

preserves comparison by expansion since $B(s,r)=0$. Its square is identity. It preserves $S$, since on that set its change belongs to $\langle r\rangle$, and it sends $a$ to $a+r$. This excludes a fixed choice. If $R$ is one-dimensional and hit, its sole nonzero member is fixed by every preserving symmetry of $S$ because both $U$ and its radical are intrinsic. This proves sufficiency. At $V$ no nonzero choice is invariant under all turns.

**Consequence.** If the same state-only deterministic rule is used again it selects the same actor again. The actual target oscillates between two points. The possibility state stands still. This is a no-go result for an autonomous sequence of *distinct informational states* under the stated selector. Richer retained histories, marked operands, different views, and simultaneous actions are outside this claim. The Markov property alone does not impose this view or this choice rule.

## 5 · A check against overclaiming

At rank four the language has [242 states](evidence/residuals.txt) including the initial and rejecting states. Of the 240 proper feasible states, 75 admit a symmetry-respecting enabled choice. In all 75 the chosen transition returns to exactly that state. The first-call state has eight possible targets and only one guaranteed actor. At the other extreme a singleton identifies the actual target exactly and admits **no** such single choice. Knowing the target and choosing a direction are different requirements.

[07 · Which groups of actors are unavoidable?](REPORT-07.md) · [08 · Reconstruction from composition alone](REPORT-08.md)
