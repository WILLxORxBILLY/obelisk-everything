# 22 · Can a service prove its own order?

**Hidden return** · Source continuity after [Report 21](../21/REPORT-21.md) · 63 then 94, or 94 then 63?

![The same positive stock, with the two required witness displacements.](atlas/01.png)

**Main result.** Split the common operation into two factors on its actual target. Let that target itself act on two witnesses. In the specified bank, eight effective writes and terminal comparisons suffice to force which factor was selected, where it acted and which live version each witness received. No intermediate answer, command list, initial sign or prescribed internal sequence is needed. The order test survives even when every edge of the tetrahedron is available.

**Exact limit.** The budget is a hypothesis. With unrestricted work even a finite reversible observer tracking every move cannot certify the first selection by its final state. On the square two twelve-write histories agree on the signed bank and every address multiplicity despite opposite service routes. The original unsplit implementation fails even with separate counts at both calls.

<!-- page -->

## 22.1 · What is being authenticated?

There are three questions.

1. Did the final target have the stipulated effect?
2. In every admitted run with this evidence, did the same live value pass through selection, service and acquisition?
3. Did a particular material bearer do it?

The second is a universal statement about histories. To refute it, exhibit two histories with the same evidence and different answers. To prove it, constrain every history in the fibre of the terminal observation. Reconstructing one compatible word would miss this quantifier. The third requires a way to distinguish bearers. Section 22.16 gives a countermodel.

Our evidence is obtained at a single terminal cut. The mathematical state has continuing labelled positions. A positive hit consumes the current value in the addressed actor position and changes one destination. Other positions persist. There is no silent replacement in that semantics. We allow arbitrary ordering, repetitions and misses within the declared menu. Only effective writes are counted. A miss preserves the whole bank and has no record here. Exposing attempts, adding timing or permitting other writes changes the experiment.

The installation is an input condition. We give actual turn lists from the two previous stocks. There is no claim that an unknown installation authenticates itself. Confinement to the menu, a terminal occasion, the budget if used and access to released values must all be justified by an application. In particular there is no primitive scheduler in this argument.

**Reading route.** [Construction and proof](ROUTE.md) · [Sharp resources](BOUND.md) · [Unrestricted histories and clocks](UNBOUNDED.md) · [Audit](AUDIT.md) · [Evidence ledger](LEDGER.md).

<!-- page -->

## 22.2 · A stronger failure of the old service

On the [old mount](../21/RESIDENT.md) use the roles $P,U,V,X,R,T$ of grades $27,91,58,7,134,226$. Initialize the additional child at $Y=PU$. Write lists in execution order. Each arrow multiplies the destination on the right by the current actor upon a hit. A bar denotes an authorized signed inverse.

* $S$ sends $U$ into $V$, then $V$ into $P$ and $U$. Let $B_s=S^{-1}$.
* $F$ sends $U$ into $P$, then $P$ into $X$, then undoes the first write.
* $H$ sends $U$ into $Y$, rotates $U$ by $R,T$, offers $U$ again to $Y$ and undoes the rotations.

Compare the following **two consecutive blocks** in each row.

| Run | First block | Second block | Service | Scan |
|---|---|---|---|---|
| I | $S B_s F H$ | $S F H B_s$ | 63, 94 | 63, 94 |
| II | $S F B_s H$ | $F S H B_s$ | 94, 63 | 63, 94 |

The selected triple becomes $(VC,V,VU)$ with $C=PU$ and $(VC)V=C$. Thus both versions of $F$ use exactly $C$ and preserve their parent bank. The two scans in corresponding blocks have identical inputs. Each block has the same signed address multiset, fifteen offers and fourteen hits in both runs. Expanding each inverse hit into three positives preserves this equality. The full signed cuts agree. Common adaptive continuations agree by induction. The [control](pricing.py) varies every initial sign on both stocks.

The remedy below changes how $X$ receives the service. A separate scan of an interchangeable parent cannot solve this collision.
