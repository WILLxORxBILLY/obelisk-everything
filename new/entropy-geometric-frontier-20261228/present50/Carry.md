# Transporting a comparison without exposing the grade

## What the receiver buys

On the original eight ports use the [binary chart](../floor48/charge.py), with comparison rows 22, 41, 73, 134, 97, 146, 148 and 104 in low-bit order. Write $V$ for the binary eight-space, $B$ for this nonsingular alternating pairing, $q$ for the refinement with charge one on the eight inputs. Thus $q(x+y)=q(x)+q(y)+B(x,y)$. Let M be the 120 charged grades and S the 135 nonzero singular grades. Every charged turn $T_a x=x+B(a,x)a$ preserves charge and comparison. The eight initial turns generate the group G used below. No random choice between actors is needed.

Take a controller with a classical record c. A grade $x\in S$ is initially present. During service an arbitrary word in the eight turns acts on x, with the same **issued command** available to the controller. It must update c without another look at x. No response bit, private branch history or external frame is delivered to the decoder unless priced below. Every prefix may be the last. Only then is the target $z\in S$ specified. A terminal measurement may consume the data. Indefinite reuse concerns the controller before that test.

The native safety demand is that every pair of possible current grades at the same c is silent. It has a precise interpretation under the [Integration 29 carrier](https://github.com/WILLxORxBILLY/obelisk-everything/blob/00ca83bf602561e19aabee09a855c6e2c0f41fb0/new/integration/report-29/02-prices.md) and [Report 49 calibration](../signal49/Acquisition.md). Grant data $Z_xh$ where $Z_x$ has diagonal $(-1)^{B(i,x)}$ on M. For every grade and history allow every positive $h=u\cos\theta+v\sin\theta$ in the earlier ball, with u the normalized constant vector, v a unit vector in the adjacency eigenspace of eigenvalue 8, and $0\le\tan\theta\le1/\sqrt{14000}$. Allow t additional matched preparations. The command permutes reader indices simultaneously in every system. Indeed $T Z_x h=Z_{Tx}Th$ in the permutation representation. This preserves the whole ball bijectively. No nuisance information about h is thereby acquired.

With certain true acceptance and false return at most $1/100$, **safety is necessary and sufficient for every $0\le t\le172$**. For colliding grades x and y, choose target y. After target correction the true inputs force the entire symmetric power of the 36-dimensional variation space into the accepting subspace. The reason is that the pure powers range over an open cone after rescaling. A polynomial vanishing there vanishes identically. For even one charged difference the [attaining vector](../signal49/Blind.md) forces false probability at least
$$
 (R+tC)/(t+1),\qquad R=132731/210015,\quad C=11296321/1764252009.
$$
This exceeds the cap through 172. On a silent class, reject targets outside the class and use the [blind projection](../signal49/Fusion.md) inside. The worst nonzero singular difference already passes with zero preparations. At 173 the full test can dispense with labels. This uses one declared carrier, with no requirement to preserve an additional agreement outcome.

The classical address must be acquired upstream. Even at the nominal input the 120-level states for distinct grades have absolute overlap $1/15$. A deterministic read of distinct classical labels from those states alone would distinguish nonorthogonal states with certainty, which is impossible. No native operation is claimed to perform the permutation coherently or to synthesize this measurement.

## The hidden state costs more than full disclosure

For each reachable c let $F_c$ contain **all** possible current grades across histories, and $U_c$ be its binary span. Safety is exactly that $U_c$ is totally singular, by polarization. For every command,
$$
                 T_a U_c\subseteq U_{\mathrm{next}(c,a)}.
$$
Choose a state with maximum span dimension d. Along every suffix inclusion becomes equality since $T_a$ preserves dimension. The machine must therefore store at least the entire orbit size of this single subspace. This argument permits irreversible deterministic controllers.

The [eight-generator check](carry.py) gives one orbit in each singular dimension from 1 through 4, of respective sizes 135, 1575, 2025 and 270. Consequently **any** controller merging even one pair of distinct grades at any reachable state needs at least 270 states. Without a merger 135 suffice, by storing x. This is a price of coarse disclosure, not an information advantage of forgetting.

For attainment open with [the nine classes](../signal49/Spread.md). Each is a totally singular four-space U with zero omitted. Store just U, then replace it by $T_a U$ at each command. For a target in the current U the blind terminal test suffices. The register makes no distinction within its 15-grade class, even given the command history. It has exactly 270 reachable states, or nine fixed-length bits. Its update is reversible given the command. A fixed nine-label reader that must predict its own future labels requires the grade by Report 49. Here the reader itself moves.

More generally take a split binary space of dimension $2m$, $m\ge2$, and a group transitive on totally singular d-spaces at each d. For the purely binary safety problem the exact minimum given at least one merger is
$$
 \min_{2\le d\le m}\;{m\brack d}_2\prod_{j=m-d}^{m-1}(1+2^j).
$$
The bracket counts binary d-spaces in dimension m. At dimension i an isotropic flag extends by one of $(2^{m-i}-1)(2^{m-i-1}+1)$ singular points of its split orthogonal quotient, by writing the quotient charge as a dot product of two equal blocks. Divide the flag count by $\prod_{s=1}^d(2^s-1)$ to forget the flag. For sufficiency choose a minimizing d and assign each grade the first d-space containing it in a fixed enumeration. The first space merges all its nonzero points. Transport that assigned subspace. This statement does not require a spread in every dimension.

## When the orientation is shared

Suppose instead the controller starts with nine labels on S. Every such safe partition must be a spread, a partition by the nonzero points of nine totally singular four-spaces, because no class exceeds 15. Allow a public register updated from commands alone, plus at most L private labels at each public state. Count labels even when implemented by local relabeling. Each command word transports all nine opening planes. Distinct current planes cannot share a private label at the same public state. Their union could lie in a totally singular space only if the planes were equal.

There is an exact finite reduction for the least public state count. Minimize $|G\mathcal A|$ over families $\mathcal A$ of at most L planes containing the opening spread. Here $G\mathcal A$ denotes the orbit of the whole family. Indeed at each public state collect all planes reaching it over all histories. Each command carries that entire family into the next. At maximum family size it must carry it onto the next. Its orbit gives the lower bound, and an inverse word aligns its contained spread with the opening one. For sufficiency carry the family publicly and the sorted index of the selected member privately, permuting the index when the family is transported.

[Exact cover and orbit replay](carry.log) enumerate 1920 spreads in a single orbit. Distinct spreads share at most three members. For $9\le L\le14$ exactly **1920 public states** are therefore necessary and sufficient, or eleven public bits. For $135\le L<270$ exactly **two** suffice. The plane graph splits into two halves of 135, every spread is internal to one half and each original turn exchanges halves. Carry the half publicly and the plane index privately. One public state would require the full 270-plane orbit. For $L\ge270$ one suffices. The [full budget proof](Budget.md) evaluates every intermediate budget by an additional finite-group argument. A freely available past command tape would change the accounting.

## Exactly five adaptive comparisons

For a selected U the additional target predicate is membership in U. If z lies outside U, some possible $x\in U$ hits it, since $U^\perp=U$. If the terminal receives only target-corrected data, the selected U and the replies to its target probes, that z must be distinguished from every target in U. Otherwise one of the same charged collisions defeats the cap. Target correction itself is an independently priced operation. An apparatus given the full target mask could instead use direct classical decoding.

For split dimension $2m$, a maximal singular U and nonzero singular targets, the exact cost using charged binary comparisons is $m+2$ fixed or **$m+1$ adaptive**. For fixed tests their common kernel K must lie in U. Otherwise take $k\in K\setminus U$ and a nonzero $x\in U$ with $B(k,x)=q(k)$, possible since the linear functional is nonzero and $m\ge2$. Then $x+k$ is singular outside U with the same readings. A kernel of dimension m or $m-1$ inside U is impossible for charged tests. Its orthogonal quotient has dimension zero or is a split plane with only one charged vector, insufficient to span the quotient.

For the adaptive lower bound choose $x\in U$ hitting the first charged reader, which exists by self-duality. If that positive path used at most m queries, choose an m-space K inside their common kernel and put $q_x(k)=q(k)+B(x,k)$. Every $k\in K\setminus U$ must have $q_x(k)=1$. Character orthogonality gives
$$
             \sum_{K}(-1)^{q_x}=\sum_{K^\perp}(-1)^{q_x}.
$$
Indeed the unnormalized transform of this sign at y is $2^m(-1)^{q_x(y)}$ by completing the square and using $q(x)=0$. Also $|K\cap U|=|K^\perp\cap U|$ by dimension and self-duality. Hence the same forced value one holds throughout $K^\perp\setminus U$. Every reader on this path belongs there, is charged and therefore missed x. This contradicts the very first hit.

Choose two charged actors $w_1,w_2$ that hit, for instance masks 1 and 2. Their span W has all three nonzero vectors charged. The map $x\mapsto(B(w_1,x),B(w_2,x))$ has rank two on U since $U^\perp=U$ and $W\cap U=0$. Choose $u_i\in U$ matching the two readings of $w_i$ and put $k_i=w_i+u_i$. They are charged, hit one another and are orthogonal to W. Let $r_j$ be a basis of $U_0=U\cap W^\perp$. Keep these $m+2$ charged rows
$$
                  w_1,w_2,k_1,k_2,\quad k_1+r_j\quad(1\le j\le m-2).
$$
Read $b_i=B(w_i,z)$. Choose nonzero $c=(c_1,c_2)$ with $c\cdot b=0$. Read $k=c_1k_1+c_2k_2$ and every $k+r_j$, accepting membership precisely when all these final readings vanish. On U this holds because $k_i$ and $w_i$ agree there. For each b choose a matching $x\in U$, possibly zero. The common kernel of these $m+1$ rows is exactly $U_0+\langle k\rangle$, by independence and direct orthogonality. A passing z is therefore $x+r+e k$ with $r\in U_0$. Singularity forces $e=0$ since k is charged and orthogonal to x and r. This also proves sufficiency of the fixed stored rows, by adding their comparison bits.

Every requested auxiliary row can be formed by actual hits. For $k=k_1$ use the held rows. Otherwise form $k_3=k_1+k_2$ by production. For $k=k_2$ pair each held $k_1+r_j$ with $k_3$, and for $k=k_3$ pair it with $k_2$. Each pair hits. This costs at most $m-1$ extra positive productions. Initial preparation at rank eight can use the [112-hit closure](../signal49/Closure.obl) and addressed selection. A simultaneous commanded turn on the six registers transports all these identities with six attempted turns, without consulting x. Control, target correction, initial loading, scratch and acknowledgment of misses still need implementation.

## The cost of carrying literal registers

For ordered charged registers with literal turn updates, and probe actors generated from their span alone, the rank bound of six still applies. Any adaptive transcript is constant on every coset of the full register annihilator. Hence that annihilator K lies in U and has dimension at most two. A group element fixing the registers fixes $K^\perp$ pointwise. Its difference from the identity maps $V/K^\perp$ into K by pairing against fixed vectors. Preservation of charge makes that map an alternating bilinear form on the quotient, since K is totally singular. There are at most two such forms. Thus the reachable orbit has size at least half the group order.

The [replay](carry.py) computes the order by successive point stabilizers. With a word $p_y$ taking the current base point to y, the generators $p_{gy}^{-1}gp_y$ generate its stabilizer by telescoping along each returning word. Eight basis orbit sizes multiply to 348,364,800. For the six actual held rows the factors 120, 56, 36, 20, 9 and 4 multiply to **174,182,400**. The bound is attained. The 28-bit count is the size needed to index these literal orientations, distinct from the nine bits for abstract plane transport. Loading a particular list for every opening label can be done by transporting this one list along the certified plane paths since the plane orbit is transitive. Reading six grade registers directly uses 48 binary coordinates before routing and scratch.

The grade at the opening is a separate acquisition cost. Every fixed linear bank determining the spread address separates all grades, since [each nonzero difference](carry.py) occurs between distinct labels. In any deterministic tree of binary linear questions computing the opening address, every leaf with a nonzero reply is an affine subset of its selected plane with cardinality a power of two. There is only one all-zero path. At least eight of the nine classes of size 15 therefore require a singleton leaf. Transport can preserve the coarse address after loading. It cannot establish that the loading trace itself hides every grade.

The calculations use the classical geometry of singular spaces, spreads, character sums and Schreier generators. The native contribution here is the specific hit construction, the operational separation of stored labels from their lawfully updated orientations, and the incidence proof of the adaptive comparison price. The [data](carry.json) record zero-based plane and spread indices, the eight successor columns in basis order, the opening labels and the charged menus. Enumerating spreads by exact cover is a finite certificate with no efficient general search guarantee.
