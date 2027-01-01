# 22.2 · The cost of a clean receipt

## Joint theorem

Use [the single game](01-game.md), including the unknown bank and the late intervention, with the following common source interface. On passing the first test read the final stationary panel below and expose $(u,t,p)$ internally, nothing else from that panel. Then continue on the same bank. In the fixed version all four stationary comparisons are issued. The adaptive version issues three. No further restriction on reversible processing of these bits is needed.

| Offered words | Clean data labels incl. abort | Further reads after panel, adaptive / fixed | Total extra grade reads, adaptive / fixed |
|---|---:|---:|---:|
| Displayed two | 9 | 2 / 2 | 5 / 6 |
| Distinct first four | 65 | 4 / 4 | 7 / 8 |
| Counts and refusal alone | 177 | 7 / 9 | 10 / 13 |

These are simultaneous exact minima in the stated architecture. Each successful run also uses 19 actual deliveries (18 grade writes), two orientation reads and the [return operation](04-return.md). The first delivery of the **test** supplies the missing panel equation. The 16-row total grade lower bounds even allow arbitrary interleaving of the panel and track comparisons without the specified opening. The other two rows use that opening. We do not extrapolate them to an unconstrained change of aperture. Terminal data, time, external service and signal resources are separate axes.

### Opening

Use slot numbers in brackets and hats for installed named actors. Read
$$
u=B(\widehat A,[1]),\quad t=B(\widehat A,[4]),\quad
b=B(\widehat B,[3]),\quad c=B(\widehat D,[2]).
$$
Select $b$ if $u=1$ else $c$. Set $p=t(1+\mathrm{selected})$. A preinitialized zero bit gets $t$ by XOR and then the controlled contribution $t$ times the selected answer. In the fixed list gate the two contributions on opposite values of $u$. There is no unwanted saved reply. Let the E bank have tag one. For each tag
$$
u=\mathrm{tag}+\alpha,\quad t=1+\rho,\quad
(b,c)=(\beta,1)\ \text{in E},\quad(1,\beta)\ \text{in U}.
$$
Here $\alpha,\rho,\beta$ pair $z$ with slots 1,4 and respectively 3 or 2. Together with slot 7 they give a basis of dual readings on Z in either roster (all 16 strings in [the replay](gate.py)). A wrong branch meets an internal one. Thus $p$ is exact. Before the first hit, testing also $\delta$ costs four adaptive or five fixed reads. On the true branch one must kill all four shift directions. Both 2 and 3 are needed by a fixed source panel because the non-H slot changes bank. With the attempt already committed, the three or four remaining reads use unchanged residents even just after hit one.

### Distinct first four

A hit toggles every other axis. Positions $(1,3),(2,4),(5,7),(6,8)$ are respectively the pairs AC, BD, BD, AC in either order. These four independent choices give 16 histories. Let $T_k$ be the actual moving grade. Define

$$
x=t+B(T_1,[4]),\qquad y=u+B(T_3,[1]),\qquad
m=B(T_6,\widehat B),\qquad l=1+B(T_7,\widehat A).
$$

They mark respectively first C, second D, fifth successful D, sixth successful A. For example $g_1=164,195$ gives slot-4 readings $1,0$. The possible $g_3=135,132$ give opposite readings against 2 and 13, exactly canceled by the tag in $u$. At cuts 6 and 7 the shifted named comparison equals its unshifted value. Substitution gives the last two indicators. The sign bit is $P=1+x+y+m+l=B(T_2,16)+B(T_6,16)$. Directly XOR the first two track reads **into** $t,u$. All source garbage is gone and all four order bits are present. This is how the opening and the track can coexist without separate scratch storage or two separate erasures.

For a lower bound freeze the layout, initial orientation and enacted bit (the independent intervention allows this). Every permitted grade comparison is affine on three displacement bits and four path bits. At odd cuts the shift enters only against an external resident. At even cuts it vanishes from the target. The target varies affinely within a half, with one choice at an odd cut and at most two at an even cut. On any genuine path the common kernel of the replies must vanish. A nonzero direction changes membership or the word and follows the same branch. Hence seven. For a fixed panel to see the third outside functional it must involve both slots 2 and 3. In the two $h=67$ layouts the unused one is axis E. Any row involving it as the numbered stationary operand is constant there, even against the moving target (the E bit is $k\bmod 2$). This wastes at least one row, proving eight. A fixed list cannot condition its address on the hidden tag.

### An erasure constraint

For any opening states that differ but must end at the same clean answer under two external reply schedules, the first trajectory **must** query a differing entry. Otherwise run that state under the second schedule. It follows precisely its original trajectory, yet under the same second schedule two different states now end together. This contradicts reversibility, including with adaptive selectors. Use a fixed orientation and the same enacted bit throughout. The only external information entering the receiver is the stated reply schedule, even if the bank itself has other state. This argument relies on a common reversible receiver on the whole domain, with no garbage port.

Fix $h=67$, either tag, and $\beta=1$. Varying $\alpha,\rho$ gives four distinct openings, all with $p=0$. Holding the word fixed, each path must interrogate both masks. Only a stationary query against the relevant outside slot or an odd moving query against that slot can see the corresponding mask. No row sees both. For the displayed pair, two suffice. Erase $u$ by rereading it, then convert $t$ at cut 7 by XOR with the slot-4 comparison. The two values of $g_7$ are 195 and 164. This recovers the branch. One ordinary moving read suffices when the opening has no cleanup duty.

