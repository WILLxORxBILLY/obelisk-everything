# The Independent Realization Theorem

**Every consequence has a definite response to every comparison in the calculus. Whether some object gives those responses is independent of that calculation.** In the 64-object Obelisk example there are 960 separate yes/no choices of this kind.

[All 1,024 profiles](profiles.svg) · [8K image](profiles-8k.png) · [Verification](check.log) · [Exact counts](audit.log)

### What is being tested

Start with a symmetric binary comparison $D$ on a nonempty set $A$, with $D(a,a)=0$. Follow the repository's [open-question construction](../recursive-otherness/Terms.lean). A question is an original name or a finite comparison of two questions on the same probe. Its profile is the list of answers on the original probes. Two questions count as distinguishable when some probe tells them apart. On binary answers, symmetric, nontrivial, irreflexive comparison gives XOR. Allowing questions of questions is the scope of this argument. No evolution or choice of actual events is needed.

A question $s$ **has a representative** when there is an element $a$ of the specified object domain with $D(a,t)=s(t)$ at every probe $t$. An expression, its profile and a representative are three separate things. On just two objects the profiles 01 and 10 yield 11, which differs from both. This already refutes universal representation. The results below quantify the independence and show exactly what survives a change of probes.

### Proof

Let $B(s,t)$ be the recursively computed comparison of questions. It is symmetric, has zero diagonal and applies XOR separately in both arguments. Concretely, XOR every old comparison between a leaf of $s$ and a leaf of $t$, counting repetitions. Diagonal contributions vanish and off-diagonal contributions to self-comparison occur twice. Induction on $t$ proves that agreement on the original probes implies agreement against every question. Thus $B$ depends only on the profiles.

Choose **any** subset $J$ of the missing profiles. For each chosen profile, add one name with a question giving that profile. For every name $x$, write $q_x$ for its question, taking the one-leaf expression on old names. Define

$$D_J(x,y)=B(q_x,q_y).$$

This is a construction of competing models, with no inference that a name has to be added.

1. Every comparison between old objects stays fixed.
2. Replace each new name in an expression by its recipe. Induction gives exactly the old answer after replacement. In particular old profile equalities survive every new probe. Old inequalities still have their original witnesses.
3. An old question acquires a representative exactly when it already had one or its profile belongs to $J$. A new representative must match that question on every old probe, and equality there suffices against the new probes.
4. If each chosen name is required to implement its question on the entire extension, the formula for $D_J$ is forced. This determines all new-to-new comparisons **conditional on which names are present**.

These statements are [checked in Lean](Presence.lean). If the original rows are distinct, so are all extended rows. For a finite table of binary rank $r$ with $n$ distinct rows, the questions give the binary row span, of size $2^r$. There are exactly $2^{2^r-n}$ choices in this construction, counted by the profiles present with the originals fixed. An old probe distinguishes any two different profiles. This count concerns marked domains, without multiplicities or new independent comparisons. If only nonzero profiles count, exclude silence from the optional set. The Obelisk example already contains silence.

**Why maximality would be circular.** If any profile is missing, it can be adjoined by this construction. If all are present, there is no remaining profile to adjoin. Requiring maximality under these additions is exactly the desired existence claim.

## The Conservative Probe Theorem

For a finite table a proposed new probe with answers $u(a)$ preserves all equalities between old questions **if and only if its answers are those of a derived question**. This is a criterion for possibility entirely in terms of old equations. It does not assert the probe exists.

Write a question as a binary vector $s$ that records which original names occur an odd number of times. Its old profile is $Ds$, and its proposed new reading is $u^\top s$. Preserving all equations means that every silent expression stays silent. Therefore

$$u^\top s=0\quad \text{whenever }Ds=0.$$

Every column combination $u=Dx$ has this property by symmetry. These combinations have dimension $r$. The vectors orthogonal to the kernel have dimension $n-(n-r)=r$, so there are no others. The [Lean proof](Dual.lean) instead eliminates one old test at a time. It constructs the recipe without assuming an existing object.

The finite qualification matters. On infinitely many disjoint edges the old finite XORs yield the finite-support profiles. No nonzero finite mask is silent, so even the all-ones probe preserves every old equation although no finite question gives it.

## The Two Worlds Theorem

Use the repository's [64-row table](../four-probes/Four.lean) with indices starting at zero. Hold the original relation fixed. Write $D_i$ for row $i$, and form

$$F=D_4\oplus D_{39},\qquad G=D_4\oplus D_{15}\oplus D_{48}.$$

Each profile has 32 ones. Both read one at $4,39,5,8,16,21$. No original row has ones at all four probes $5,8,16,21$. The two profiles differ precisely when the probe index modulo 8 is 2 or 3, so 48 of the 64 answers agree. No two unequal derived profiles agree on more, since the least nonzero profile weight is 16.

