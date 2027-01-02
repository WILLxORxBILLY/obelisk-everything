# 83 · A Boolean decision can be a word of turns

[Network](REPORT-82.md) · [Linear alternative and the exact gate](REPORT-84.md) · [Experiment](contact.html) · [Code](contact/compiler.py) · [Lean](contact/Contact.lean)

**A single prepared destination suffices to implement any Boolean predicate of the supplied comparison row.** All other occupants can stay fixed throughout. The program is a predetermined list of ordinary current-resident turns. It takes no measured bit as a branch input. The three states forced by a positive plane determine both the construction and its cost. Requiring the identical program to toggle two starting values cleanly collapses the class to affine functions at grade level.

This is a theorem about a particular legal contact grammar. The initial arrangement, inputs, available calls and execution of a chosen word are premises. It neither synthesizes an unknown comparison table nor says that the word will be selected.

## Interface

Supply A, controls $R_1,\ldots,R_n$ and a current destination T. The controls are mutually silent and silent to T. Write $r_i=B(A,R_i)$ and $h=B(A,T)$. Treat all rows r with $h=1$ as possible. The full cube hypothesis is needed for the lower bounds. Such a family exists, for example by pairing A with a vector t, and taking $R_i=d_i+r_i t$ with independent mutually silent $d_i$ perpendicular to the plane and $T=t$. Add dual readers in the ambient space if separation is required. This describes inputs, without granting generated roles. Independent alternative inputs are not free working memory.

Only A or one of the controls may act on the destination. No control is updated. On a hit by Y the grade adds Y. For the signed result assume the ordered lift of [81](REPORT-81.md) with associative right multiplication, central signs, commutation sign determined by the pairing, and every element of order dividing four. A designated inverse call multiplies by the inverse on a hit. It can be implemented by three positive orientations of the same total call, since the hit bit against that actor is unchanged. Grades do not need this lift.

For any $f:\{0,1\}^n\to\{0,1\}$ require the terminal value to equal $TA$ if $hf(r)=1$ and T otherwise. A stationary refusal has no externally observed bit in this definition. If h is zero every actor is initially silent to T and no operation changes it.

## The trit is derived

Assume $h=1$. Write j for the parity of actual A additions and $u=B(A,Y)$ for the current destination Y. Then $B(R_i,Y)=r_i j$. The reachable pairs $(u,j)$ start at $(1,0)$ and stay in the three-element set below. Label these positions by residues modulo three.

| z | u, j | Offer A | Offer a control with $r_i=1$ |
|---:|---|---:|---:|
| 0 | 1, 0 | 1 | 0 |
| 1 | 1, 1 | 0 | 2 |
| 2 | 0, 1 | 2 | 1 |

Thus $A:z\mapsto1-z$ and $R_i:z\mapsto(-1)^{r_i}z$. A control with $r_i=0$ acts trivially. This is an exact projection, with no supplied third symbol. At a nonzero row j is observable in the full algebra from any hot control's comparison. At the zero row all controls miss and the two reachable grades just alternate under A. In particular the clean target answers imply $z=f(r)$ even at zero. None of those observations are used as a routing mechanism.

## The cost law

Use characters $\chi_S(r)=(-1)^{\sum_{i\in S}r_i}$ with arithmetic over **the field of three elements**. On the binary cube they form a basis because the character table multiplied by its transpose gives $2^n I$, invertible modulo three. Write $s(f)$ for the number of nonzero coefficients of f in this basis. Let $D(f)$ be the least number of single-coordinate changes in a walk of subsets starting at the empty set and visiting the support. The final subset is free. Offline discovery of a shortest walk is not being charged as a turn.

**Theorem 1.** For the minimum number L of fixed-actor calls, including misses,

$$s(f)+D(f)\ \le\ L\ \le\ 16s(f)+32D(f)+18$$

with inverse calls allowed. A forward-only word has the same order of growth. Constant zero and one have lengths 0 and 1.

**Lower bound.** Each occurrence of A contributes one constant to the affine recurrence for z, multiplied by all later reflection slopes. Its term is therefore a signed character of the parity subset of later control letters. A word on the clean input starts at zero. At least $s(f)$ A calls are needed. Reading the word backward, each control letter takes one cube step. The positions at the A calls must include every surviving character. At least $D(f)$ control calls are needed. These costs add. On a restricted domain the corresponding lower bound minimizes over ternary extensions of the required answers, since untested rows need not return a clean answer.

**Synthesis of a translation.** Put $g=f-f(0)$ over the ternary field. We construct a word W acting on the trit by $z\mapsto z+g$. Choose a support-visiting walk as above. Take the empty set followed by first visits to all remaining support vertices in walk order. Include a coefficient zero at the empty set if needed. The coefficients of g add to zero since $g(0)=0$.

Let $p_i$ be the running coefficient sum represented in $\{-1,0,1\}$, starting and ending at zero. Its ordinary integer difference at each vertex represents the corresponding coefficient modulo three. Split it as the difference of indicators of $p_i=1$ and $p_i=-1$. Each indicator changes by alternating signs, beginning with a rise and ending with a fall. Hence one needs two even-length lists of characters, each with alternating contributions. For the positive indicator use its change vertices in reverse order. For the negative indicator use them forward. In each list the first required sign is minus and the last plus.

