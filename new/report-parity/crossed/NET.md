# What equality of crossed future answers would imply

Let the letters be **all unordered transpositions** of a set of sites. Start anywhere and ask a question $v(w)$ of a finite chronological word. Its future row at $w$ has entries $v(wt)$ for every common suffix $t$, including the empty one. There is no specified form, size, or implementation of this question. In the [six-site model](../six/Incidence.lean#L51), `Six.transposition` proves that this is exactly the action on the fifteen unsigned gaps. On one plane the three nonzero actors swap the two sites other than themselves. The signed actor problem in [Words](WORDS.md) has extra names and a different crossing.

Call the following two properties C and K.

* **C.** For all prefixes $p$ the rows at $pba$ and $pa(a\cdot b)$ agree, where $a\cdot b$ swaps the endpoints of $b$ by $a$. In particular the carried actor is still an unordered transposition.
* **K.** Appending the same letter to distinguishable histories keeps them distinguishable. The test that separates them may change.

[The original question](README.md) has a negative answer even with K. Here is a converse classification.

## With K, the exact information is length and permutation

[TraceNet.traces](TraceNet.lean) proves that, **assuming K**, C holds if and only if $v(w)$ depends only on $|w|$ and the net permutation $\pi_w$ of sites. This is joint sufficiency for any fixed question. The pair is sharp across questions. Counting letters and following an arbitrary starting site both satisfy C and K. Neither finiteness of the site set nor surjectivity on the future states is needed. The statement is about transpositions with the full menu. It makes no assertion about arbitrary alternating spaces in other dimensions.

**Proof.** Pass to the quotient by equality of all future answers as in [Future](../futures/Future.lean). K gives injective actions $A_a$ there. By C, $A_a A_b=A_{a\cdot b} A_a$ in function notation. Each $A_a^2$ commutes with every letter. Also $A_a A_{a\cdot b}^2=A_b^2 A_a=A_a A_b^2$, so injectivity makes all squares equal by moving the two endpoints. Call this common square $D$.

Take a word with identity permutation. Mark a site moved by its first letter. Slide a letter moving that site rightward. If the next letter fixes the site, move it left by C. If it also moves the site but has a different other endpoint, use C backwards to put a letter fixing the site first. Neither operation changes the permutation or the action. A lone last letter moving the site would contradict its return. Hence we meet a repeated swap, remove it and factor out $D$. Induction proves that identity words of equal length act alike. For general words with equal permutation and length append the same reversed second word to each, then cancel that suffix by injectivity. See [Net.Action.extract and agree](Net.lean). Conversely each crossed replacement preserves length and permutation in every context, even without K.

K matters. The question “did a letter move site Z?” respects all crossings because both factorizations have exactly the same set of sites occurring in their letters. But $XX$ and $ZZ$ are length-two identities with opposite answers. Appending X erases their distinction permanently. [Support](Support.lean) proves this and the [native example](native/NET.md) checks the three-site instance. The [First Mark proof](../../../3-studies/exchange-and-witnesses/port-holonomy-3e80/Proof.md) gives the related irreversible mark, span counterexample and reversible spectator. Its positive endpoint theorem for a full binary frame requires silent identity wherever the port acts.

## Only the starting edge needs to be tested

Fix an initial target edge $e=ij$. In addition to C and K, suppose each letter preserving $e$ as an unordered pair has the same future row **at the start** as the empty word. Then every answer depends only on the final target edge $\pi_w(e)$. Conversely that dependence implies C and every stated silent equality. [Endpoint.exact_test](Endpoint.lean) proves the equivalence under K. There is no hypothesis of silent identity at other positions.

Indeed any word fixing $i,j$ pointwise can be stripped at the front. A first letter fixing both leaves the initial class unchanged. Otherwise the extraction argument for a moved endpoint factors out the common square, which fixes the initial class because the letter $ij$ does. A word exchanging $i,j$ reduces to this case by prepending $ij$. Append the same reversed suffix as before to compare any two words reaching the same edge.

## Even K can be tested at the start

Choose one outside site $k$. With no preservation assumption, endpoint dependence is equivalent to C and the following equalities of rows with the empty word.

1. The letter $ij$.
2. Each $kl$ with $l$ outside $i,j,k$.
3. The double $ik,ik$.

Thus, for $ij=01$ and $k=2$ on six sites, test $01$, $23$, $24$, $25$ and $02,02$. These are tests of a supplied view, with **all future suffixes**. They are not five single output bits.

If two letters fix the starting class, their conjugate does too, by C. Thus the star on the outside sites suffices for all disjoint letters. The same conjugation carries the double test to every active letter by changing the outside site and exchanging the two endpoints. All squares therefore fix the starting class. They commute with every letter by C alone. Every class is reached by a prefix, so every square is identity everywhere. This proves K, and the previous argument applies. Necessity follows because every tested word returns the target. See [ReturnTest.everywhere](Return.lean) and [Probes.exact_test](Probes.lean).

These results characterize when an observation discards history. They do not require any observation to do so. In particular a stored comparison parity can satisfy K and the return tests but violate C.

## Two returns suffice

[The family criterion](RETURNS-LOWER.md) determines exactly which return words suffice, still assuming C. It also gives the minimum number, total length and longest length in a pair. The pair `02 02 01 23 34` and `45` has minimum total length six. The pair `02 02 01 23` and `23 34 45` minimizes the maximum length at four. [Both equivalences](Certificates.lean) are verified in Lean, including the reduction to the five initial probes. The [native experiment](native/TWORETURNS.md) checks the unsigned actions of both pairs.
