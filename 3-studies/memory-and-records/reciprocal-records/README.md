# Can an encounter force a record?

**Obelisk · 16 December 2026**  
[Rotate the comparison graphs](Index.html) · [Partition audit](probe.log) · [Independent checks](check.log)

Remove the observer, reward, later queries and deadline. Suppose two participants have an encounter. We ask what distinctions their resulting local states already contain. No standalone memory device is supplied. A record means a difference in the local state just after the encounter. Its duration is a separate question.

## The Reciprocal Record Theorem

In the finite binary model below, in dimensions 2 and every even dimension at least 6, the following conditions force each participant's local state to determine the **entire ordered input pair**.

* Relabeling the charges while preserving their comparisons preserves which local states agree.
* Somewhere, exchanging the participants changes the local state.
* The two participants can agree on some binary answer about their encounter, and that answer varies between two edges of one comparison triangle.

The last condition is existential. No preferred probe, output value, stored copy, subsequent use, or goal of recovery is required. It is still a substantive restriction on the interaction. The theorem assumes an encounter and does not explain why one happens.

### Setting

Use the binary comparison space of the earlier [departure](../Otherness-Departure/README.md) and [actuality](../Otherness-Actuality/README.md) studies. Let $V$ have finite dimension $d$ over the two-element field and a nondegenerate alternating bilinear form $B$. Thus $B(x,x)=0$, $B(x,y)=B(y,x)$ and only zero compares to zero against every charge. All ordered pairs with $B(x,y)=1$ are admitted. Write $z=x+y$. The three different nonzero members of their plane are $x,y,z$. All three edges compare positively.

Each side uses the same local law with itself first. The outputs are $L(x,y)$ and $L(y,x)$ in the same arbitrary state set. Equality of two outputs of $L$ is preserved under every simultaneous invertible linear change of charges preserving $B$. This assumption concerns the equivalence relation only. The output set has no stipulated algebra. Formally the shared answer is a map $h$ to two values with $hL(x,y)=hL(y,x)$ on all inputs, nonconstant on the edges of at least one such triangle. We do not require a relabeling to preserve the names of the answers.

### Proof

**First, all six orderings within a triangle have distinct local states.** Any two ordered positive pairs can be matched by a comparison-preserving linear change. Each is a basis of a nondegenerate plane. Extend it to a basis by successively choosing a nonzero vector and a partner pairing to one in the orthogonal complement, then continuing there. Mapping the resulting paired bases to one another preserves the form. In particular, all six permutations of a triangle are available.

An equality for a reversed pair would therefore hold everywhere, contrary to the role condition. An equality between two different unordered edges of a triangle can be transported to any two different edges of the witness triangle, with appropriate orientations. Since the common answer ignores reversal, this forces all three answers equal. This is impossible. The six-state conclusion already settles dimension two.

**Second, a collision between different planes forces one within a triangle when $d\ge6$.** Suppose encounters spanning distinct planes $P,Q$ have equal local states. Choose $q\in P^\perp$ outside $Q$ with nonzero pairing against some member of $Q$. This is possible since $Q$ is not contained in $(P^\perp)^\perp=P$. A nonzero linear functional on $P^\perp$ takes value one at $2^{d-3}\ge8$ points, whereas $Q$ contains four points.

The transvection $T_q(w)=w+B(w,q)q$ preserves the form by expansion and fixes $P$ pointwise. It fixes one nonzero member $v$ of $Q$ and moves the other two. Consequently the original encounter in $Q$ and its image give equal local states. The two ordered triangles have one entry $v$ in the same position of their lists $(x,y,x+y)$. Choose either remaining position. Its entries $a,a'=a+q$ satisfy

$$B(v,a)=B(v,a')=B(a,a')=1,\qquad a'\ne a+v.$$

Keep the positions fixed. The two named entries determine the third. The equality transports to **every** triple with these properties. Indeed $a'=a+v+w$ for a nonzero $w$ perpendicular to $a,v$. Extend the paired basis starting with $v,a$ and then $w$ and a partner in the complement. This works for any target triple.

In the complement of $v,a$ choose two independent mutually orthogonal vectors $e,f$, for instance the first vectors of two different basis pairs. With $v$ fixed, the following four entries in the chosen position give a chain of forced equalities.

$$a,\quad a+v+e,\quad a+f,\quad a+v.$$

Consecutive entries pair to one, each pairs to one with $v$, and no consecutive difference is $v$. Hence the endpoints give equal states. They are two different orderings of a single triangle, a contradiction. This proves injectivity. The converse follows by defining the common answer on any chosen unordered edge and reading it from the injective local state.

The argument also proves that just **six distinct local states on one triangle** suffice under the equality symmetry. This alternative does not postulate a readout. Both formulations have equivalent conclusions in the stated dimensions.

### What the size means

There are $N-1$ nonzero first inputs and $N/2$ possible partners per first input for $N=2^d$. In six dimensions the local record must have $63\times32=2,016$ possible values. An output consisting of a single charge among 64 possibilities cannot meet the conditions. The count measures distinguishable possibilities, with a fixed binary encoding requiring at least 11 bits. It makes no assumption about an input distribution.

## The Four-Dimensional Exception Theorem

For $d=4$ the exact minimum is **30** local states. There are 120 ordered inputs. It is possible to know the sum and separate the roles while leaving four inputs per state.

