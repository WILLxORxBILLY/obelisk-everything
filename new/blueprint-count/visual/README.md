# 27 · Reading the signed counting explorer

[Offline explorer](index.html) · [Static plate](count.svg) · [Independent recurrence](engine.js) · [Rebuild](build.py) · [Checks](replay.py) · [Result](audit.log)

## Grouped calculation

The browser orders positive actors first, negative actors second and each class by increasing remaining count. Zero counts disappear. A bucket of $m$ actors of common count $r$ has a legal last payment exactly when the initial comparison XOR the parity of $L-r$ is one. The $L-r$ other payments are precisely those that move the last actor's comparison. Delete any one of the $m$ copies of the size $r$ in this partition. Every choice gives the same grouped predecessor, since moving the reduced size past a size $r$ introduces $r(r-1)$ crossings, always even.

Let $s$ be the parity of the counts after the bucket. For the last actor of that bucket, $s$ decides whether to exchange the even and odd predecessor counts. For an actor one position earlier the extra crossing count is $r$, and so on. Thus an even $r$ gives either zero or $m$ exchanges. An odd $r$ gives $\lfloor m/2\rfloor + s(m\bmod 2)$ exchanges. Multiply the two predecessor counts by the corresponding numbers of kept and exchanged branches. Add the results for all legal buckets. Finally an odd number of crossed pairs with both counts odd exchanges the two answers on restoring the original label order. The empty word gives one even history.

Select **Mixed 180** to see the actual chart. Its aligned order is C, A, D, B. Only C and B can finish. The respective contributions of 68 and 112 histories give 102 even and 78 odd. Click **Remove B** to see its predecessor. The **Sign exchange** example changes masks and has 6 even and 8 odd words in original order. **No history** fails despite two available starts, since no label can be last.

## Independent native evidence

[AcquireE](../native/native/AcquireE.obl) and [AcquireU](../native/native/AcquireU.obl) use actual profile comparisons on the commissioned axes to obtain a 32-row formal branch panel. Actor 1 probes initial target $X$ or $X+A_0$ as needed. Contributions below, at, and above that actor are represented by $A_0,A_1,A_2$ with parities $k\oplus c\oplus s,c,s$. Here $k$ is the predecessor length parity, $c$ its own multiplicity parity and $s$ the parity above it. Because the complete chart crosses every distinct pair, comparison returns $p\oplus k\oplus c$ where $p$ is its initial comparison. The independently supplied quota test $a$ masks this hit. Write $Y=a(p\oplus k\oplus c)$ and $R=Ys$. Comparison of the larger contributions supplies $s$ directly. These are local cases before any prefix reachability filter.

On predecessor counts $(u,v)$ the signed channels contribute $((Y\oplus R)u+Rv,(Y\oplus R)v+Ru)$. The [Core records](../native/evidence/core.json) show that hit alone collides and both room and larger parity are needed among those two probes. Admission alone gives two closed classes but misses the sign. Adding the larger parity recovers the three actions denial, identity and exchange. Core applies its compiled composition to all 1,024 pairs. Products with the identity feed [Branch](../native/native/Branch.obl), whose returned formulas generate [Rust](../native/generated/branch.rs) and the arithmetic verifier. [Add](../native/native/Add.obl) derives sum and carry. A search of affine forms plus one product on the returned truth bits reduces the full adder to four XORs and one product.

[CountE](../native/native/CountE.obl) and [CountU](../native/native/CountU.obl) compute all three integers by binary arithmetic at each of 144 histograms for each of 16 targets. The target family adds all subsets of the four calibrated axes to the original target. It gives every mask exactly once because the four-axis comparison matrix squares to the identity in the binary field. The original target is first, fibre 0, with mask 5. Other targets are profile probes, with no physical write or extra occupied resident implied. The programs receive the fixed box and circuit wiring, with no supplied counts feeding the arithmetic. Widths use the unrestricted multinomial upper bound, at most 15 bits. The circuits check that no final carry was discarded. The last two judgments check agreement and reject its inverse on the four installed regression rows. An independent first-letter recursion checks every returned triple.

| Native row | Quotas | Even | Odd | Total |
|---|---|---:|---:|---:|
| 0 | 2,2,2,2 | 28 | 16 | 44 |
| 1 | 3,2,1,2 | 0 | 0 | 0 |
| 2 | 3,3,2,2 | 102 | 78 | 180 |
| 3 | 3,2,2,2 | 68 | 44 | 112 |

Native output names use count followed by the row, x and a channel 0, 1 or 2. Bits appear in increasing significance. The [output dictionary](../native/evidence/outputs.json) also gives the three wire lists for every histogram. The [numeric data](../native/evidence/counts.json) give mask, four quotas, even, odd and total. Native grids include 408 predecessor edges and 13,763 vector XOR plus 7,984 vector product gates per roster for arithmetic and checks on 16 rows. The independent bounded verifier materializes the grid. The browser's grouped recurrence recomputes the answers, then checks the numerical data. Its numbers are exact on this box because even the unrestricted multinomial is below 32,768.

## Replay

Run the two suites separately from this directory. Set OBL and FINITE to the verified historical interpreter and Core binaries for the native suite. The visual suite uses Node and Python only unless the browser option is requested. Adding that option checks offline interactions, SVG bounds and eight viewport widths using Python Playwright and Chromium.

~~~sh
python3 -B ../native/replay.py
python3 -B replay.py --browser | diff - audit.log
~~~

[Native run log](../native/run.log) · [Inverted judgments](../native/evidence/native.json)
