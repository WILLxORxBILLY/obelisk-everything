# Blueprint 14 · Who issues the next turn?

[Offline execution atlas](visual/index.html) · [Physical ledger](ACCESS.md) · [Moment decoder and bounds](moments/README.md) · [Lean proof map](lean/README.md) · [Replay](REPLAY.md)

**A return can select and drive the next effective interaction inside an already issued computation. It cannot issue that computation.** There is no additional decision by the host between the two contacts in these programs. The entire second opportunity is already in the program. Removing it leaves the same returned distinction, completely intact and usable.

For a fixed linear monitor seeing only rank-eight changes at 63 independent sites, **ten retained bits are necessary and sufficient** to distinguish the changed site from all others and from idle. Another lawful monitor uses six bits by comparing the two actual site versions. The cost of acquiring the measurement changes. Neither receipt supplies an instruction, time, nor evidence about a wire the monitor could not see.

This study continues Blueprint 13 at `4612506b8e35fbcd73c82e186bb8be203c27221f`. Everything runs through the archived dictionary. No original program, interpreter, foundation or mathematical rule was modified.

![A return and two continuations](visual/capture.svg)

## 1 · A decisive cut in an actual program

Start with the short native pair [Stop](native/Stop.obl) and [Act](native/Act.obl). Both use the same literal prefix. Recipient 26 is hit, then restored. Its reply is one and the next reference is 27. Stop observes this state. Act supplies two more opportunities and only 27 changes. [Stay](native/Stay.obl) changes the private input so the same issued instructions instead affect 26. These short examples specialize the first address. They let the reader inspect every operation directly.

The stronger pair is [Halt63](native/Halt63.obl) and [Twin1](native/Twin1.obl.xz). Their executable source is identical through command 18,721. Both have passed through the full capture and decoded solely from the ten returned bits. The first program ends with observations at that point. The second runs another 9,600 commands before undo. [Unissued](native/Unissued.obl.xz) instead reverses the prefix from exactly that cut. In all three cases the data at the cut include receipt 789, decoded site 26, private answer 1 and next reference 27. No version of the first contact imposes the second.

**Theorem for the archived semantics.** A finite committed instruction list may have arbitrary state-dependent effects. Write a configuration as $(s,P)$ with live state $s$ and pending instructions $P$. An issued head $f$ effects $(s,f::P)\mapsto(f(s),P)$. After $k$ such steps with remainder $Q$, $k+|Q|=|P|$. Induction also gives the same final value as evaluating the original list. For any prefix $A$, the runs $A$ and $A$ followed by $f$ have identical data after $|A|$ instructions. At that cut only the latter can take another step. Any decision computed solely from the returned data agrees on the two cuts and therefore cannot characterize the presence of an enabled next instruction. This remains true if the observer sees the entire data bank.

[Schedule.lean](lean/Schedule.lean) proves this statement, finite exhaustion and the site-27 witness. Why does this abstraction apply? In the pinned `w/fundamental/rust/src/engine.rs`, `execute_program` starts at 3495. It visits the finite declarations, then judgments, and returns its report. `eval_call` evaluates its arguments at 1103–1108. `branch` at 1315 produces a value or formula. `turn` at 1341 applies an explicitly invoked operation or constructs a transform. `compile` and `enact` at 1511 and 1536 manipulate specified words and transforms. A bounded internal machine simulation at 3354 also consumes a supplied budget. None attaches a new declaration, event listener or autonomous feedback loop to a returned profile. The interpreter's second evaluation checks determinism. The test files' judgments consume no output as a new command. This source audit is separate from the formal schedule proof.

The converse requires care. Once a program is running, a dependency on an earlier response can drive another turn without a fresh host choice. There is no claim that real hardware must have a periodic clock. An asynchronous device could supply a completion signal and physical feedback. To distinguish stop from one fire at the identical data cut requires at least two control alternatives. A single available opportunity, or an independently installed enable for a prewired opportunity, suffices for that distinction. A stored enable alone supplies no physical transition. Recurrence requires a mechanism to renew opportunities and a liveness premise about their delivery. The finite grammar does not supply either. No additional rule of participation is assumed.

## 2 · The exact fixed linear bank

