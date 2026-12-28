# The Visibility Theorem

**Otherness can distinguish one answer pattern from another. It cannot distinguish a pattern from itself when only its status as a represented object changes.** Which objects can supply answers becomes visible when an observation uses the domain over which those objects range.

[Three-probe figure](cube.svg) · [8K rendering](cube-8k.png) · [Finite checks](audit.log) · [Lean log](check.log)

### What is given

Use a nonempty finite set of original names with symmetric binary comparison $D$ and zero diagonal. An open question compares two answers against the same probe by disagreement. Write $V$ for the different response patterns of finite questions, and $B$ for their comparison obtained by expanding the leaves in both arguments. This is the [Obelisk question calculus](../recursive-otherness/Terms.lean). No requirement that a question have a representative enters its construction.

For this investigation, **possible** means a profile can be added as a probe without breaking any equation between old questions. The [finite probe theorem](../presence/Dual.lean) derives exactly $V$ for these possibilities. **Present** means some object in the table has that profile. This operational distinction sets a question to test. The observer receives no present/absent labels. Claims about physical existence beyond comparisons are outside the model.

### Proof

Start with any selection of missing profiles, including the empty selection. Write each added name as its old recipe. Compare names by comparing their recipes. The [independent realization theorem](../presence/Presence.lean) proves that all answers and equalities between old questions survive. The exact set of represented profiles is the old set plus the selected profiles.

Take the whole record $R(s,t)=B(s,t)$ for **all** old questions, including all their derived combinations. Replacing added names by their recipes gives the same $R$ for every selection. Hence every function of $R$ is the same. An adaptive protocol using only these questions receives the same answer at each step, so it also chooses the same next question. In particular, testing a hypothetical object against itself returns zero whether or not the object has a representative. A difference in the supply of names is unavailable to a procedure taking only $R$ as input.

For the smallest example take the two different names with rows 01 and 10. Their disagreement is 11. Add one name for it. The new table is the triangle. The old questions, including the question giving 11, compare exactly as before. Their domain of available representatives has changed.

Even if we grant the yes/no question “does any object answer one to this comparison?”, that one-question test is unchanged. A derived witness that answers one must have at least one original leaf answering one. The converse follows by retaining the originals. This proof uses no counting or balance. [Lean proof for arbitrary selections and the two-world contradiction](Blind.lean)

The two structures have different domains. If the input is the complete table **with its actual index set**, that set is information. One can compare a target with each row. Calling an unmarked answer algebra a complete enumeration of actual objects would insert precisely the fact at issue.

## The Common Witness Theorem

In the preceding [two 65-object tables](../presence/Example.lean), the extra row is either $F=D_4\oplus D_{39}$ or $G=D_4\oplus D_{15}\oplus D_{48}$. Against a common input $x$ take

$$u(x)=D_9(x),\qquad v(x)=D_4(x)\oplus D_{13}(x)\oplus D_{27}(x).$$

No original input gives 11. The added row gives 11 in the first table and 10 in the second. Thus a joint witness distinguishes the two alternatives, whereas no single positive question can. [Lean](Blind.lean)

This test does not assume a predicate for $F$. In fact 256 possible profiles give 11, so it could not identify $F$ among arbitrary selections. The extra access consists in testing whether two readings **occur together on the same supplied object**. Success on two separately chosen inputs does not give that information.

## The Three-Probe Theorem

In the 64-row twisted table, suppose a record gives the number of supplied objects returning each answer pattern on any chosen subset of up to $k$ **original** probes. The same unnamed object supplies all answers in a pattern. It is enough to retain the number of odd parities for each subset, together with the size of the domain.

**The least $k$ that determines the presence of $F$ for every conservative selection is three. The same records determine the presence of every profile.** The records are separate histograms. If rows have persistent names across tests, single-column observations can instead be joined directly. Counting and access to the supplied domain are extra operations here. There is no premise that any missing profile occurs.

### Lower bound

Within $V$ choose the following three disjoint changes of a response pattern.

$$A=D_1\oplus D_4\oplus D_6,\quad
B'=D_1\oplus D_4\oplus D_{38},\quad
C=D_4\oplus D_{12}\oplus D_{16}.$$

Each has sixteen positive positions. Their supports are pairwise disjoint. The eight patterns

$$X_{ijk}=F\oplus iA\oplus jB'\oplus kC,\qquad i,j,k\in\{0,1\}$$

are distinct, have 32 ones each and are absent from the original table. In particular $X_{000}=F$ and $X_{001}=G$. Add the four even corners in one world and the four odd corners in the other. Both have 68 objects. Pair each added name with the name having the same $i,j$ in the other world. The two complete endpoint rows 4 and 39 are unchanged by this correspondence.