**A smaller reward need not buy a cheaper acquisition.** With the 16 words ask only for clean $(p,P,\theta)$, dropping order. Four tail reads still suffice and are necessary. Erase $u,t$ and take the two slot-4 parity probes at cuts 2 and 6. Conversely suppose three suffice. On each of the four false openings above, two probes must see the masks. At fixed shift each such probe sees at most one choice and each other probe touches at most one half. The row span at every leaf must contain the four-bit parity. This forces both mask probes to see distinct singletons in one half, and the third probe to see the full other half. The three independent equations leave exactly two of the 16 words at a leaf. All eight reply strings are therefore realized at each opening. Apply the same dummy zero table to every probe, holding the sign data fixed. Each opening then has a legal trajectory and the four distinct states must end in at most two codes. This violates injectivity. The dummy schedule is just a test of the reversible gates. It need not be a physical bank. This separates the five-read known-layout inference result from clean operation of the exposed source panel.

## Counts without a distinctness receipt

Enumerate the 2,520 permutations of AABBCCDD. Keep a word exactly when every step hits, E misses after four, and the target returns. There are 44, of which 16 have odd sign. Index them as in [service.json](data/service.json). Let $v_k$ be the four occurrence parities after $k$ successes. A target read against a named actor $i$ gives $v_{k,i}$ up to the known initial bit and $k\bmod 2$. Slot 4 gives $v_{k,A}+v_{k,D}$ in the true chart. The other residents add at most coordinate forms up to these known complements. Thus for one known genuine layout the ordinary decision menu has five directions at each cut. [Exact optimization](search.py) gives

| Asked on a known chart, inference only | Adaptive | Fixed |
|---|---:|---:|
| 16, predicted sign | 2 | 2 |
| 16, word | 4 | 4 |
| 44, predicted sign | 5 | 6 |
| 44, word | 6 | 8 |

For the adaptive recurrence split the current word set on any nonconstant such form at a cut no earlier than the last. Decrement budget and require both children feasible. Stop at a constant answer. For fixed probes hit every set of columns distinguishing two required outputs. The [certificate](data/optimum.json) stores the attaining trees (one-child first, then zero-child), fixed sets and search counts. These inference trees alone would not justify clean return.

**Achieving seven and nine after the opening.** Erase $u$ with one stationary read. At cut one overwrite $t$ by $1+t+B(T_1,16)=[w_1=A]$. This is the first bit of both the saved six-question tree and the following eight-bit panel, with entries giving cut and coordinate.

~~~text
1 A    2 D    3 B    4 A    4 C    5 B    6 D    7 A
~~~

All later reads of the tree and this panel use only named coordinates. They work on every passed shift. At any prefix store only its feasible branch index. Different parents have disjoint children. For each reply extend the specified injections to permutations of the available indices. Equivalently for an adaptive tree partition the indices by descendant sets and split a parent by a controlled transposition inside that set. A leaf has its unique word code even if no further read is needed. No time or reply log remains in that code.

**Adaptive exclusion, even for nonlinear use of the opening.** Use just the two $h=67$ installations at $z=134$. Both give $(u,t,b,c)=(1,1,1,1)$. Thus 88 tag-word pairs start together. Within either tag $z=185$ flips just $u$ and $z=231$ flips just $t$, preserving the false membership. By the erasure constraint each trajectory requires both kinds of sensitivity. Here is a finite relaxation with a negative answer even if only the $u$ obligation is enforced.

Represent these 88 alternatives by a bit set $G$. State is $(G,k,b,D)$ with earliest available cut, remaining budget and outstanding masks. For each probe let $C$ be its one-set and $m$ the mask whose flip changes its value. [tail.py](tail.py) forms all 144 scheduled entries for these worlds, verifying that each flip either changes the entire column or none, never both masks. A stationary or terminal probe is constant or splits only the tags, and none that splits tags sees $t$. Grant a tag split discharging $u$ at **any** cut. A constant probe that just discharges a mask can be deferred to a leaf in this relaxation. No other information is lost by skipping constant probes since the recursion allows arbitrary subsequent processing.

At a single remaining word accept iff $b\ge |D|$. Reject if more than $2^b$ words remain. Otherwise take the OR over splitting probes at $j\ge k$ of the AND for $G\cap C,G\setminus C$, each with $(j,b-1,D\setminus m)$. Complementing a column or retaining just the earliest identical split with equal remaining duties is harmless. The recurrence is necessary by induction on budget. For six reads the four results for no obligation, $u$, $t$, both are **yes, no, yes, no**. At seven both pass. [Raw integer columns and results](data/tail.json) reproduce the exclusion. This proof gives the decoder even more power than a clean reversible automaton.

**Fixed exclusion.** On the same two layouts at $z=0$, $u$ differs. Within each layout all different words must be separated. Across layouts at equal word the clean answer agrees, so at least one later column must differ by the erasure constraint. Include every named coordinate and slots 1 through 4 at each intermediate cut. Other slots agree across these layouts and supply named forms or constants. Grant a universal tag column for every track-independent discriminator. The 1,260 different constraints reduce by inclusion to 234. Recursively hit one member of a smallest remaining set and delete covered constraints, rejecting a budget smaller than a disjoint packing. The exhaustive [search](search.py) visits 45,742 memoized subproblems through the first feasible budget of nine. Both exclusions allow extra internal receiver space. The charge is for keeping and returning the particular opening, not for reading the unaudited order twice.
