# 25.1 · A complete gluing test with one sign per charge

**Theorem.** On the six installed lists, consider normalized real four-dimensional transport, with the same map on every use of a directed hit and inverse on reversal. Take linked triangle records on charge zero and all legal triangle records on charge one. The local tests below, the specified projective triangle checks, and **one binary test per charge** are necessary and sufficient for a signed extension. Both binary tests use the same actor set **1, 7, 19, 21**. If the tests pass, the proof constructs an extension. With projective edge choices fixed there are exactly two lifts per charge up to vertex signs. This decides compatibility of given data. Existence of data passing the tests in dimension four is still open.

| Quantity | Charge zero | Charge one |
|---|---:|---:|
| Grades / active edges | 135 / 2,513 | 120 / 1,960 |
| Edges with forced projective transport from carried tuples | 2,510 | at least 550 |
| Squares / unbased triangles | 11,950 / 9,605 | 7,170 / 7,560 |
| Automatic or installed projective comparisons | 2,203 | 0 |
| Direct projective triangle checks | **838** | **1,841** |
| Further comparisons forced by local relations | 18,514 | 12,889 |
| Independent local sign equations | 19,176 | 12,889 |
| Remaining global sign equations | **1** | **1** |

The two direct check counts are **minimal under the stated initial facts and last-unknown rules**, even adaptively. This lower bound is combinatorial. More matrix identities could supply additional free comparisons.

## 1 · The experiment and its inputs

Apply [§4.1, original register, F12 and F14 source locations](../19/Sources.md) to the [installed charts and charge](../17/Construction.md). Otherness of two columns gives the acting grade x. Turn t to t+x only when the comparison hits. The charge difference is Q(x)+B(t,x)=0. Keep the intermediate grade when comparing the two orders. Endpoint substitution loses the difference. Requiring a negative identity around the square makes it survive every common invertible continuation on a nonzero state. This last condition is supplied. There are exactly 1,195 commissioned pairs, with no additional silent exchanges. Grade zero and the seven unused edges need no comparisons. Divide each map by the positive fourth root of the modulus of its determinant. This preserves inverse pairs and the negative-square contract. All input records below have determinant modulus one.

Follow [the path-order convention](../22/Station.md). Keep one based record U for each legal placement in the stated menu, with inverse in the other orientation. At charge zero every solution has the [sixty-station property](../24/Density.md), with [short witnesses](../24/Five.md). The stations are unknown. The test below requires compatibility on the entire graph simultaneously. It never picks sixty convenient grades.

## 2 · Force the transport before testing any sign lift

Require each linked pair of returns to anticommute. These are nine actual square exchanges. At an edge impose **one simultaneous linear system** on its matrix M. In row convention require $U_t M=M V_u$ for every carried triangle. For an external slide the destination V is minus its record, since sliding takes three squares. For rebasing, V uses the cyclically continued orientation, possibly the inverse of the stored record. Use the [carried rule](../18/arena.py) on both charges. On charge one include even unlinked legal triangles when applying this rule. All compared records must be present at both ends.

On each ordinary charge-zero edge a nonzero solution is automatically invertible and unique up to a scalar. Indeed the two tuples are absolutely irreducible by the [perpendicular argument](../24/Gluing.md), independently repeated for every edge by [cells.py](cells.py). A nonzero intertwiner therefore has trivial kernel, and the quotient of two is scalar. In particular this condition is simply rank below 16 on the simultaneous system, and then the rank is exactly 15. Normalize any generator. Install each of the other three active edges by completing square 182, 3092 or 3365 to minus identity using the three known edges. Retest carried equations on those edges. All other incident faces remain subject to the theorem. This removes **all free edge matrices** on charge zero given the records.

The same irreducibility certificate succeeds for 550 edges of charge one. On each remaining edge allow any invertible solution. For a single such kernel there is an invertible member iff its determinant polynomial is nonzero. The grid 0 through 4 per basis variable suffices by degree four and univariate interpolation in succession. Joint feasibility still requires compatible choices, so committing to the first invertible member can lose solutions. The certificate count makes no converse claim about the other 1,410 edges.

For a square the target is minus identity. For a triangle it is its supplied oriented record. A comparison is **projective** if the actual path product equals the target up to a scalar, necessarily a real sign after normalization. Its bit is zero at equality and one at negation. This is independent of base and orientation by rebasing. Use one cell per unbased triangle.

## 3 · Local relations with one missing comparison

Use the following four families of closed surfaces. Impose the tetrahedron and fan target identities in the selected edge frames. Cubes and prisms need no extra target test.

* **Cube.** Take the six faces of three mutually commissioned hits. All targets are central with product positive.
* **Prism.** Slide a retained triangle through a hit commissioned with all three actors. Use both triangles and the three side squares. The prescribed minus on the transported record cancels the product of the three square signs.
* **Tetrahedron.** Take four mutually adjacent grades with all four triangle cells present. At pole p multiply the three prescribed circuits p-a-b-p, p-b-c-p, p-c-a-p. Require the result to equal the prescribed a-b-c-a conjugated to p by edge p-a.
* **Fan.** For a square and a pole adjacent to its four corners, multiply the four prescribed pole triangles cyclically along the square. Require minus identity. Use a fan only when all four records are present.

