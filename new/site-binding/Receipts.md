# A controlled contact and its record

[Overview](README.md) · [Proof of the obstruction](Binding.md) · [Prices](Geometry.md) · [Executable experiment](experiment.py) · [Arithmetic](bank.py)

## 1. Prove the interface first

Take the adjacent binary pairing on six bits, add a perpendicular pair $e=64,f=128$, $B(e,f)=1$, and let

$$q'(v+se+tf)=Q_6(v)+s+st,\qquad Q_6(v)=v_0v_1+v_2v_3+v_4v_5.$$

The lift is a particular calibration of [Blueprint 13](https://github.com/WILLxORxBILLY/obelisk-everything/tree/4612506b8e35fbcd73c82e186bb8be203c27221f/new/blueprint-reference). Install `p1` at $f$, and `t1` through `t63` at $\tau_i=i+(1+Q_6(i))e$. The first seven tags sum to $e$. The following linear map $J$ takes the eight verification basis masks in increasing order to the displayed lifted values.

| Mask | 1 | 2 | 4 | 8 | 16 | 32 | 64 | 128 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| $J$ | 79 | 65 | 68 | 180 | 49 | 3 | 28 | 69 |

Pairing these images gives the cube adjacency, and each has charge one. Nonsingularity makes the map injective. Polarization now proves isometry, preservation of charge and conjugacy of turns. The audit additionally checks all 256 inputs and 65,536 ordered pairs. The pins map to tags 3, 1, 15, 4, 28. The path radical 97 goes to 80 (tag 16), and reader 30 to $f$. The Ellis value 16 maps to tag 49.

**The installations are different.** All 63 tags span the seven-space $e^\perp$, so no eight-independent-site frame lies among them. The cube's disputed site 8 maps to 180 and the rival's 41 to 248, both with an $f$ component. The other two outsiders map to tags 5 and 49. Identity of profiles still does not identify occurrences. The exceptional rank-six pair representation, the rank-eight value bank and a family of 63 physical addresses play different roles. The embedding proved here is a value isometry into the calibrated lifted space.

## 2. A native experiment with the actual consumer

For each mask issue the handle from the pin tags. Use successive `produce` on positive intervals, `other` for the radical and the singular sums. [consumer.py](source/consumer.py) has no emitter arguments. It does not receive the selected index. B accepts $j+\delta e$ and decodes the six-bit address $j$. For nonzero $j$, let $y_i$ denote the least single-bit axis in the six-plane register hitting $i$. The program forms $g_i=[i=j]y_i$ on every installed lane. The following are actual subexpressions of the experiment, here written algebraically.

$$A_i=T_{g_i}\tau_i,\qquad S_i=T_{g_i}A_i,\qquad R_i=T_{S_i}g_i+g_i.$$

Thus $S_i=\tau_i$, $R_i=[i=j]\tau_i$. B emits the sum `cbTag`, the private component `cbReply`, and pure `cbNext` at $j+y_j$. Independently it constructs literal lines from $i$ through $y_i$ to $i+y_i$ and composes them. Its `cbAt` vector for name $k$ is $[i=j][k\in\{i,i+y_i\}]$. The nominal computation stays valid if the payload action is bypassed. No generated profile is used in place of a typed Port.

For the seven original actors and the radical, `cbTag` is the driver. Masks 5 and 9 request 76 and 71 but return tags 12 and 7 respectively. The calibration correction `other(cbTag,cbE)` restores the requested actor. No conversion of a value into a name is inferred.

The instrumentation applies the driver to the three exterior values in each frame, to a copy variant, and to a variant skipping the first destination. It samples the fixed-reader difference, the transported pair and restored target, and checks the self-reference read and both symmetric reductions. Every claim is recomputed from an independent chart outside the native expressions. With both endpoints transported, a proper pair gives zero difference. If the target is skipped but the reader moves, that control can change, exactly as measured.

**Two cuts of the experiment.** A native model supports at most 64 named ports. The intact consumer uses all 64. In `Contact*.obl.xz` the exterior operands and the substitute are explicit generated profiles, and the driver is directly downstream of B. In `Bound*.obl.xz` the exterior slots including the equal copy have distinct **literal names**. The replay reads `cbTag` against $f,e,\tau_1,\tau_2,\tau_4,\tau_8,\tau_{16},\tau_{32}$, decodes the unique matching value, applies the stated correction and instantiates the second comparison matrix with that driver and the fixed named recipients. These eight binary comparisons suffice by spanning and separation. This is a deliberately full-width audit transfer, not a minimum packet claim for a known panel. The smaller model may identify some profiles internally if its tested span is degenerate. Only the specified comparisons are used. The evaluator checks both sets of results, with the same exterior instrument. A host supplies the second model's wiring and transfer. No native cross-model cast or authenticated physical handoff is claimed.

## 3. Negative controls and the scope of trust

At mask 3, $j=2$, $y_j=1$, $\tau_j=66$. Compare the following cases.

| First effective action | Change on intended lane | Change on shadow | Forwarded pulse detected | Record on 63 intended lanes |
|---|---:|---:|---:|---:|
| Live | 1 | 0 | 1 | 99 |
| Equal generated copy | 0 | 1 | 1 | 0 |
| Bypass the first turn and restoration | 0 | 0 | 0 | 0 |

The bypass still has the original tag to compute $R_j$. The copy has the same profile to restore. In all three, the terminal tag is 66, reply 64, next 3 and the named endpoints are 2 and 3. The replay compares all 4,032 selection and endpoint read bits plus the three full value outputs and handle, and the four terminal exterior $E$ answers. It checks the different intermediate states independently. This is a collision on the specified released record, not byte equality of source code, private monitors or full evaluator logs.

In the separate named exterior trial `u` and `copyU` have identical profiles. A forwarded reading succeeds on either. The intended `u` tap changes only on actual service there. In another trial three exterior hits become two with a skipped first turn. The after-restoration operands and $E=0$ agree. The fixed hit vector and parity disagree. With a genuine miss even the mid-turn difference is zero. [Alias](native/Alias.obl) isolates the effect of names, [RankTwo](native/RankTwo.obl) that of independent switches.

For event evidence require a fresh aperture onto the intended pre-turn and active versions, trusted association to the invocation and installation, no other writers, no substitution or replay of the tap, and a specified set of possible events. Functional evaluation of `.obl` expressions exhibits the cuts and their values. It does not establish that an external physical process ran or is uniquely the cause of the values. [Blueprint 13's receipt](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4612506b8e35fbcd73c82e186bb8be203c27221f/new/blueprint-reference/REPORT-13.md) has its own 253-state problem (idle, 63 indices, two ingress lanes, two private alternatives). Its eight bits are for that target. We do not identify it with the sparse code below.

## 4. Four linear bits, exactly when?

Measure a difference $d$ using linear rows $Y(d)=(B(r_i,d))$. For detecting zero versus a **single arbitrary odd difference** in this plus bank, the kernel must contain no odd vector. Equivalently it is totally singular for $q$. Polarization makes it isotropic, so its dimension is at most four by separation. At least four bits are necessary. Conversely a maximal four-dimensional singular kernel works. This is a linear information bound, including an adaptive sequence of linear tests on the all-zero branch. A nonlinear detector with access to the full difference could just return one bit $q(d)$ on this promise.

Use in order $r=(9,36,66,144)$ in the Ellis chart, hence $(251,71,93,116)$ in the lift. Their span $K$ has dimension four, $q|_K=0$ and $K=K^\perp$. These are supplied linear reads synthesizable by `other`. [Binding.detector](Binding.lean) checks every odd input. For nonzero syndrome $y$, a fibre $a+K$ has $q(a+k)=q(a)+B(a,k)$. The functional on $K$ is nonzero, so **eight** odd values have each nonzero syndrome. This is detection, not full identity. Every nonzero vector occurs as a difference of two odd values (also checked exhaustively). To see this, a nonzero odd vector has an odd partner hitting it, for example by the counting argument below. A nonzero singular vector can be extended to a hyperbolic pair and has an odd orthogonal partner in its complement. In both cases $q(a+d)=q(a)=1$ for a suitable $a$. Full linear identity for an unknown odd difference thus costs eight fixed rows. Arbitrary indexing of zero and 120 odd values takes seven bits.

If the **probe rows themselves** must be odd, even five cannot suffice. A four-dimensional singular kernel has entirely singular perpendicular. For a three-dimensional singular kernel $L$, $L^\perp/L$ is a hyperbolic plane, by splitting three hyperbolic pairs from the plus space. It has just one odd element. All odd rows in $L^\perp$ then span at most $3+1$ dimensions, short of the required five. Six suffice via the odd rows $(3,4,10,32,69,148)$ in the Ellis chart, checked in [bank.py](bank.py). This is a fixed linear panel or all-zero-branch statement.

An odd **target** $v$ contacted by all possible odd actors has only **14** possible nonzero signatures. Within the fibre of $Y(v)$, odd $v+k$ satisfy $B(v,k)=0$, so none hit. In every other nonzero fibre, the two independent equations for oddness and hitting cut the 16 possibilities to four. Thus there are 56 eligible actors. The restriction matters when pricing partial records.

Blueprint's native pulses are six **singular** axes, so the odd guarantee alone cannot justify a single one of them. The explicitly embedded detector gives, in increasing axis order, $3,7,5,14,9,13$, all nonzero. In contrast the actual singular driver 71 at mask 9 has zero syndrome and $B(f,71)=1$. The fixed reader succeeds there. For a promised known hitting command a single trusted binary hit read suffices to distinguish its effective service from idle. Without any restriction on nonzero differences a fixed linear zero detector needs all eight rows.

## 5. The 63-lane code and its exact limits

Assume a fixed authenticated lane enumeration, simultaneous or consistently latched samples of those lanes, at most one nonzero local difference in the monitored window, and nonvanishing $y=Y(d)$ for every allowed nonzero difference. Embed the four low binary coefficients into $\mathbf F_{64}=\mathbf F_2[X]/(X^6+X+1)$. This is an injective linear embedding of a vector space. No subfield of size 16 is required. Give lane $i$ a distinct multiplier $\alpha_i=i$ in six-bit polynomial notation. [The field check](bank.py) verifies multiplication by every nonzero element permutes the 63 nonzero elements, proving the required field property.

$$\mathcal R=\left(\sum_i y_i,\ \sum_i\alpha_i y_i\right).$$

The first component costs four bits, the second six. With one nonzero contribution, divide the second by the first to recover the multiplier. With none, both are zero. This is an ordinary sparse linear measurement, not protection against malicious rewiring. It identifies the lane and $y$, not the full actor, the trigger, provenance or frame membership.

| Target and admitted population | Sharp retained width |
|---|---:|
| Idle or lane **and** arbitrary nonzero $y$ | 10 bits for $1+63\cdot15=946$ states |
| Idle or lane and odd hitting signature, fixed odd target per lane, all odd actors offered | 10 bits for $1+63\cdot14=883$ states |
| Location alone, arbitrary nonzero $y$, linear compression of the $y_i$ | 10 bits |
| Location alone, 14 possible $y$ per lane as above, linear compression of the $y_i$ | 9 bits |
| Location alone, arbitrary nonlinear reduction after reliable local detection, or calibrated Blueprint axis per lane | 6 bits for idle plus 63 possibilities |
| Effective change at a known challenged slot versus idle | 1 bit |

For all 15, a linear location encoder must be injective on each lane's four-space to avoid an idle alias. Its nonzero images on different lanes must be disjoint, proving the same 946 bound. For 14, the kernel of a lane map may contain only zero and its missing signature. Rank is at least three and at least seven nonzero outputs are needed per lane. Hence $1+63\cdot7=442$ possibilities require nine bits. Attain this by quotienting each lane by its missing signature to obtain $t\in\mathbf F_8$, with $\mathbf F_8$ represented modulo $X^3+X+1$. Assign distinct pairs $(a_i,b_i)\in\mathbf F_8^2$ and send the XOR of $(t,a_i t,b_i t)$. A single nonzero term identifies the pair. The audit verifies linearity and disjointness on all 63 lanes. This restriction to the $y_i$ matters. With access to the original target and active value, $B(v_i,v_i')$ immediately gives a bit per lane. XOR the six-bit address gated by that bit. For calibrated Blueprint, a fixed row detecting the known axis at each lane does the same.

**Collisions.** With multiple arbitrary writes, $(1,1)$ and $(2,2)$ in (address,signature) notation sum to the record of $(3,3)$. Even the calibrated Blueprint pulses at 4 and 16 mimic 27. All three together vanish. Exhaustively, six of 1,953 calibrated double activations mimic a single, and two of 39,711 triples vanish. A miss or a restored transient sampled at its endpoints may yield zero independently of coding. The [interactive experiment](index.html) lets the reader combine any of the actual 63 calibrated codes.

There is a useful special extension to three exterior wires **if** the same known actor is applied at each and its local signature is nonzero. Assign three distinct multipliers. All eight hit subsets have different records. Equal records would give a nonempty even symmetric difference with zero multiplier sum, necessarily two equal multipliers. Thus the ten-bit rule here effectively supplies a stable vector. Three bits already suffice. This conclusion depends on the common actor, stable labels and physical captures. It cannot be used to price an anonymous $E$ oracle or arbitrary concurrent bank writes.

## 6. Cost of obtaining the record

The unchanged consumer generates 32,553 ASCII bytes, 618 assignments, 409 `turn`, 524 `other`, 126 literal `line`, 63 `compose`, 64 vector `compare` and 63 `change` expressions. This includes 57 profile products and 4,032 selection/route read positions. It evaluates candidate operations across all lanes. Only the payload first pass has a unique effective recipient. On the original seven calls that is 2,863 consumer turns, 441 monitored lane opportunities, 7 effective first-pass pulses and 7 restorations. Direct exterior application and undo cost another 42 turns on one selected triple, apart from diagnostics. A five-call version uses 2,045 consumer turns, 315 lane opportunities and 30 exterior turns. They are source-level counts. No gate-depth, energy or clock conversion is assumed.

Our concrete ten-bit circuit additionally builds 63 differences and makes 252 scalar comparisons per bank cut. Including reader synthesis and the wired parity reductions the fragment has 1,086 `other` expressions, measured in [the replay](evidence/replay.txt). Seven uses give 1,764 scalar comparison positions and 70 retained bits if all seven syndromes are retained. Pre/post comparisons made separately would require twice as many read positions. Monitoring all 63 lanes catches a possible wrong-lane hit in the promised sparse model. Checking only a known requested wire is cheaper and cannot establish that no other wire changed. The 10-bit storage count never means ten physical samples. [Trial counts](data/trials.json) include the larger redundant diagnostic harness, which checks 7,165 read positions per Contact run including route vectors and independent reference reads. Derived syndromes and data transfers do not create missing physical apertures.

## 7. Entropy and the original exchange

In the original chart put $Q_r(v)=q(v)+B(r,v)$ with $r=30$ and $(x,y,w)=(97,113,16)$. The lifted values are $(80,97,49)$, at addresses $(16,33,49)$. The three pairs hit and $x+y=w$. Roles are $(0,0,1)$. The turn about $x$ swaps $y,w$. Fixed $r$ changes the role assignment to $(0,1,0)$, while $Q_{T_xr}(T_xv)=Q_r(v)$ because $q(x)=1$. Thus a fixed read can add edge $xy$ to the previous opposite-role edges $xw,yw$. The transported read preserves the old partition. This is the same active-versus-covariant distinction as the differential test. For singular actors, transporting the entire quadratic refinement would also have to account for the change of $q$.

Under [entropy 28's common-mass and identification assumptions](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89bbc4144e756157d0945c633e8afc4508d3f894/new/entropy-geometric-frontier-20261228/glue/Peers.md) the reciprocal area equations are $c_{ij}=4\pi/\mathcal A_{ij}=r_i+r_j$, $r_i=1/p_i$. Differences alternate in sign along observed edges. The exchange closes an odd cycle and forces those differences to vanish, for example $2r_x=c_{xy}+c_{xw}-c_{yw}$. Without authenticated cross-round identities the vertices may have to be split and the deduction can fail. [Entropy 29](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eb7f28180f018e5e8b059053a69194e41912d9c4/new/entropy-geometric-frontier-20261228/receipt/Peers.md) similarly distinguishes what is available at one cut from what a later recipient inherits. Both candidate geometries here support the identical exchange. Resolving a mass ambiguity on an identified cycle supplies no elementary-site assignment.