Every original probe depends on at most one of the three coordinates, so two probes always leave one coordinate unused. Flipping that coordinate pairs the even and odd corners without changing either answer. This gives equal joint counts on **every** pair of original probes. The pairing may depend on the probes chosen. [Lean proof of the switches and opposite membership](Switch.lean)

Three probes can reach all three coordinates. At probes 20, 5 and 2, the readings are $(1\oplus i,1\oplus j,k)$. Each reading triple occurs eight times in the old table. The four additions raise alternating counts to nine. The number of objects returning odd parity is 32 on the even side and 36 on the odd side. A single such count separates these two worlds. The full family of counts is used for general recovery.

**Four changed objects per side are minimal.** Cancel the common profiles of any two different lists with identical pair counts. Split the remaining profiles by a coordinate that varies. Each nonempty slice still has identical one-coordinate counts between the sides, because the original pairs included that splitting coordinate. A slice with only one remaining object per side would have equal bits everywhere and would have been canceled. Thus each of two slices needs at least two objects per side. This is a lower bound on the change, independent of how many unchanged objects are retained.

![Complementary tetrahedra of the two populations](cube.svg)

### Upper bound

The binary rank of the old matrix is ten. Its row span has 1,024 profiles. Exhaustive comparison of distinct row XORs gives 64 profiles using up to one input, 574 using up to two, and **all 1,024 using up to three**. This is a computed fact of this table, not an assumption on otherness.

Let $m(x)$ count objects having profile $x$. For each $q\in V$, compute

$$S(q)=\sum_x m(x)(-1)^{B(q,x)}.$$

For a recipe involving at most three probes this is the domain size minus twice its odd count. Symmetry and distinguishability of profiles give

$$\boxed{m(f)=\frac{1}{1024}\sum_{q\in V}S(q)(-1)^{B(q,f)}.}$$

Indeed a term coming from $x=f$ contributes the same sign product $+1$ everywhere. For $x\ne f$ there is an old probe $t$ distinguishing them. Pair each $q$ with $q\oplus t$. The signs cancel in every pair. This is finite character orthogonality, with no probability assumption. The whole family of counts is informationally equivalent to the multiset of represented profiles here. It is therefore not legitimate to assume access to these counts as a way of deriving actuality from bare otherness.

[Recovery.lean](Recovery.lean) gives a second proof of the sufficiency implication. It recursively splits a list of objects by a probe. Twice the sign sum on either branch is the old sign sum plus or minus the sum for the query combined with that probe. Repeating filters down to the requested profile. The hypothesis that all queries reduce to three probes is checked for this concrete table by [verify.py](verify.py).

## The Positive Witness Obstruction

Can we avoid counts by asking for any number of common positive answers? For tests restricted to the original probes, even the entire list of such questions can fail.

Add the **same two** further profiles to both 68-object worlds,

$$H_0=D_3\oplus D_4\oplus D_{38},\qquad
H_1=D_4\oplus D_{14}\oplus D_{51}.$$

Every positive entry of $X_{ijk}$ is positive in $H_k$. Neither $H_k$ is $F$. Thus any request for a single object answering one on a chosen set of original probes that a corner could satisfy is already satisfied on both sides. This works simultaneously for all $2^{64}$ sets. The two 70-object worlds still disagree on the presence of $F$. Their triple odd counts are 33 and 37. [Lean containment and universal result](Cover.lean)

There is no conflict with the common witness example, where one test was a derived XOR. Allowing prescribed zeros also changes the question. In fact ten independent old probes suffice to request a unique pattern, which would directly test membership.

## The Parity Obstruction

Merely XORing answers across the supplied objects also loses information. Every coordinate occurs twice with each bit among the four even corners and among the four odd corners. The XOR of the four profiles is zero in both worlds. For any question $q$, the pooled answer is $B(q,\bigoplus_x x)$ and hence identical. The counts 32 and 36 themselves have the same parity. Distinguishing them requires keeping information discarded by XOR.

## Verification

Run **bash check.sh** with Lean 4.36.0 and Python 3.9 or later. The script checks four new modules and four earlier modules with warnings as errors, checks the printed axiom reports for proof placeholders and compares the exact finite audit to its archived output. The explicit 68- and 70-object examples preserve original equations, symmetry, a zero diagonal and distinct profiles. The extended tables need not satisfy the original pair-balance assumption. Minimality of the four changes, the inversion formula and the parity pooling argument are written proofs. The finite audit checks all 2,016 pair histograms, all 41,664 triple histograms, the recipe cover and exact inversion on four example domains. It does not enumerate all selections. The universal recovery argument applies to all of them.