Each row has two consequences. If all but one comparison are projective then so is the last. Once projective, all discrepancy bits in the row sum to zero. For the last two families this follows by the displayed radial cancellations with actual maps, retaining the order. For the prism, slide across the three sides in order. A missing side can be isolated by cancellation of invertible prefixes and suffixes using the target slide. For the cube use the two three-swap sequences reversing the order of the three hits. Each uses three distinct faces, the other sequence the complementary three. Five scalar discrepancies force the sixth by invertibility. These arguments never commute arbitrary matrices. A change of scalar signs on the edge lifts preserves every imposed identity.

## 4 · The exact schedules

On a square take the intersection of carried names over its four sides. Transport around it fixes the record of each such name. The verifier checks the two parity bits, for inversion and negation, directly. If the common tuple passes the same irreducibility test, the square product is scalar. This supplies 2,200 charge-zero squares. Add the three installed ones. Use no automatic comparisons on charge one.

Number squares as in [panels.py](../17/panels.py). Append triangle cells in lexicographic order of their sorted three edge IDs. Order relation families as above, sorting the incidence tuples inside each family. [Zero schedule](basis.json) and [one schedule](one.json) give all initial, direct and derived cells. Each pivot is the ID of one unknown and the ID of its forcing row. The generator tries triangles in increasing order, closing all last-unknown consequences after each addition. Neither run needs any direct square check. All 36,285 cells are covered. The order in the files can be replayed taking the whole seed list first.

Here is a matching lower bound. Associate to each cell the binary vector of its incident edges with one extra coordinate
$$b(f)=\frac12\sum_{(e,s)\in f}sD_e\pmod2,$$
where the orientation s is +1 in increasing grade order and −1 otherwise. D is one for a mixed actor and zero for a pure one. Each triangle has even mixed count and each square uses each actor twice. The signed sum is even and orientation reversal leaves b unchanged. The augmented vectors sum to zero around each of the four surfaces, also checked directly. Thus taking a last unknown cannot enlarge their span. The augmented ranks are 2,379 and 1,841. The initial ranks are 1,541 and zero. Each new check increases rank by at most one, giving precisely the stated optima.

## 5 · A single sign is left

Let A be the cell-by-edge incidence matrix. Flipping the edge signs by x changes the discrepancy vector by Ax. Every local row annihilates A and the column b. The schedules give independent local rows by triangularity. To count what is left, express each pivot in terms of the initial and direct cells using XOR. Reduce every local row in these coordinates. On charge zero 662 further independent rows remain, on charge one none. [Replay](cells.py) checks the extra row indices and every rank. Thus the space of assignments satisfying local parity is exactly
$$\operatorname{im} A\oplus\langle b\rangle.$$
Indeed the ordinary incidence ranks are 2,378 and 1,840, and b is independent as the following circuit shows.

| Charge | Square IDs | Corner grades in union |
|---|---|---|
| 0 | 3, 23, 33, 1012, 1022, 2322 | 106, 108, 109, 120, 121, 126, 127 |
| 1 | 2, 13, 19, 607, 613, 1393 | 3, 4, 5, 16, 17, 22, 23 |

Each edge appears twice, so the six discrepancies sum to an edge-sign invariant. The b values are 1,1,1,0,0,0 on each list. Hence the sum is exactly the coefficient of b. **Zero is sufficient**. Solve Ax equal to the discrepancies and apply the signs. All prescribed records and every commissioned square now agree exactly. Conversely an actual solution passes every test. The kernel modulo vertex signs has dimension one on each connected graph by the ranks in the table. D generates it since its half-boundary is nontrivial, whereas a vertex coboundary lifts to an integral gradient. These counts are for fixed projective choices and quotient by vertex signs.

**Six squares are minimal.** A nonempty binary cycle of distinct squares needs every edge of a selected square covered again. Two distinct squares share at most one edge. Adjacent shared edges determine both actors and the fourth vertex. Opposite shared edges determine the other actor up to adding the first, and that alternative has charge zero, hence is unavailable. Thus at least five squares are required. At five every pair would share one edge. Their distinct unordered actor pairs would intersect pairwise, hence form a star (three pairs forming a triangle permit no fourth). But a noncentral actor of this star occurs on only one square. Its edges cannot cancel. This proves the support bound for a nonzero test using squares alone.

The six-square circuit from [24.1](../24/Gluing.md) had ruled out one class of lifts. Here it is the **complete remaining sign test** for arbitrary real four-dimensional actions on charge zero, with the same mechanism on charge one. Realizing the projective triangle systems is still a substantive independent requirement.