Use $V=X\oplus Y$ with four binary coordinates on each side, $q(x,y)=x\cdot y$, and polar form $B((x,y),(x',y'))=x\cdot y'+x'\cdot y$. Bytes store $x$ low and $y$ high. A turn is $T_a r=r+B(a,r)a$. For $q(a)=1$ an effective turn has $B(a,r)=1$, changes $r$ by $a$, preserves $q(r)$ and is undone by the same turn. Since $x\cdot y=1$, necessarily $y\ne0$. These are assumptions about the monitored contacts. General auxiliary profile arithmetic uses the ordinary dictionary on both singular and nonsingular values.

A protected window measures the difference between the actual recipient immediately before and immediately after its opportunity, **before restoration**. A fixed linear bank on $V^{63}$ has the form $C(d)=\sum_i C_i d_i$. The promise is zero or one nonzero $d_i$, and every positive actor is available at every site on some admissible input. The receiver has no other site-identifying input. It need only report the site or idle.

**Upper bound.** Take $K=\mathbb F_2[z]/(z^6+z+1)$. The independent field check generates all 63 nonzero elements by successive powers of $z$. Label site $i$ by the polynomial with binary coefficient word $i$ for $1\le i\le63$. Embed $Y$ as the degree-below-four subspace $W$ of $K$. It is a binary subspace, with no closure under field multiplication assumed. Set

$$
 C_i(x,y)=(y,\alpha_i y),\qquad
 C(d)=(Y_0,Y_1).
$$

Store the four bits of $Y_0$ followed by the six bits of $Y_1$. Zero means idle on the promise. Otherwise divide $Y_1$ by $Y_0$ or test all 63 equalities in parallel. Distinct labels are separated because multiplication by nonzero $Y_0$ is injective. Each nonzero $y$ admits eight $x$ with $x\cdot y=1$. Thus each site contributes exactly 15 nonzero codes, giving 945 active words, one idle word and 78 unused ten-bit words. [Grid](native/Grid.obl.xz) exercises the whole active alphabet with actual positive turns, live taps, restoration and inverse cleanup in separate windows. It uses a common recipient value 16 and chooses $x_0=1$ plus one other set coordinate of $y$ if needed. All those actors hit the chosen recipient.

![The complete receipt alphabet](visual/bank.svg)

**Lower bound for arbitrary binary linear banks.** Idle maps to zero. Therefore $L_i=\ker C_i$ contains no positive vector. Every vector in it is singular and polarization makes it pairwise orthogonal. Nondegeneracy gives $L_i\subseteq L_i^\perp$ and $\dim L_i\le4$. Rank at least four by itself would not prove the required count on the restricted positive inputs.

Fix a nonempty positive fibre $F$. Any two members differ by a kernel vector, so $q(u+v)=0$ forces $B(u,v)=0$. Fix $a\in F$. Both $F$ and $a+F$ lie in the totally orthogonal span of $F$. They are disjoint because the first has norm one and the second norm zero. Hence $2|F|\le 2^4$ and $|F|\le8$. There are $15\cdot8=120$ positive inputs, forcing at least 15 distinct positive outputs per site **at every allowed rank**. These attainable images must be disjoint across sites. Including zero gives $2^b\ge1+63\cdot15=946$, so $b\ge10$. [Counting](lean/Counting.lean) and [Bank](lean/Bank.lean) verify this without importing a dimension theorem, by an orthogonality sum. [Field](lean/Field.lean) verifies the matching packed encoder.

The disjointness requirement concerns the attainable positive images. An arbitrary map can also have output words reached only by singular inputs. No condition on overlap of those unused words is needed.

**How rigid is a ten-bit solution?** Let $s=\dim L_i$. There are $2^{8-s}$ cosets, of which $2^{8-2s}$ lie in $L_i^\perp$. On an outside coset $v+L_i$, $q(v+w)=q(v)+B(v,w)$ takes each value equally often. On an inside coset it is constant. If $u=2^{8-s}-2^{8-2s}$, the exact number of nonzero codes attained on positives is therefore $u+(120-u2^{s-1})/2^s$. For $s=0$ the outside term is zero.

|Kernel dimension|4|3|2|1|0|
|---|---:|---:|---:|---:|---:|
|Attainable positive codes|15|29|54|92|120|
|Extra words above the minimum|0|14|39|77|105|