Fix the sum $z$. A pair is $(x,x+z)$ with $B(x,z)=1$. Identify $x$ and $u$ if they coincide or if $B(x,u)=1$ and $u\ne x+z$. Keep different sums separate. The relation is invariant from its formula.

To see why this defines two classes, fix $a$ with $B(a,z)=1$ and write $x=a+w+t z$ with $w$ in the two-dimensional complement of $a,z$. In this complement any two distinct nonzero elements pair to one. For different $w,w'$ the equality condition becomes $t+t'+B(w,w')=1$. This is precisely equality of $t+[w\ne0]$ and $t'+[w'\ne0]$ over the binary field. For equal $w$ it requires equal $t$. Each class has four members and reversal flips the class. The sum supplies the shared result, since the three edges have different sums. This realizes $15\times2=30$ states. The matching lower bound is a finite exhaustive computation below.

The diagrams hold $z=1$ fixed in a basis pairing adjacent bits. Each point is labeled by $x$. In six dimensions the three links $2,7,18,3$ connect a pair to its reversal under the attempted four-dimensional identification. The identical rule cannot separate the roles there. The general proof above excludes other invariant mergers as well.

[Four dimensions · vector](roles-4.svg) · [16K](roles-4.png) · [Six dimensions · vector](roles-6.svg) · [16K](roles-6.png)

## The Uncoupled Alternatives Theorem

The premises are independently consequential.

* Without role sensitivity, $L(x,y)=x+y$ is an actual symmetric interaction depending on both charges. At one fixed sum every positive partner of that sum could be the first input. Any two distinct nonzero first charges can produce a common sum because the two independent linear equations $B(x,z)=B(x',z)=1$ have a solution. Hence no nonconstant exact function of the first input is readable from that sum alone. The same holds for the second. Knowing one's old input separately would change this conclusion.
* Without the varying common answer, take the local state to be the cyclic ordering of $(x,y,x+y)$ up to rotation. Both inputs matter, reversal always changes the state and a common answer insensitive to reversal is constant inside each triangle. Three ordered encounters share each local state.
* Without equality symmetry, fix a total order and return $(x+y,[x<y])$. This distinguishes the two roles and shares the sum while using just $2(N-1)$ states. Reversal pairs the two classes bijectively at each sum.

## The Reversible Encounter Theorem

The conditions forcing full local records still permit a dynamics with no preferred time direction. Allow the participants local coordinates $(x,r)$ and $(y,s)$. Apply the same rule on every encounter, using $z=x+y$.

$$((x,r),(y,s))\longmapsto ((x,r+z),(y,s+z)).$$

This law is symmetric between participants and commutes with comparison-preserving linear changes. Starting with zero auxiliary coordinates, each local state after the event determines both original charges. Repeating the event restores both auxiliary coordinates to zero. The update is its own inverse on the full state space and requires no external phase bit.

The blank preparation here is an added choice for this countermodel. It selects which end one calls the creation of a record. The law also permits its removal. The proof forcing local injectivity assumes neither auxiliary registers nor this update. Distinguishability of the resulting states guarantees no duration for a trace.

## The Shared Distinction Theorem

There is a direction one can define between the two ensembles in the reversible example. On the blank side, any common answer $f(x)=g(y)$ for every positive pair must be constant. Any two first charges have a common partner by the two-equation argument. On the recorded side each participant can independently distinguish the entire pair, so every question about the ordered pair is common when the two positions may use their respective decoding functions. If both sides must use the same function, every question on unordered pairs remains common.

Thus one can orient this edge **toward more common information**. Iterating the very same law takes the edge in both directions. Turning that orientation into elapsed time requires a further physical condition.

## Verification

[probe.py](probe.py) exhausts comparison-invariant partitions in dimensions 2, 4 and 6 under all elementary transvections. The number of partitions found is 6, 17 and 10 respectively. This is an enumeration of equality patterns. It does not count the infinitely many ways to label them.

Fix one ordered input. For each possible identification with it, take the smallest equivalence relation closed under all generators by repeatedly uniting classes and adding images of each successful union. Failed unions add nothing since the links already made propagate their images. The resulting relation is determined by the block of the fixed input, since the generator action is transitive as checked by traversal. Representatives equivalent by generators fixing the input need only be tried once. Close these blocks under joins. Every invariant relation appears, since it is generated by identifying the base with the members of its own block and transporting that block.

To test for a common symmetric answer, further identify the base with its reversal and close. The resulting equivalence classes are exactly the maximal distinctions consistent with local equality and reversal. They separate triangle edges if the base class meets its triangle only in the base and its reverse. This test is exact because the permutations of each triangle are generated by the transvections along its three members. In dimension four the qualifying invariant blocks have sizes 1, 4, 4 and 4. Requiring the actual sum to be readable leaves sizes 1 and 4. The upper bound of four on block size holds even if additional symmetries are required. The explicit construction realizes it under all linear comparison symmetries.

[check.py](check.py) independently builds the fixed-sum graphs for every sum in dimensions four and six and directly checks all 14,400 tests of the exceptional equality relation against the four-dimensional generators. It also builds the offline explorer from the verified graph. No Lean certification or priority claim is made.

~~~sh
python3 -B probe.py | diff -u probe.log -
python3 -B check.py | diff -u check.log -
node browser.cjs
~~~

The numerical proofs use Python 3.9+ with the standard library. The optional browser check needs Node, Chrome and Playwright. It regenerates both SVG and 16,000 × 12,160 PNG figures. [Browser log](browser.log)
