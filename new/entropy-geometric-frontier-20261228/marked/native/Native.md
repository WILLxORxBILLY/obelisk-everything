# Native transport and the price of preserving contacts

[Marked geometry §§4–5](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f9c9f4c9660e6f4a0f8070bf0912248d160d4856/new/joint-acquisition-frontier/Marked-Geometry.md) · [Blueprint contract](https://github.com/WILLxORxBILLY/obelisk-everything/blob/88882ddb0a47443ea5cd85fbff47a9c43714c1f9/new/blueprint-quadratic/ACCESS.md) · [Actual generator](https://github.com/WILLxORxBILLY/obelisk-everything/blob/88882ddb0a47443ea5cd85fbff47a9c43714c1f9/new/blueprint-quadratic/rack.py) · [Native trials](rack.log) · [Exhaustive arithmetic](physical.log)

## The comparison that changes and the answer that survives

Use the Blueprint aggregate coordinates, least significant bit first. Take the public chart pairing $B$ and $D=B^{-1}$ there. The mounted frame is either the bit axes E or U obtained by replacing its first four axes with $14,13,11,7$. Both are orthonormal for the binary dot product. This property implies $\sum_v v (v\cdot X)=X$. The whole turn mechanism uses the chart pairing, including the auxiliary pairing when present.

Write $b=B\oplus J$, where $J$ is symplectic on the auxiliary chart. The two independent signal preparations are $x=(DX,F_1X)$ and $y=(DY,F_2Y)$. For each role $i$, isometry from the initialized chart requires $F_i^t J F_i=\Delta=B+D^t B D$. Embed residents with zero auxiliary part. Hence $b(v,x)=v\cdot X$ and $b(v,y)=v\cdot Y$. At a protected site, issue $f=T_v y$, $m=T_x f$, $h=T_v m$. These are precisely the three forward profile actions in Blueprint's pass3. Define

$$
 a=v\cdot X,\quad c=v\cdot Y,\quad t=b(x,y),\quad
 \epsilon=t+B(DX,DY)=X^t F_1^t J F_2 Y.
$$

Then $f=y+cv$, the middle hit is $t+ac$, and the terminal hit is $c+at+ac$. The identity $a^2=a$ is used here. Compared with original base-only signals the three hit differences are $(0,\epsilon,a\epsilon)$. Thus a single changed cross-comparison changes every middle hit, independently of the frame. Because the final displacement $h+m$ lies along $v$, the sum of these displacements has zero auxiliary part and base value

$$
 R=Y+tX+Q,\qquad Q=\sum_v v(v\cdot X)(v\cdot Y).
$$

The actual correction uses $t$ from those same signals. It recovers exactly $Q$. A lifted reader $z=(DZ,F_3 Z)$ therefore gives $b(z,Q)=Z\cdot Q$. Reissuing $Q$ on the right works by $Q(X,Q(X,Y))=Q(X,Y)$ and $Q(X,X)=X$ in the orthonormal frame. This proves agreement of the specified scalar, reuse and diagonal for all inputs. The previous formula for the hit differences proves the exact limit of that agreement. Substituting just the base pairing in the correction gives error $\epsilon X$ and scalar error $\epsilon (Z\cdot X)$. For $(X,Y,Z)=(1,4,3)$, rank-six shared auxiliaries give E/U answers $(0,1)$ and the mixed correction gives $(1,0)$.

The inverse lane uses $v,x,v$ in reverse order. It restores the entire signal. The pending transport inverse must still be issued on the retained lifted profile. Applying the inverse to $(DX,0)$ instead of $(DX,FX)$ fails on 60 of 64 rank-six inputs. The four successes are exactly $\ker F$ since the lift is invertible. Nothing here measures a probability or identifies an attempted silent site.

## Exact width versus altered histories

For $n$ input bits, let $k=\operatorname{rank}\Delta$ and let $e$ be the auxiliary dimension **of the common comparison chart**. Consider two role-specific linear isometric lifts with the fixed projections $D$. Each $F_i$ has rank at least $k$. By the rank inequality for a product through an $e$-space,

$$
 r=\operatorname{rank}(F_1^t J F_2)\ge \max(0,2k-e).
$$

Exactly $(2^n-2^{n-r})2^{n-1}$ ordered input pairs differ on the middle hit. Indeed the left radical contributes none and each remaining $X$ gives a nonzero linear functional on $Y$. The bound is sharp for every even $e\ge k$. Factor $\Delta$ on its nondegenerate quotient into $k/2$ hyperbolic pairs. Use the first $k/2$ and last $k/2$ pairs of $J$ for the two quotient embeddings, matching the overlap pair by pair. Then the cross-rank equals the dimension of their overlap. The marked graph-extension theorem supplies the two full automorphisms. At rank six one can simply relocate the two auxiliary pairs in the published 13-turn word, fixing all unused directions.

| Rank-six auxiliary dimension | Total chart | Minimum cross-rank | Fewest changed input pairs out of 4,096 | Verification |
|---:|---:|---:|---:|---|
| 4 | 10 | 4 | 1,920 | Native and all-pairs arithmetic |
| 6 | 12 | 2 | 1,536 | All-pairs arithmetic |
| 8 | 14 | 0 | 0 | Native and all-pairs arithmetic |

For one identical lift on both signals the cross-form is always $\Delta$, regardless of spare directions. The eight-coordinate solution needs distinct right-side wiring. It preserves the original hit sequence for these lanes. The extra transport turns, enlarged profiles and any record of them remain different. The width does not count simultaneous registers, reversible scratch, physical fanout or history logs. A refusal rule sensitive to the middle hit sees a difference precisely on the corresponding changed pairs. The standard mounted service has no such extra refusal rule. Reading every original comparison against arbitrary base actors is a different contract from inspecting every augmented profile and transport action.

## What ran

[Compact source generator](emit.py) emits [Lift](Lift.obl) and [Direct](Direct.obl). In Lift the extended first six basis outputs are $96,80,136,308,522,521$, carrying the four high bits from $F$ with columns $1,1,2,4,8,8$. Direct uses both four-turn words. Every chart axis reads the residuals of all basis images and inverses. A damaged inverse for rank six and an omitted turn for rank eight are observable by the complete panel, invisible to axis zero alone. The compact files also pulse and restore the E/U arithmetic fixtures, execute the two probe triples and inverse lanes, and check corrected and mixed scalar readouts. They are algebraic checks on declared profiles.

[Full rack trial](rack_probe.py) extracts three digest-checked files from Blueprint in scratch. It adds a call to close pending transports before the source's return checks. A subclass implements each Dwire with the prescribed word using braid and first-slot read, since dynamically produced readings require this register route. It expands the mounted model by actual auxiliary axes when needed and checks equality on all axes. It reverses the pending transports after use. The two pilots, capture, source return, inverse lanes, status, product correction and drift controls stay in the peer generator. The split option assigns the right role to the second input and the reissued product. The reader contracts a base answer, and the diagonal uses a signal against itself. Actor synthesis by independent XOR trees costs 28 binary combinations for the shared rank-six word and 12 for either rank-eight word. The split fixture constructs both rank-six lists separately. These counts exclude payloads, chart installation and host execution.

| Native job | Original rank 6 turns | Lifted 6, shared or split | Original rank 8 turns | Either direct 8 |
|---|---:|---:|---:|---:|
| Pilot setup | 84 | 240 | 128 | 192 |
| Scalar read | 48 | 126 | 80 | 104 |
| Reuse and diagonal | 120 | 224 | 176 | 208 |

The increment is twice the word length per transport. There are $n$ pilot transports, three per read and four per reuse job. The baseline uses comparison and indexed selection. These turn counts alone imply no saving in total implementation cost.

Each of the four configurations runs 70 native jobs with 70 isolated judgment inversions. The log compares predicted contact traces from the two generators with transport steps removed. The native packet is checked against the expected status and scalar. Hit strings in the log are calculated from the model by the generator. They are additional **audit** data outside the released packet. The shared rank-six version changes 35 of 70 such traces. All four configurations agree with the baseline packets on this panel. Skipped, shadow-only or late capture fails. Crossed, duplicate, absent-middle and absent-terminal routes fail their setup probes. Equal-valued substitution of both source and pickup passes. After nominal setup the switched first route on U still admits an incorrect one at $(3,1,2)$ in six and $(1,1,2)$ in eight. Stability and protected association remain assumptions. Each file creates its own model. Repeated headers provide no external authentication.

The masks $X\in\{1,31,63\},Y=u=2^n-1,Z\in\{51,1,15,60\}$ are newly issued requests under that same ingress contract. Both frames give $Q=X$ as every resident has odd weight. At rank six and $X=1$, the original and lifted middle-hit words in resident order are 011111 and 100000 on E, 100011 and 011100 on U. The split chart keeps the original words. The four scalar replies are 1,1,1,0 in all cases. No sampling, frequency interpretation, externally authenticated actuator or real-valued signed state is added by this test.

## Replay

Run `bash verify.sh` for deterministic regeneration comparison and exhaustive arithmetic. `python3 -I emit.py --build` rewrites the two compact files. [Independent arithmetic](physical.py) checks the 1,024 extended inputs and both 256-input words, all two-input products in both frames, all inverse lanes, the three width controls, and basis readers. The four-dimensional shared auxiliary changes 5,888 terminal hits per frame across 24,576 lanes.

Run `bash verify.sh --full` inside the repository with the study's pinned interpreter at `$WORKDIR/verified`, its Lean tree and Lean 4.36.0. It additionally compares [native results](native.log), [rack results](rack.log) and [independent judgments](independent.log). The compact files have 32 judgments, each inverted in isolation. The archived certifier exits 2 on its missing StandardComplexity import. A temporary copy removes only that unused import and Lean checks all printed judgments with the recorded axiom audit. Those finite certificates do not formalize the general rank argument, the rack harness or the full source-to-runtime correspondence. The pinned independent evaluator covers the two compact files. The dynamically generated rack jobs use the native evaluator and direct mathematical controls.