Only 78 spare words exist. Thus at least 58 of the 63 local maps in any ten-bit solution must have maximal singular kernel, and none can be injective. This is a counting restriction. It does not assert that every distribution satisfying it can be installed.

## 3 · When six bits really suffice

A monitor with both actual versions may use

$$B(r,T_a r)=B(a,r)^2=B(a,r).$$

Hence one comparison of the two versions at each site directly gives its change flag, independently of $a$. XOR the labels whose flags are set. On the one-event promise this gives zero or the site, using six bits. All 64 results can occur, so six bits are optimal for site or idle with this access. [Paired](native/Paired.obl.xz) computes both the direct comparison readings and a reusable profile-rail realization by expanding $B$ into eight scalar products. Both give 26. The direct comparisons are terminal bits. The reusable version pays for access to both profiles.

This does not contradict the ten-bit theorem. The paired test depends on the old value. Alternatively $q(d)$ is a nonlinear flag on the promised change alphabet. If each old $r_i$ is supplied to the monitor at setup and never changes between windows, even $d\mapsto B(r_i,d)$ is linear for that particular installation. Then only actors that hit that fixed $r_i$ are possible there. The universal positive-menu hypothesis fails. The ten-bit bank is uniform across unknown old values. It needs neither the old value in its coefficients nor an actor identifier. It retains $y$ as well as the site. The paired six-bit result loses $y$.

## 4 · What is actually installed

The source audit found a decisive resource limit. The archived checker (`checker.rs` 333–336 and 383–386) permits at most 64 names in a comparison matrix. A handle selects an opportunity. It does not supply the site values, their physical registers or their names.

|Program|Original Ports|Site data and access|
|---|---|---|
|Twin0, Twin1|63 recipients and one actor|Eight recipient values supply a fixed basis. The other 55 values can be chosen independently|
|Wide|Eight basis names, 55 recipients and one actor|Eight additional writable profile slots have separate eight-bit loads. All 63 site values can vary independently|
|Bridge0, Bridge1|Blueprint 13's original 63 tags and reader|Six coordinates of each tag are fixed by the site. The private lifts satisfy one calibration equation|

In Wide, eight basis probes distinguish every possible value of each named row. The other 55 recipients need no mutual independence as vectors of one eight-dimensional space. Their **input values** vary independently over installations. The extra eight slots are genuine operands, and their loads are explicit expressions. They are not eight new nominal Ports. With eight dedicated calibration names and a separate actor name, 55 is the maximum number of additional original recipients in this particular interface. No universal impossibility of other calibration strategies is inferred.

A model containing 63 arbitrary independent eight-dimensional subspaces would be a different demand. Here 63 independently writable registers carry values in one common calibrated space. The aggregate acts on the product of those registers. The native language evaluates explicit versions. The physical register interpretation overwrites only the designated target, with all other slots preserved. Neither evaluation is evidence of an external device responding outside the model.

### Transport from Blueprint 13

[The linker](bridge.py) inserts the new client at the old handoff following 424,454 register commands. Deleting that inserted block and its terminal checks recovers every byte of the archived twin source. The client has access only to the restored bank, the reference wire, the reader and clean reserve. It never receives the first client's receipt or packet.

Send the old adjacent-pair basis in order to new bit positions $(0,4,1,5,2,6,3,7)$. This is an isometry of the **alternating** forms. It does not assert preservation of a previously supplied quadratic role assignment. The seven low tags sum to $e$ at new position 3 and `p1` is the partner $f$ at position 7. Remove each unknown lift by adding $T_{e+f}(T_f t+t)$ to the corresponding tag. Six paired probes of the incoming profile recover the low address bits independent of the lift. The new client supplies a fixed actor at positions 2 and 6, byte 68. It is positive, hits both transported tags 26 and 27, and leaves the private test independent of the routing request.

On input packet 11089, both [Bridge0](native/Bridge0.obl.xz) and [Bridge1](native/Bridge1.obl.xz) obtain 26 from the original program. Both measure 692. The private bit here is $x_3$. The next contacts give 692 and 756 respectively. The client then reverses completely and the old continuation runs unchanged. Every old checked reading is verified again. Neither the single actor nor this restricted incidence family justifies assigning the independent-site lower bound to the inherited installation.

## 5 · How the native monitor and return work