For an even list of vertices, walk from the empty set through them and back, issuing A at the listed vertices and using one control per changed coordinate. The total slope is one. The suffix subset at each A is its listed vertex, because the walk closes. The A contributions alternate minus, plus, as required. Concatenating the two lists gives the translation. Skipping intermediate vertices by shortest cube paths cannot cost more than going through them. Each list travels at most $2D(f)$ and uses at most $s(f)+1$ source calls. Thus $|W|\le4D(f)+2s(f)+2$. This argument is constructive given the walk. The executable uses nearest unvisited vertices or a full reflected Gray order, without claiming those are shortest for arbitrary support.

**Remove the invisible residue.** A projected identity could leave a different grade or central sign. This is the reason for the following fourth power. For a fixed row where g is zero, W returns the same trit from every starting trit. The exact hit subword on the next repetition is identical because each intermediate hit depends only on the projected state and the fixed row. It therefore appends the very same group element. Four repetitions remove that element exactly. Where g is nonzero, four repetitions still translate by g because $4=1$ modulo three. This is the only use of the exponent-four assumption in the cleanup. At the zero row j may be tracked formally, with the same repeated hit subword.

Read products of programs below in execution order.

| Initial truth value | Fixed word | Reason |
|---|---|---|
| $f(0)=1$ | $W^4\, A\, W^{-4}$ | On true rows the wrapper is signed identity. On false rows it sends 0 to 2. A misses there, and the wrapper unwinds. |
| $f(0)=0$ | $A\, W^4\, A^{-1}\, W^{-4}$ | Start at 1 after A. On true rows the wrapper sends 1 to 2 so the inverse misses. On false rows the wrapper is signed identity and the inverse cancels A. |

This gives the stated bound. Also $W^{12}$ is the exact identity on the relevant states, since three repetitions reset the trit and four such blocks cancel. Replace $W^{-4}$ by $W^8$ and $A^{-1}$ by three A calls for a forward-only version. [Lean](contact/Contact.lean) proves the cleanup implication under its explicitly stated fibre condition. The argument above establishes that condition here.

### A sharp exponential separation on one familiar function

For $f(r)=\prod_i r_i$, every character coefficient is $\pm2^{-n}$ modulo three. Every vertex must be visited. At least $2^{n+1}-1$ calls are therefore necessary. The reflected Gray order gives a signed word of length at most $32\cdot2^n+2$ for $n\ge1$ because each of the two lists traverses at most a full Gray cycle. Consequently the exact asymptotic cost is $\Theta(2^n)$. This is a lower bound for a **single mutable destination**, not for Boolean circuits or arbitrary Obelisk programs. [84](REPORT-84.md) computes this same answer with $4n+1$ calls when the controls are available for temporary use and exactly restored.

![Costs on the fixed and mutable interfaces](evidence/ct-cost.svg)

## The operational price of reuse

**Theorem 2.** Under the same fixed-source grammar, suppose one word must work starting from *either* T or $TA$. It must interchange those two when f is true and fix them both otherwise. At grade level, this is possible **iff f is affine over the binary field**. For literal signed interchange, all linear f are possible. A constant term one is possible for an involutive source. If the all-zero control row can have $A^2\ne1$, it is impossible. These cases settle both a fixed source square and the uncalibrated all-signatures domain. No classification is claimed for promises coupling the source square to the row.

**Proof.** For every nonzero row the two endpoint constraints fix the action on 0 and 1, hence also on 2. Its orientation as a permutation of three letters is $(-1)^{f(r)}$. Every word has orientation

$$(-1)^{\#A+\sum_i r_i\#R_i}.$$

This also gives the correct parity at zero by the alternating two-state action there. Equality of the orientations forces affinity. On that zero row every control is silent on both starts, so a fixed right multiplier must take T to $TA$ and $TA$ to T when the constant term is one. This requires $A^2=1$ there.

For a single bit use the following five offers into the same destination.

$$ R_i^{-1},\quad A,\quad R_i,\quad A^{-1},\quad R_i^{-1}.$$

When $r_i=0$ all control calls miss and the remaining two cancel. When $r_i=1$, starting from T the hit subword is $A,R_i,R_i^{-1}$, starting from $TA$ it is $R_i^{-1},R_i,A^{-1}$. Thus this is a literal signed interchange on exactly the selected rows. [Lean proof](contact/Contact.lean) uses only cancellation and comparison identities. Compose the requested linear terms. For a constant term at grade level append A. For a signed constant term with source involutive everywhere the same works.

This distinguishes preparing a result from preserving a reusable interchange. Repeating the one-start compiler on an arbitrary changed occupant need not compute a second application of the intended Boolean gate. A supplied inverse word can always uncompute an actual excursion. ∎

## Verification boundary

[The symbolic simulator](contact/compiler.py) computes in the ordered product of independent formal generators. A normal form has a support mask and an affine central sign in their unknown squares. The product adds an overlap term for repeated generators and a constant sign for each inverted positive pair. Thus equality checks simultaneously cover all square assignments and initial central signs. All functions through three inputs were checked from the prepared state, including the silent source case and the forward-only alternatives. All 65,536 four-variable translations were verified as full character vectors. The two-start interchanges were checked through six inputs. [Output](evidence/ct-compiler.txt).

[Plain.obl](contact/Plain.obl) independently evaluates five lists on eight input arrangements. The data paths consist solely of ordinary grade turns. The final comparisons test every profile against a separating bank. [Generator](contact/native_cases.py) · [Native output](evidence/ct-plain.txt). No interpretation of a signed operator as a new legal port or claim of autonomous instruction issue is used. The affine character calculation is a specialization of standard permutation-program and finite Fourier methods. The result concerns this contact grammar, its exact signed cleanup and the change of cost under operational reuse.
