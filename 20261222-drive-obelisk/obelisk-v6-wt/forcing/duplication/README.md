# Can otherness forbid copying?

12 December 2026 · Obelisk

**The port axiom admits a reversible copier. An operational restriction on what can be observed rules it out.** In the register model below, that restriction gives an exact route to the single-use condition from the [previous subdivision study](../recursion/README.md).

[Copier](Copy.lean#L88) · [Computational threshold](Threshold.lean#L109) · [Four names](Names.lean#L53) · [Converse](Converse.lean) · [Half-step](Stability.lean#L61) · [Replay](check.txt)

## 1. The distinguishing experiment

Use the [original ternary exchange](../axiom/Axiom.lean) with three distinct ports $i,o,e$ and let $d=S_{io}e$. The axiom makes all four distinct. Name them $o=$ *is*, $i=$ *isn't*, $e=$ *both* and $d=$ *neither* in this frame. No global four-color assignment is used.

A possibility test $Q$ on a choice between two preparations returns yes if either preparation permits the tested outcome. Start with the simplest comparison $Q_p(x)=[x\ne p]$. For every $p$,

$$
 Q_p(o)\lor Q_p(i)\quad\Longleftrightarrow\quad Q_p(e)\lor Q_p(d).
$$

Indeed each side is true because its two ports differ. This equality only describes which outcomes are possible. A full readout of the input label would distinguish the pairs.

**Proposed operational requirement.** Preserve that equivalence when a machine is inserted before a particular joint test. Ask whether the first output can differ from $i$ while the second can differ from $o$. For a machine $f$ write the answer on input $x$ as $Q_f(x)$. Require

$$
 \boxed{\quad Q_f(o)\lor Q_f(i)\quad\Longleftrightarrow\quad Q_f(e)\lor Q_f(S_{io}e).\quad} \tag{*}
$$

A perfect copier makes the two outputs independently available, so $Q_f(x)=[x\ne i]\land[x\ne o]$.

| Input | First differs from *isn't* | Second differs from *is* | Joint event |
|---|---|---|---|
| *is* | Yes | No | No |
| *isn't* | No | Yes | No |
| *both* | Yes | Yes | Yes |
| *neither* | Yes | Yes | Yes |

The left pair never permits this event. The right pair always does. **One crossed test suffices to exclude copying.** Even the implication from impossibility on $o,i$ to impossibility on $e$ suffices. A machine with an arbitrary residual state still fails if it produces these same two independently testable outputs.

There is a real assumption here. The port axiom constrains table evaluations. It does not specify which tests are admissible after a composite experiment. A classical observer allowed two simultaneous comparisons of a single stored label could already perform the crossed test.

## 2. Why the signed records matter

The [earlier fixed-label exchange](../reduction/README.md) supplies a reason to consider (*). Let $Q$ be a yes/no test on signed records. Pool separate brackets by possibility, so pooling means OR. Fix the same label $z$ throughout one test. The existing exchange then requires

$$
 Q(a+b)\lor Q(a-b)\quad\Longleftrightarrow\quad Q(z+Ha)\lor Q(z+Hb). \tag{1}
$$

Inside a bracket, addition still combines signed records. For any $x,y$, if the event is impossible at both, (1) at $(x,0)$ and $(y,0)$ rules out $Q(z+Hx)$ and $Q(z+Hy)$. Apply (1) at $(x,y)$. The event is impossible at $x+y$ and $x-y$. These three instances rule out independent cloning of two alternatives and a combination that permits both individual outcomes. [Crossed.lean](Crossed.lean) also proves the analogous result for additive maps over any field with an arbitrary nonzero residual vector. Two basis inputs alone admit an additive copier.

The actual four marks require a separate step because $x+y$ is a sum of records. Write $x,y,u,v$ for the four [signed marks](../reduction/Names.lean) in the table's order. The old [filling and erasing rule](../reduction/Copies.lean) gives $Hx=u+v$ and $Hy=u-v$.

* Setting the second input to zero in (1) gives $Q(a)\iff Q(z+Ha)\lor Q(z)$. If $Q(z)$ holds, the test is constant true.
* Otherwise $Q(a)\iff Q(z+Ha)$, so (1) gives $Q(a+b)\lor Q(a-b)\iff Q(a)\lor Q(b)$. This also holds for the constant test.
* Since $Q(z)$ is false in the nonconstant case, adding or subtracting $z$ preserves possibility. For the reverse implication use the same identity on $a+z,z$. Thus $Q(Ha)\iff Q(a)$.

Apply these facts to $Hx,Hy$ and obtain

$$
 \boxed{Q(x)\lor Q(y)\ \Longleftrightarrow\ Q(u)\lor Q(v).}
$$

[Lean checks this using only the signed exchange and OR](Names.lean#L53). The extra step is to require that the four responses of the complete machine followed by the crossed test extend to a test obeying (1). We allow its label and test to depend on the machine. This does not follow from the port axiom.

## 3. A reversible counterexample using the same table

Give a port machine five registers initially holding $(x,o,i,o,e)$. The first contains the unknown port, the second is the blank output, and the last three are workspace. Write these registers as $(x,z,c,y,r)$. Allow a reference $a$ and the current contents $b$ of another register to control the update $t\gets S_{a,b}t$. It retains the source and is an involution. This is a possible register interface for the original table.

Perform the following ten updates in order.

| Step | Update | Purpose |
|---|---|---|
| 1 | $c\gets S_{o,x}c$ | Find a center |
| 2 | $y\gets S_{i,c}y$ | Recover $x$ except at $i$ |
| 3–4 | $r\gets S_{o,y}r$, then $r\gets S_{o,x}r$ | Detect the exception |
| 5 | $z\gets S_{e,r}z$ | Deal with the exception |
| 6–7 | $r\gets S_{o,x}r$, then $r\gets S_{o,y}r$ | Restore $r$ |
| 8 | $y\gets S_{i,c}y$ | Restore $y$ |
| 9 | $z\gets S_{i,c}z$ | Write the ordinary answer |
| 10 | $c\gets S_{o,x}c$ | Restore $c$ |

If $x\ne i$, reciprocity gives $y=x$, including $x=o$ by the diagonal convention. Steps 3–4 cancel. Step 5 skips, and step 9 writes $x$. If $x=i$, then $c=i,y=o$. Steps 3–4 give $r=S_{io}e=d$, so step 5 writes $S_{e,d}o=i$ by reciprocity. Step 9 skips.

$$
 \boxed{(x,o,i,o,e)\quad\longmapsto\quad(x,x,i,o,e)}
$$

The circuit reverses on all possible register contents. On the initialized workspace the same circuit also erases the second copy. [Copy.lean](Copy.lean) proves this from the original port axiom for every input. The gate model supplies the ability to use a changing register as a retained control. The circuit copies a port label. Independent physical preparation of two copies of a quantum state has not been inferred.

**Three distinct prepared port values are sharp for these raw updates.** With only two values available, test the machine on those two inputs. Every exchange on either trial fixes its target by the anchor and diagonal rules. Only the same wire permutation can remain on both trials, so two output wires cannot both track the varying input. This counts every prepared value including fixed anchors. There is no claim that ten is the smallest gate count. [Seeds.lean](Seeds.lean) verifies the lower bound with arbitrary workspace.

## 4. Exactly when the copying restriction forces single use

Here is the machine model for the equivalence. All wires have the same port type. The same catalog of gates applies on any finite collection of wires, with fixed wiring and no external branch instruction.

* Wire permutations and arbitrary fixed-anchor exchanges on individual wires are available.
* For each $a$ in a specified set $A$, a retained source $x$ may control $z\gets S_{a,x}z$ on a different wire.
* These are the only primitives. Initial contents other than the single input are fixed in advance.

**One allowed reference suffices for every reference.** Given an available $a$ and a desired $b$, choose an exchange $U$ taking $a$ to $b$ by the center lemma at an anchor distinct from both. Conjugate the control by applying $U$ to the registers before and after. By transport and involutivity the result on the target is $S_{b,x}z$. The source is restored. This makes the ten-step construction available.

If no reference is allowed for live control, trace the program backwards from any output. Wire permutations select exactly one initial register. Every other step along that path is a fixed-anchor exchange. No two outputs trace back to the same input.

Thus in this model the following conditions are equivalent.

1. No live control is available.
2. There is no universal copier on the five specified wires with restored workspace.
3. Every allowed program obeys (*) for the four trials.
4. For each such program the four joint responses extend to a signed-record possibility test obeying (1).

The forward argument through item 2 is [Threshold.lean](Threshold.lean#L109). A copier violates (*) directly. Without live controls at most one of the two tested outputs varies, and its dependence is injective. The joint test is therefore constant or can exclude only one input. This proves (*) and the weaker three-trial condition. See [Bridge.lean](Bridge.lean#L92) and [Stability.lean](Stability.lean#L31).

For the converse about signed records, constants satisfy (1). To exclude one mark, choose a coordinate $j$ and use the test $v_j\ne0$ or $(Hv)_j\ne0$, with the excluded mark as $z$. The four coordinates realize all four single exclusions. [Converse.lean](Converse.lean#L54) proves these are valid tests and finishes the equivalence. Requiring the extension of just these four answers costs exactly the copying restriction in this model.

### A separate restriction using the entire table

Suppose an injective transformation of a finite register array preserves the coordinatewise ternary table on all triples of arrays. [Slice.lean](Slice.lean#L96) shows that it must permute the input coordinates and apply a unary embedding on each. Changing one input can never change two outputs, even with arbitrary final workspace. The reason is that a nonconstant one-coordinate slice is injective. Comparing two points on that slice fixes all the other inputs, forcing the output to depend only on that coordinate. The proof then uses the equal finite numbers of input and output coordinates.

This requirement excludes every genuine interaction between registers. It is a stronger structural choice than a general physical theory would typically want. The diagonal map into a larger array preserves the table, and the product table itself need not satisfy the original one-port axiom. These distinctions matter when interpreting the result.

## 5. The conditional route to subdivision

In the [harmonic operation model](../recursion/README.md), put $o=0$, $i=\infty$, $e=1$ and $d=-1$ in the slope chart over an ordered field $K$. Suppose an actual program in the specified catalog performs one of the following tasks on a selected output.

| Input | Compose with the exchange | Swap stay and act |
|---|---|---|
| $o$ | $e$ | $e$ |
| $i$ | $d$ | $d$ |
| $e$ | $i$ | $o$ |

If (*) holds for the catalog, the output has to be a word of fixed-anchor exchanges applied to the varying input. Arbitrarily many initialized registers and arbitrary finishing values on the remaining wires are permitted. The three indicated values fix the projective matrix up to a nonzero scale. Its absolute determinant is twice a square, while a word of elementary exchanges has square absolute determinant. Hence $2$ is a square in $K$ and the quarter-turn port has an exact half.

[Projective.lean](Projective.lean) extends the earlier rational calculation to ordered fields. [The combined theorem](Stability.lean#L61) starts with the port axiom, the harmonic chart, extension of the four trial responses and the three observed port values. It produces $t\in K$ satisfying $(1-t^2)=2t$, so $[1:t]^2=[1:1]$. This gives a half as a port in the model. Implementing multiplication by that new port or choosing an infinite sequence of halves requires further availability.

**Why no copying alone cannot force a half.** Enlarge the catalog instead to independent rational projective transformations of individual wires and permutations. Each output still depends on only one input, so no copier is possible and the four-response test still passes. The rational transformation $t\mapsto(1+t)/(1-t)$ is now a primitive and realizes the first column. There is still no rational root of $(t+1)^2=2$. The premise doing work is implementation through the original exchanges. Writing a variable twice in a formula and preparing independent physical outputs are different claims.

## Verification

The [log](check.txt) covers 10 new and 16 earlier Lean modules. The [independent exact checker](verify.py) compares the local formulas for the record marks and $H$ to the earlier sources, checks the copier and its inverse, and tests all four exclusion patterns. The general results use proofs without a search cutoff. Nothing here assumes that a physical device has been built or tested.

Run from this directory with Python 3. The full proof replay needs the prebuilt Obelisk v6 checkout with Mathlib dependencies at the revision recorded in the log. Lean compiles in a temporary directory with warnings treated as errors.

    python3 verify.py
    bash check.sh /path/to/obelisk-v6
    shasum -a 256 -c SHA256SUMS