The source generator [machine.py](machine.py) issues a fixed list of register pairs and one opcode per pair. The input is a live six-bit address in a profile, an actor and the bank. For a known dual basis axis $u$, the expression $T_u r+r=B(u,r)u$ extracts a bit on a known axis. Transport it to the common axis $E=1$ by at most two turns. For hitting axes $u,v$, $T_{u+v}u=v$. For distinct silent axes choose an intermediate that hits both. The inverse transports a scalar back. Let $F=16$. Multiplication on the scalar rails uses

$$T_{sE}(tF)+tF=stE,\qquad T_{E+F}(tE)=tF.$$

The address decoder forms all equality flags by prefix products. Each binary split needs one product per prefix except one obtained by XOR from the total. The count is 57 products, as proved in Blueprint 13. Compute $q(a)$ from the live basis bits and include it in the flag. The actual profile language permits singular turns. This guard restricts the monitored candidate to the stated positive menu, and makes a nonpositive requested actor an inactive opportunity.

**Gate a full actor.** With $k=B(a,E)$, prepare $P=a+kF+F$. For an enabled scalar $s$, issue

$$g=T_{kF}(sE)+T_P(sE)+T_{E+F}(sE)=s a.$$

The first two copies of $sE$ cancel, $B(P,E)=1$ and the last term is $sF$. The actual site instruction is $T_g r_i$. All sites have an opportunity. At most one is effective in the promised scan.

**Capture before restoration.** The monitor XORs its four projections of the before value into the ten rails according to fixed columns $(2^k,\alpha_i2^k)$ for $0\le k<4$. It repeats on the actual changed slot. All probes and transient copies are uncomputed while their source is still available. Then the site receives the inverse turn. By linearity the accumulated contribution is exactly $C_i(T_g r_i+r_i)$. No request bit, actor, schedule label or anticipated answer is substituted for a measured difference. The protected placement is a declared wiring condition. The site is restored before the next service, and the receipt survives in its own ten slots.

**Decode and ask again.** Test $Y_0\ne0$ and $\alpha_iY_0=Y_1$ for each $i$. On valid input the flags $p_i$ are all zero or a singleton. The live circuit maps unused words to inactive flags. The atlas distinguishes malformed words explicitly. At this cut the original request and actor are excluded from the decoder's sources. Let $f_b$ be the axis paired to the private coordinate $x_b$. The actual restored site is the actor in

$$T_{r_i}(p_i f_b)+p_i f_b=p_i x_b(r_i)r_i.$$

Sum and read coordinate $b$ again. Its square is itself. Recover $K$ by the flags, store the returned bit $u$, and compute $K\mathbin{\oplus}u$ on the low address bit. The primary fixture uses $b=1$. The follow block reads this next reference and the installed actor. Address zero stays inactive. A scheduled opportunity can also miss. This is a specific feedback policy, with no assertion that the geometry chose it.

|Fixture|First changed site|Receipt|Reply|Next address|Second receipt|
|---|---:|---:|---:|---:|---:|
|Twin0|26|789|0|26|789|
|Twin1|26|789|1|27|837|
|Unissued|26|789|1|27|No block|
|Bypass|None|0|0|0|0|
|Wrong|27|837|0|27|837|
|Shadow|None on real bank|789|1|27|837|
|Wide|7|437|1|6|0, silent|
|Off, Silent, Singular|None|0|0|0|0|

**What protection means.** Bypass disables the actual pulse. Wrong exchanges the addressed pulses at 26 and 27 while leaving the monitor fixed. Both preserve the terminal site bank. The honest monitor diagnoses their different transitions. Shadow moves the pulse and the observation to a copy. All public fields then agree with Twin1, even though the real first site never changed. A separate diagnostic observes the real and copied slots. Any putative verifier seeing only the equal presentation and equal remaining inputs must agree on the two runs, by substitution through its operations. No public receipt proves its own origin. Trust requires actual attachment to both versions, exclusive write custody, one specified window, a clean starting record and a separately trusted association with the invocation. An untrusted program can violate each of these. The examples implement the path and the failure under replacement. They add no anti-tamper primitive.


## 6 · Beyond one site

![Four moments recover equal projected changes at distinct sites](visual/moments.svg)

