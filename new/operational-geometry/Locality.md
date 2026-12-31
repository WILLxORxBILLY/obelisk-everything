# When can the machine establish locality?

[Opening result](README.md) · [Reconstruction](Reconstruction.md) · [Processor](Processor.md) · [Interactive gates](index.html)

**The one-hop property used here is dependence.** A change to one independent site input may affect only itself and its contact neighbors. A command is tested on its full input domain at the specified boundary. Intermediate connections, elapsed time, scheduling, spatial distance and the cost of transport are distinct. If locality is required of each primitive, test each primitive on its actual input wires. A computation may be implemented through several relays even though the resulting dependence is one-hop. If only chosen initial states are accessible, the observations need only admit a compatible extension.

## 1 · The exact obstruction at five ports

Let $P$ be independent actual pinned sites and $C(x)=(B(p,x))_{p\in P}$. This map onto the bit strings is surjective by nondegeneracy. Site $v$ has column $c_v=C(v)$. Permit every port update
$$x\longmapsto x+\sum_{i\in P} p_i \phi_i(C(x)).$$
The functions can be arbitrary, including compositions. Substitution proves closure under composition. This is an upper envelope for path-controlled writes. It includes every transvection about any path sum. It does not include a sixth independent sensor or a gate writing into an unpinned factor. An external reader acting only on the final algebraic state is covered by execution equivalence. Using such a reader to control an internal write can enlarge the envelope.

**Theorem.** Put
$$K_i(F)=\operatorname{span}\{c_v:v\in F,\ v\ne p_i,\ B(p_i,v)=0\}.$$
The update is one-hop iff every $\phi_i$ is invariant under translation by $K_i(F)$. Two frames give the same locality answer to *every* update of this form iff the spaces $K_i$ agree at every pin.

Indeed a forbidden change by $v$ translates the sensor argument by $c_v$ without changing the original coordinate at $i$. Its effect vanishes everywhere iff $c_v$ is a period. Periods are closed under addition. This proves the first assertion and one direction of the second. For unequal subspaces use a linear functional vanishing on one and nonzero on the other, obtained by extending a basis. Write at that row only. Surjectivity ensures all sensor inputs are tested. The criterion holds equally for a list of independent sensor profiles extending the pins with the corresponding longer columns. The same proof works for arbitrary offset functions at each admitted row. It charges the permission to implement or test them.

**The actual pair.** Use the same physical bank, the same pins and the two outside triples $(8,128,16)$ and $(41,128,16)$. Both frames have rank eight and close positively to the same 120 values. The edge totals are 12 and 10. In path order their exterior columns are $(10,17,21)$ and $(2,17,21)$. Path columns are $(2,5,10,20,8)$. Both yield the following annihilators, with zero omitted. A sensor mask belongs here exactly when it defines a local single-row write.

| Target pin | Masks in $K_i^\perp$ |
|---|---|
| 32 | 1, 20, 21 |
| 2 | 2 |
| 1 | 4, 17, 21 |
| 4 | 8 |
| 64 | 5, 16, 21 |

Direct substitution suffices. For instance at 32 the forbidden columns of the path span 10, 20 and 8, already containing both 10 and 2. [Independent check](independent.py) forms every actual forbidden span in both cases. No nonlinear port control can separate them through this one-hop test. In the whole support **540** pinned classes match the cube on every path transvection, **21** on all port updates above. With actors from positive path production alone every class matches all 15 turn verdicts. Arbitrary precision on the common algebraic output cannot compensate for the lost distinction.

## 2 · A fixed reader changes the gate menu

Use the actual reference $r=30$ below, identified operationally as Blueprint's installed reader under the verified lift. Its number is a proof label. It detects $z$, so $W=\langle P,r\rangle$ is six-dimensional and nonsingular. Indeed $B(r,z)=1$ first excludes a coefficient on $r$ in a radical vector, and then excludes the remaining multiple of $z$. No site identity for $r$ is asserted. Grant its use as a fixed sensor. A reference transported with the signal and giving only the invariant output does not grant this sensor. If the machine retains a copy or can undo its transport, include that capability.

Test the following commands separately. A row gate is
$$G_{i,u}(x)=x+B(u,x)p_i,\qquad u\in W\setminus\{0\}.$$
There are $5\cdot63=315$ row tests and 63 possible whole transvections $T_u$. Each gets one boolean answer about one-hop dependency. Gates are measured as functions, including possibly irreversible target updates, using retained inputs and separately prepared output slots. Requiring a reversible in-place automorphism would change this menu.

