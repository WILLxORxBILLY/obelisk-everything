# The full carrier has its own signed memory

The [11 plane action](../11/Crossing.md) and [Integration 22](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d1683268c5d557cc6fe928d77f896d46e8064fe0/new/integration/report-22/04-return.md) act on profiles. We test the extra requirement that every borrowed representative, including signs, comes back. We use their exact four shortened words and their seed grades 010012. The results below are specific to that compiler and this signed lift.

## Occupation and production

For a grade $v$ let $u(v)=(v,1+q(v))$. On a hit, $u(a+b)=u(a)+u(b)$. On a silent F19 crossing the two lifts exchange. The original eight have independent grade projections. Birth adds a dependent lift. The silent shear makes grade 67 of square exponent zero from two negative squares and raises the lift rank to nine. Subsequent positive turns, positive births and crossings preserve this rank. A six-place plane with nonzero profiles $a,b,a+b$ and $b(a,b)=1$ has lift rank two. If there are $n$ roles, $9\le n-6+2$. Thus thirteen are necessary for the full action here.

Borrow E slots (0,4) or U slots (0,2), denoting their two signed residents by $a,b$. Both square to minus and they hit each other. All three nonzero plane grades have negative square. Use four genuine positive births in this order
$$z=ba,\quad e=az,\quad d=zb,\quad g=ez.$$
They give $e=b,d=a,g=-a,z=-ab$. Order the six named sockets as $(a,b,d,g,e,z)$. All four children have live parents retained at birth. After restoration close them in reverse. This requires separate child occupations even at equal grade, a stronger permission than the first live junction alone. Five actors, the target and the remaining spare are outside the carrier. This attains thirteen.

**Concurrent terminal detection costs fourteen** if the carrier is disjoint from H and the target throughout its service, remains in its single active plane, and a final independent target phase must be detected by current invariant products. At thirteen the plane must use at least two of the three spare roles. In the installed bank their grades are independent modulo H. Thus the whole plane is in the span of non-target grades and all four added roles are occupied in it. In particular the high-bit character annihilates the whole carrier. Its entire signed state can coexist with an invisible last-target fault. This proof assumes the plane is made with those installed spare operands, without prior exchange of their information with the target or recoding the service bank. At fourteen first retain $XA$ as in [Reference](Reference.md), then operate the above plane. Read target and order, restore and discharge the plane, repair the target, and close its witness. [compose.py](compose.py) interleaves each service hit with its actual carrier word and checks both target interventions. The fourteen count is not a general lower bound for time sharing or for comparison across independently sensed endpoint versions.

## Crossing rule and finite optimization

On adjacent signed sockets $(P,Q)$ use $(QP,P)$ if they hit and $(Q,P)$ otherwise. This is a right-product lift of F19. Inversion sends $(U,V)$ to $(V,UV^{-1})$ on a hit and swaps on a miss. The signed rule is supplied. Its grade projection is exactly the profile action in the original interpreter. Apply the following strings in written order, once per accepted request. Refusal does not steer the carrier.

```text
A  0221001223443223411230012
B  0013221034432234112301122
C  0112210344322341123011220
D  0010012210332100433422310012210
```

Each route has 212 positive crossings. F8 at sockets (0,3) reports $P$, the route bit. Integration's `1034` if negative restores the grades. In the signed lift a single marker value corresponds to multiple signed endpoints. No common invertible restoration word can send two such states to one exact seed. Even when grade-correcting by `1034` works, a signed test or equivalent history resource remains necessary.

![Signed carrier cleanup](carrier.svg)

| Language | Signed endpoints by marker | Minimum worst adaptive binary sign tests after marker | Fixed tests after marker | Maximum shortest positive reset |
|---|---|---:|---:|---:|
| 16 | 4, 4 | 2 | 2 | 9 |
| 44 | 6, 5 | 3 | 4 | 9 |

The read menu for this table is current closed products on the six signed sockets. Fixed panels may depend on the marker. Adaptive trees use earlier signs. The last column counts a terminal restoration word alone, with no `1034` prerequisite. It is minimized in worst case over all 16 section choices of the four extra operands at these fixed grades, even granting arbitrary signs for their initialization. The displayed four births attain all three minima. We do not assert optimality over different representations, compiler words or feedback during the 212 crossings.

**Reproducible finite proof.** All reorientations of $a,b$ are characters of the plane and extend to ambient grade characters. Hence the four child signs relative to one chosen pair cover the possibilities up to such characters. The eight plane elements obey the same product law for any such pair. [carrier.py](carrier.py) exhausts the 16 choices, the two languages and all instructions, checking inverse identities. [carrier.txt](carrier.txt) gives the complete spectra. Even at the best initialization, at least 4 or 6 states occur at one marker, forcing two or three adaptive bits. For a fixed marker the observable parity masks are exactly the nonempty subsets with zero grade, as repetitions, inverses and permutations contribute only calibrated constants. Enumerate combinations of these masks in increasing size and stop only when their answer vectors separate all distinct signed tuples. Every initialization needs four in the worst case on 44. The chosen initialization (mask 9 relative to the script's default seed) admits the following panels.

| Language | Positive marker | Negative marker |
|---|---|---|
| 16 | 23, 35 | 11, 20 |
| 44 | 5, 9, 18, 35 | 5, 11, 17 |

Bit j of a mask selects socket j. Multiply in increasing order and inspect the central sign. For adaptive acquisition branch on every nonconstant mask and accept a tree if both branches fit the remaining depth. [cleanup.json](cleanup.json) contains the executable panels, reset words, histories and adaptive trees. A tree node is [mask, positive child, negative child], a string is a leaf. Keys start with 1 for the strict language and 0 for the broad one, then the marker bit. Reverse breadth-first search from the seed with the five inverse letters enumerates all positive predecessors in distance order. The first word for each is shortest by induction on layers. For the selected seed there are 1,458 reachable predecessors. Each reported reset is replayed forward on both E and U for every orientation of the borrowed pair.

The compact reset emits or retains the endpoint class to implement reversible cleanup when the history is absent. There are 8 or 11 such labels including marker, thus three or four bits in a joint fixed-length code. An independent target answer doubles them. If the entire chronological transcript is already retained, compute the reset index from it or invert the actual 212 steps with explicit inverse access. Such a transcript is an alternative paid resource. A clean grade marker by itself is neither an orientation sensor nor evidence that the actual source executed the requested word.
