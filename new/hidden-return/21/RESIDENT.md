# 21.5 · Select once and use the same parent

![Forward ledger on the E installation](atlas/03.png)

Take the [two actual stocks](data/install.json), E the eight coordinate masks, U the masks $14,13,11,7,16,32,64,128$. Write $P,U,V,X,R,T$ for the **roles** of grades $27,91,58,7,134,226$ on either stock. The letter U as a role always means grade 91. Keep both remaining roles. The [mount scripts](install.py) use respectively 13 and 10 positive changes and leave bases. These are upper bounds. Retain one new child $Y=PU=C$ from a hit. No absolute sign is required.

**Selector theorem.** For 63 leave the roles in place. For 94 perform
$$
             V\gets VU,\qquad P\gets PV,\qquad U\gets UV
$$
using current values. These are three hits. With original symbols on the right, the resulting triple is $(CU_{\!B}^{-1},U_{\!B},VU)$ where $U_{\!B}=V$ is the original grade-58 parent. Indeed $VU=-UV$, $P(VU)=-PUV$ and $U(VU)=V$. The product of the first two is exactly $C$.

Three is sharp for this in-place ordered pair, with the original eight roles and child available. Both destinations must change. With only two changes, the first would have to finish one destination immediately. Both changes require actor grade $91+58=97$, absent initially. One more hit of the spare by the new right parent would give an exact swap of the right parents. That optional fourth change is unnecessary.

<!-- page -->

## 21.6 · The fixed body and the read

Call the selected first and second slots $F,K$. Do the following on **the same addresses** in both cases.

1. Write $F\gets FK$. Hit $X$ by $F$. Undo the first write.
2. Offer $K$ to $Y$, rotate $K$ by $R,T$, offer $K$ again and undo the rotation.
3. Undo any entrance selector. The next call starts with the original parent bank.

This uses no independent choice of a second operand for the scan. The occupied slot is a mathematical variable threaded through all updates. Only the first parent is temporarily replaced by the product. The service actor is always $C$. The service grade follows $7,71,7$ and the signed target finishes at $-X$.

**Order theorem.** Let $A=63,B=94$. For one of each, $B(63,94)=1$. The first scan hits the original right parent and the second hits its rotated version. Thus
$$
 Y_{AB}=C U V R T=-P V R T,\qquad Y_{BA}=+P V R T.
$$
Both have grade 69. The single bit of $(PVRT)^{-1}Y$ is one for $AB$ and zero for $BA$. No initial signs enter this answer. The read uses the restored operands at the cut. It does not need a stored copy of $C$. Changing signs or replacing slots *during* the operation is outside this proof.

A participant who can address the current first parent and the spare after selection can instead ask their binary comparison. It is zero on $(27,58)$ and one on $(122,97)$. With one call of each this single reached bit determines order. It requires actual access at that time, together with retention or immediate use. The relative terminal construction pays for a different observation contract.

<!-- page -->

## 21.7 · What is minimal at the terminal cut?

![Two equal service paths with different witness signs](atlas/04.png)

**Relation theorem.** For current grades $g_1,\ldots,g_n$ of rank $r$, let $K$ be the kernel of their column matrix. With arbitrary sign choices and only grade-zero product signs, the entire terminal observable is the vector of $n-r$ relation parities, with known ordering constants. Indeed every product reduces by commuting and cancelling to a fixed constant times the parity on its odd-use subset. This subset lies in $K$. Conversely every relation is read by multiplying that subset in order. Even adaptive reads give no more. Rephasing the basis by a linear character therefore escapes every such test.

On our returned parent bank with Y present, the grade rank is eight. The only nonempty relation is $P,V,R,T,Y$, masks 307 on E and 279 on U in zero-based slot order. Each of its five members must occur oddly somewhere in a successful terminal test. Eight independent slots with the same terminal grades for both orders admit no relation. Nine are sharp at full rank for this demand. The lower bound excludes a readable label, a retained prehistory, absolute sign access or an arrangement that writes order into the terminal grades.

A sign change on one of the five members mimics the other order. A change on any other member is invisible, including an isolated change of $X$. This is why one clean order bit does not suffice for a repairable machine.

<!-- page -->

## 21.8 · Reselection and the exact source obstruction

Let $S$ denote the three-turn selector. Let $F$ denote the fixed three-step service and $H$ the fixed six-step scan. Use $S_0=1,S_1=S$ and write lists in issue order. The sealed call is
$$
                       S_i\,F\,H\,S_i^{-1}.
$$
A richer issuer can run
$$
                  S_i\,F\,S_i^{-1}\,S_j\,H\,S_j^{-1}.
$$
If $i=j$ the middle cancels. Otherwise this is a positive-stock reselection with actual signed inverses permitted. All original parents are restored. The service target has seen exactly $C$ independently of $i$. The witness depends only on $j$. Consequently the two service orders behind the same tap list give **identical complete signed banks at every call boundary**, including the extra children constructed later. Even a reverse service on the correct current registers chosen according to the tap returns the bank. It need not retrace the actual path.

**No-go theorem.** Suppose the interface exposes those cuts and responses to subsequent common controls, including lawful inverse queries there. It supplies neither a trusted internal event nor the actual issue list. No controller with any amount of memory can decide whether the service really used the tap order. For a current-state interface equal states allow exactly the same next controls and results. Induction gives equal transcripts for every adaptive strategy. The required answers on the two runs differ. The same proof applies to a reader fed the signed actor $C$ on every call, with no witness.

For equal per-call durations use the [separate implementation](experiment.py). The short service is $F$. The long one forms $C$, writes $CV^{-1}$ and then $C$, uses $C$ on $X$ and reverses the three writes. Pad the short one with two hit–undo pairs. Both then take seven issued operations followed by six scan operations. This controls total counts and duration per block. A view of the individual comparisons or movements is stronger.

<!-- page -->

## 21.9 · What would establish binding?

Under the two-order promise on each track, retain the first reached service bit and compare with the terminal order answer. In the separate implementation compare the actual first parent against 91, yielding one for 27 and zero for 122. At the first scan boundary the same test on $Y$ gives the tap bit. The resident implementation can use the first-parent versus spare comparison in 21.6 with reversed polarity. One extra binary answer is sufficient, and necessary over terminal cuts by the collision. This assumes the observed operand is the one consumed next. If arbitrary changes are possible after the test, the sufficiency claim ends there.

More generally the exact requirement on a transcript is that all admitted runs over it agree on the desired fact. Sealed continuity of the selected right parent through both contacts is a sufficient implementation invariant. The richer issuer violates it. A terminal reconstruction of a valid issued list settles no stronger question. A second indistinguishable copy can even realize the *entire* displayed mathematical list while the designated source remains still. Joint replacement of the observed operands preserves every comparison, signed product and resulting value. Inspection of a comparison profile cannot recover the missing identity.

An independent obstruction concerns physical phase. Keep the same signed word calculation. The formal lifts of an action can differ by a central sign with identical conjugations. Two devices can implement the identical algebraic read and all those actions, while one has no recombination port, or while their unobserved reference paths have opposite orientations. Primitive answers do not fix that additional experiment. There is no derivation here of a physical interferometer, a trusted feed or an event scheduler.

Thus the single selected-slot program is constructive for issued signed expressions and conditional for continuing source-bound service. Unconditional source binding fails even on this finite fixture. One need not appeal to unknown physics for the failure of the boundary transcript. The explicit middle reselection already proves it.