**Lawful enactment.** `other(turn(u,x),x)` produces $B(u,x)u$. A second such difference about $p_i$ transfers the bit to $p_i$ if $B(p_i,u)=1$. Otherwise first transfer through a relay in $W$ hitting both. Such a relay exists by nondegeneracy, since the two linear equations are independent or identical. Add the resulting bit times $p_i$ back to the preserved input. This requires no sensor of site coordinates. [Native cube](native/Cube.obl) and [noncube](native/Twin.obl) execute this construction.

**Establishing a verdict.** For a gate a forbidden witness is precisely an actual elementary input $v$ other than $p_i$ with $B(v,p_i)=0$ and $B(v,u)=1$. For a turn, expand $u$ on actual sites and test this condition for each target in its support. For the radical in this panel the support is already known. In both cases the map is linear. Thus the complete list of single-input perturbations determines all dependencies. If an apparatus can prepare every elementary input and compare the changed outputs, the locality verdict follows by finite calculation. No locality axiom is then used. Conversely, merely knowing the command is legal, seeing it complete, or seeing every profile output without an elementary-input binding provides no such verdict. A yes answer requires a complete test or an independent guarantee. A no answer can be witnessed by a single forbidden response.

![Direct dependency test](plates/dependencies.png)

## 3 · Exact calibrated prices

**Target.** Certify the original cube with this particular relation to the fixed reader against all 89,196 noncube lifts of the five pins. The goal is shape. The detector may abstain on another cube setting. The following panel is optimal. Masks are little-endian on $(p_0,p_1,p_2,p_3,p_4,r)$. Each row costs one locality verdict, irrespective of how that verdict was physically obtained.

| Command | Target | Sensor mask | One hop on reference | One hop on ten-link rival |
|---|---:|---:|---:|---:|
| Gate | 32 | 38 | 0 | 1 |
| Gate | 2 | 20 | 0 | 0 |
| Gate | 2 | 48 | 0 | 0 |
| Gate | 1 | 33 | 1 | 0 |
| Gate | 4 | 5 | 0 | 0 |
| Gate | 4 | 33 | 0 | 0 |
| Gate | 64 | 41 | 0 | 0 |
| Whole turn | 32, 1, 64 | 21 | 1 | 1 |

The eight answers leave precisely the two cube triples $(8,128,16)$ and $(8,232,16)$. They are related by a lawful transport fixing both pins and reader. To see this, map corresponding sites. The six sensor rows agree on the bases, so the image of $r$ pairs identically to $r$ on a spanning set. Separation proves equality. The distinction persists if the bank is pointwise labelled.

**Lower bound without optimizing software.** The [eight rival triples](data/rivals.json) are actual generating bases, each attached to the same five sites. Evaluate all 378 commands by changing one input at a time. The sets of commands disagreeing with the target on these eight cases are pairwise disjoint, of sizes 4, 4, 4, 4, 4, 8, 4 and 5. Thus at least eight verdicts are necessary, including on the target transcript of any adaptive certificate. Each member of the winning panel eliminates a different one of these rivals. [independent.py](independent.py) verifies the claim by direct expansion of outputs, testing cube shape by degree three and bipartiteness. In eight vertices a simple cubic bipartite graph is $K_{4,4}$ minus a perfect matching, hence the cube.

**What the restrictions cost.** Row gates alone cost nine. An optimal panel of (pin index, mask) pairs is $(0,20),(0,38),(1,20),(1,48),(2,16),(2,48),(3,5),(3,33),(4,44)$. All 63 transvections alone still tie 5,064 noncube lifts. Accepting every positive one-hop fact in the full menu leaves 1,198 noncube lifts. The negative facts alone leave 62. The [pruned row](data/obligations9.json) and [mixed](data/obligations8.json) clause sets each have 32 constraints. The exact branching proof in the opening result yields respectively 387,072 and 12,288 minimum panels. Costs change if a whole set of checks can be returned in one observation. No universal gate count is implied.

**Failure on other calibrations.** Partition the 12 actual cube sets by their entire 378-answer strings. Six patterns occur twice each. The numbers of noncube sets sharing those strings are $0,0,2,2,2,2$. Thus even the full menu is insufficient for a total decision on arbitrary cube placements relative to that single reader. The anonymous criterion in the opening result has no such exception. This is why the reader-assisted certificate cannot be promoted to an intrinsic cube law.