Add one name with profile $F$ in one table and one with $G$ in the other. In both tables the new diagonal entry is zero. In both tables $F$ reads $1\oplus1=0$ at the new name. All 4,096 original entries, both extended endpoint rows, and the entire extended target coincide. In the first table the new name represents $F$. In the second it differs at probe 2, and no old name can work.

Both tables have 65 distinct objects, a silent object, zero diagonal and symmetric comparisons. Both yield the same old algebra. They cannot have exact half-balance on 65 probes. No such condition is part of bare otherness. [Lean proof](Example.lean)

## The Ten-Probe Theorem

The 64 initial rows have binary rank 10. Thus 1,024 profiles are possible as probes preserving the old equations, including 960 absent from the original table. The independent choices above give $2^{960}$ different sets of present profiles. Every one has the same algebra of answers when new names are replaced by their questions.

Suppose one candidate profile is promised to preserve the old equations. To verify that it is $F$ using answers on original probes, ten tests are necessary and sufficient in the worst case, even with adaptive selection. Along the transcript for $F$, any $k$ tests impose at most $k$ linear conditions. At least $2^{10-k}$ profiles remain. They give the same answers and follow the same branch. The following sequence achieves the bound at every step.

| Probe | Required bit | Possible profiles | Original rows left |
|---:|---:|---:|---:|
| 5 | 1 | 512 | 32 |
| 8 | 1 | 256 | 16 |
| 16 | 1 | 128 | 8 |
| 21 | 1 | 64 | 0 |
| 4 | 1 | 32 | 0 |
| 39 | 1 | 16 | 0 |
| 1 | 0 | 8 | 0 |
| 2 | 0 | 4 | 0 |
| 6 | 1 | 2 | 0 |
| 12 | 0 | 1 | 0 |

The first four rule out every original representative. The next six identify the unique compatible profile. No test here asks whether an object with that profile occurs. With arbitrary unpromised columns one would instead have to inspect all 64 entries.

## The Fresh Probe Theorem

Now allow arbitrary new comparisons, preserving only the old table, reciprocity and a negative diagonal. Suppose rows are distinct and question $s$ is represented by $a$. At a new probe with old-column answers $u$, the question reads $\operatorname{read}_u(s)$. Its representative survives exactly when that bit equals $u(a)$. No other old row can rescue a mismatch. If the new probe itself represented $s$, it would have to read zero at $a$ because $s(a)=D(a,a)=0$. It also reads zero at itself, so this would already be a match.

Consequently the questions represented now and after **every** one-probe extension are exactly those whose Boolean function is a projection onto one input. In XOR syntax this means exactly one original name occurs oddly. For any other question represented today one counterexample column $v$ exists. The involution $u\mapsto u\oplus v$ exchanges survival and failure by linearity. Exactly half of all binary columns break that representation for finite $A$. This is a count, with no sampling law. [Lean proof](Probe.lean)

For a positive pair $a,b$, one can always add a probe seeing only $a$. The disagreement reads one at that probe, so only $a$ could represent it. But it also reads one at $a$, where $a$ reads zero. This direct argument even allows duplicate old rows.

## The Independent Columns Theorem

To distinguish **all** parity masks on $n$ old names, rather than merely the old profiles, exactly $n-r$ new probes are needed. Each adds at most one dimension to the readings of the old masks. Keep $r$ independent columns of $D$, and for each other original index $j$ add a probe seeing only $j$, with all new-to-new comparisons zero. The principal submatrix on the independent indices is invertible. Indeed if a combination of the selected columns vanishes there, it vanishes on every row because the corresponding selected rows span the row space by symmetry. Hence all coefficients vanish. The new probes read the other mask bits directly, so all masks are distinguished. The full enlarged matrix is also invertible, by eliminating those directly read bits first. For this table 54 new probes suffice and yield rank 118. This deliberately breaks old equations, whereas adding the 960 derived profiles leaves rank 10.

### Verification and scope

Run **bash check.sh** in this directory with Lean 4.36.0 and Python 3.9 or later. The four new modules import the repository's Terms and Four modules and use the Lean standard library. The build treats warnings as errors, checks printed axioms for placeholders and compares the Python results to [the saved log](audit.log). [The audit](audit_presence.py) constructs the full 1,024 by 1,024 table, tests the 960 single additions and checks all 33,866 possible one-probe extensions of the 1,099 labeled symmetric zero-diagonal tables on one through five names. The rank, counts, finite tests and dimension bounds are written proofs or computations. The Lean claims are attached to their source files above. The names are project labels.
