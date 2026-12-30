# Appendix C · Which occurrence records fit in a permutation?

## C1 · A different decision problem

**Theorem 09.4.** Supply a regular language of actual finite histories over a finite alphabet. Supply a finite side label with regular fibres, for instance the complete effect in a finite partial transformation system. At decoding supply that label and the exact length. A recorder has one fixed initial point and updates by one fixed permutation per letter. There can be designated inverse pairs and involutive letters. There is no other equation. It must determine the entire spelling at the end. Existence of a finite recorder is decidable, with a constructive answer. The minimum number of recorder points is computable on positive instances.

The update sees only its next letter. The decoder sees the current point and the two stipulated side inputs. It may do unbounded computation. Without supplied length exact spelling with finitely many labels and points requires a finite language. A separate recorder can accompany each effect calculation without changing that calculation. If receipt of the letter or such extra storage is forbidden, the theorem does not supply it.

Here is the criterion. Treat the fibres separately and take a product for a finite family. Use the group on the letters with just the stipulated inverse and involution equations. Its normal forms cancel adjacent inverse pairs, including doubled involutions. Undeclared inverses are formal symbols only.

1. The number of words of any given length in the fibre must have a uniform finite bound.
2. Check all distinct finite competitors of the same length for equality of their reduced words. This includes competition of a finite exception with an infinite family.
3. For every pair of distinct synchronized rays from C2, the two reduced group words must be different at **every integer parameter**, including negative integers.

Failure of any test excludes a finite reversible recorder. The negative indices are the extra obstruction that is easy to miss. C3–C4 give finite procedures and construct separating actions. Reversibility applies to recording the letters. The partial maps defining the side label need not be reversible.

<!-- page -->

## C2 · Extracting the rays

Trim a deterministic automaton of one fibre to productive states. A cyclic strongly connected component must be a simple directed cycle, counting parallel edges separately. Otherwise there are two distinct first edges from some vertex remaining in the component. Extend to return loops and repeat each to a common length. Arbitrary concatenations between a fixed entrance and exit give exponentially many words of equal length. If one accepting walk visits two cyclic components, similarly insert equal-length loop blocks in either, distributing $k$ copies in $k+1$ ways. The resulting walks leave the first component at different times and determinism distinguishes their words.

In all other cases each accepting path has at most one cycle. Enumerate the finite acyclic exceptions and finitely many disjoint rays
$$u v^i w,\qquad i\ge0,\quad |v|>0.$$
Use the actual entry vertex, exit choice, full laps and unique remaining partial lap. This proves bounded width and computes a bound. With no common lengths two rays cannot compete. Otherwise solve their linear length equation over nonnegative integers. Starting at the first common length, absorb any initial powers into prefixes and take full blocks of the least common multiple length. The pair now has form
$$u v^k w,\qquad r s^k t,\qquad k\ge0,\quad |v|=|s|>0.$$
If there are involutions, split even and odd $k$ and absorb the offset into the prefix. Each new repeated block uses an even number of involution letters.

At a positive or zero collision no lawful recorder can distinguish the two histories. At a negative collision every pair of finite block permutations has a common positive order. Add enough copies of that order to the index. Two different admissible words at the new common length then act identically on every point. Only the two nonnegative words are executed.

**Width two.** Take $a^{k+1}b$ and $ba^{k+1}$ at $k\ge0$, with one side label. They are distinct as free words. They coincide at $-1$. Every bounded horizon is easy by counting the position of $b$ modulo a sufficiently large modulus, recorded through an invertible update as proved in Theorem 09.7. For involution letters use the block $xy$ in place of $a$ and a third distinct letter for $b$.

<!-- page -->

## C3 · Reducing to ordinary free words

For inverse pairs choose one orientation. For involutions use two layers, toggled by every involutive letter, with other generators staying on the current layer. Label each oriented loop by its own free generator per layer and use the inverse label on its reverse. For each involution put a separate edge from layer zero to one and use its inverse on the way back. Start on layer zero. Reading a word now gives an end layer and a word on ordinary free generators. The reverse path reads the formal inverse. Every cancellation downstairs cancels upstairs and conversely, since an edge has exactly its declared reverse. Reduced paths read from a fixed start layer determine the original reduced word. Different final layers are already distinguished.

The repeated blocks in C2 preserve layers. Therefore two rays with the same end layer give ordinary free words of the form
$$U V^k W=X A^k,\quad R S^k T=Y B^k,\qquad
X=UW,\ A=W^{-1}VW,\ Y=RT,\ B=T^{-1}ST.$$
This holds even for negative powers. A finite group separating these paths gives an actual recorder. Keep layer and group element, appending the appropriate oriented edge value by right multiplication. Each update is a permutation. In particular the two directions of an involution cancel on every point.

**Elementary finite separators.** For each free generator $g$ use a separate noncommuting variable $x_g$ and replace $g$ by $1+x_g$, with formal inverse $1-x_g+x_g^2-\cdots$. Truncate beyond a chosen total degree and reduce coefficients modulo an integer $m>1$. This is a finite group of series with constant term one, since the positive-degree ideal is nilpotent. Before modular reduction these expansions separate words. In a nonempty reduced word combine successive powers of the same generator into syllables $g_i^{a_i}$, with nonzero exponents and successive generators different. The coefficient of $x_{g_1}\cdots x_{g_h}$ is exactly $\prod_i a_i$. No syllable can contribute two letters to that monomial. Apply to the quotient of different words and use a modulus exceeding the absolute nonzero coefficient. This also handles all finite competitors.

<!-- page -->

## C4 · One linear congruence controls all lengths

If $A=B$, cancellation on the right reduces everything to $X=Y$. Otherwise compute the first degree $d$ where the integer expansions of $A,B$ differ. Termination follows from C3. If $X,Y$ already differ below $d$, separate them there modulo a sufficiently large integer. Otherwise at degree $d$ the difference of the two rays is
$$[X-Y]_d+k[A-B]_d.$$
Indeed, modulo higher degrees $A-B$ is annihilated on either side by positive-degree terms. Thus the power difference is $k(A-B)$ for all integers, by telescoping or inversion. The constant factors in front have constant term one.

Choose one coefficient $b+ka$ with $a\ne0$. If $a$ does not divide $b$, reduction modulo $|a|$ separates for all integers. Otherwise the only possible collision is $k_0=-b/a$. Reduce the actual words there. Equality rejects. If different, choose a finite group distinguishing them at $k_0$ by C3. Take a common multiple $e\ge2$ of the two block orders in that group. In the additional degree-$d$ quotient modulo $|a|e$, equality requires $k\equiv k_0\bmod e$. Throughout this class the first group already distinguishes. Take their product.

This proves sufficiency simultaneously for all pairs by a finite product. It also proves termination without an unbounded search over candidate groups. For minimum size, now enumerate permutation tables through the constructed bound. For each table run two copies of the specified automaton and recorder synchronously, remembering a mismatch flag. Reject if the two branches can finish in the same fibre and same recorder point after a mismatch. Every such pair has common length. This test also decides a proposed cap immediately.

The use of permutation products is exact because the question asks for an additional independently initialized recorder with just the given inverse ties. A prescribed representation of the effect itself, a charge for the length counter, or a demand that the recorder obey further algebraic equations changes the problem. No distribution or random choice of histories was used.