Let $y_i$ be the XOR of the projected differences observed at site $i$ in the chosen window. At most $t$ distinct sites with nonzero $y_i$ can be recovered exactly from $M_j=\sum_i\alpha_i^j y_i$ for $0\le j<2t$. The difference of two legal assignments has at most $2t$ nonzero entries. The first as many equations as entries form an invertible Vandermonde system. [Moments.lean](lean/Moments.lean) uses an equivalent elimination proof under explicit field-action laws. After selecting a label $\alpha$, take $M_{j+1}+\alpha M_j$. This removes its term and multiplies every other weight by an invertible nonzero difference. Recover the removed weight from $M_0$ at the end. [The general Rust decoder](moments/moments.rs) computes the actual support size from a Hankel rank, solves for the locator, evaluates it at the installed labels, solves for weights and verifies the moments. It also handles a complete period.

**A native two-site processor.** The [additional circuits](extra.py) drive two separate live addressed scans into the same 22 bits. No observation between the scans selects an instruction. Write $a,b,c,d$ for the four moments. Compute in $K$

$$D=ac+b^2,\qquad P=bc+ad,\qquad Q=c^2+bd.$$

For two distinct active positions $i,j$ with respective nonzero weights $u,v$, direct expansion gives $D=uv(i+j)^2$, $P=D(i+j)$ and $Q=Dij$. Here labels stand for their field elements. The roots of $Dz^2+Pz+Q$ are exactly those two sites. The weight at either root $z$ is

$$a+(D/P)(b+za).$$

For example at $i$, $b+ia=(i+j)v$ and the formula leaves $u$. The result works when $a=0$. For $D=0$ on the promise, test $a\ne0$ and $za=b$ instead. The weight is $a$. The inverse wire uses $P^{62}$ with zero mapped to zero. The zero branch thus requires no exception. The fixed circuit returns 63 flags and 63 four-bit payloads and clears its decoder workspace. It is specified on the promised inputs. General malformed-input validation belongs to the separate Rust decoder.

[Dual](native/Dual.obl.xz) and [Swap](native/Swap.obl.xz) recover the same weighted support in both orders. [EqualY](native/EqualY.obl.xz) has weights 5 and 5 at 26 and 27. Its moments are $(0,5,5,19)$. [Singleton](native/Singleton.obl.xz) and [Cancel](native/Cancel.obl.xz) exercise the two degenerate branches. The independent register checker executes the **35,479 actual decoder instructions** on all $1+63\cdot15+\binom{63}{2}15^2=440371$ promised inputs. It checks all outputs, unchanged inputs, zero work, and the exclusion of actors, addresses and site data at this cut.

**Sharp scope of the two-site result.** Nineteen bits suffice for an unconstrained index of these assignments. The four moments have binary rank 22. Even under the two-site promise, no binary linear projection of that particular result can shorten it. The exhaustive certificate in [the moment appendix](moments/README.md) realizes all $2^{22}$ possible differences by vectors supported on at most four sites. Each splits into two legal inputs. A nontrivial projection kernel therefore creates a collision. The best general two-site linear measurement bank is left open. For larger budgets the appendix gives an exact Frobenius-orbit rank formula, efficient packing, and optimal alternatives on projected inputs at budgets 29 and above.

**Irretrievable losses.** [Repeat](native/Repeat.obl.xz) starts at byte `0x01`. The positive actor `0x11` takes it to `0x10`. Repeating that actor restores `0x01`. Using `0x13` instead produces `0x03`. Each path has two genuine hits at the same site with projected differences 1 and 1. All moments vanish, even in the second path where the full state changed. A receipt of the net projected differences cannot count visits or establish order. Distinct-site overflow also matters. At budget one, weights 1 and 2 at sites 1 and 2 give the same first two moments as weight 3 at site 3. To require detection of these histories, protect separate windows or retain an additional occurrence-sensitive observation.

## 7 · What has been closed

The live reference, receipt, private observation, conditional target and reversal are executable with the old words. The narrow resource results are exact for their declared observation models. In particular a reduction in receipt size obtained by retaining both local versions must be charged to the measurement interface.

The missing scheduling transition is now exhibited by identical native prefixes with different legal continuations. More decoding, more moments and more retained history cannot change the pending instructions. A physical installation may supply the missing causal connection. Its availability and activation would be part of that installation's specification.

