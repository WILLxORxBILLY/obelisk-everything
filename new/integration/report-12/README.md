# Integration 12 · The extremal path

[Interactive atlas](index.html) · [Exact calculator](steps.py) · [Certificate log](certificates/replay.log) · [Report 11](../report-11/README.md)

**At eleven cases, five savings cost seventeen dimensions at equality.** One more case changes both the threshold and the winning shape. Write $p=\beta^2$ for squared worst-case bias. These are strict rational enclosures of algebraic numbers. Each interval is one unit wide in the last place.

| Cases | Lower limit on the fifth step | Upper limit | Dimension at contact | Immediately above |
|---:|---:|---:|---:|---:|
| 11 | 0.63426452908544087149165977681137 | 0.63426452908544087149165977681138 | 17 | 18 |
| 12 | 0.65584663704578987693804965208517 | 0.65584663704578987693804965208518 | 19 | 20 |

The winning reduced diagrams are five hubs in a path, with total degrees $3,3,3,3,3$ and $3,3,4,3,3$ respectively. [Chapter 02](02-five.md) gives the entire staircase and exact definitions including equality.

**Every saving count has a forced extremal path at minimum case count.** Fix $r\ge3$, $k\ge1$ and $n=(r-1)k+1$. At the best bias permitting $k$ savings every reduced internal tree is a path on $k$ degree-$r$ hubs, each saving one. One real semidefinite feasibility test of order $3k-2$ prices that step for $k\ge2$. The size is independent of $r$. This is a theorem about reduced diagrams. It does not imply uniqueness of the underlying unitaries.

**With extra cases the exceptions are localized.** For $1/2<p<1$, let $r=\lceil1/(1-p)\rceil$, $v=1/(1-p)-(r-1)$ and $j=n-(r-1)k$. The dimension is
$$
 2n-\sum_{k=1}^{\lfloor(n-1)/(r-1)\rfloor} A_k.
$$
Each indicator tests whether saving $k$ is possible. In the uniform region of [Chapter 03](03-path.md) every summand is one. A remaining test either passes by pairing or admits the following exact reduction. Remove at most $j-1$ exceptional hubs, incident to at most $10(j-1)$ ordinary neighbors counted with multiplicity. What remains consists of paths and trees of at most fifteen hubs. [Chapter 05](05-all.md) specifies the allowed trees and the necessary and sufficient joint test. It uses $O(j)$ integer parameters, at most $O(j^2)$ continuous parameters and one PSD constraint of order at most $4k-2$ for each choice. Which choices win for general $j>1$ remains open. The formula still permits nonconvex search over local relations. At $0<p\le1/2$ the dimension is $2\lceil n/2\rceil$. At $p=1$ it is $2n$.

## Contract and route through the proof

[One hidden case and one bit](../report-09/05-toggle.md) are loaded once. Command rows are independent over the binary field. Any word is permitted. Each letter uses a fixed unitary, and one terminal binary read must work for every word, case and initial bit. The converse includes arbitrary mixed preparations and noncommuting commands. All persistent dimensions count, including flags. There is no history at the decoder, intervening read or refresh.

Following the [Obelisk algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba4/algorithm-20261223/ALGORITHM.md), identify the relative sign forced by all continuations, impose a single read across all cases, and vary only the relations that the charged dimensions permit. To rule out a branch, preserve each newly exposed demand on the cut. To establish attainability, restore every deleted coordinate and check the same read on all words. The Fourier variable, dual weights and Gram witnesses are calculation tools. None is an additional device input.

~~~text
09 · all words → 10 · forest and private compression → 11 · degree bands
                          ↓                                 ↓
              12.01 · relations and common Gram test ────────┤
                   ├─ 12.02 · primal and dual contacts      │
                   └─ 12.04 · forbidden branches and short paths
                                     ↓                      │
                  Fourier construction → 12.03 · path theorem
                                                ↓           ↓
                                   12.05 · residue and joint test
~~~

1. [Normalize one dependency per hub and certify contact](01-cones.md).
2. [Prove both fifth steps and exclude the rival shapes](02-five.md).
3. [Build one contraction on the line and force the finite geometry](03-path.md).
4. [Prove the matrix inequalities uniformly over unbounded degrees](04-certificates.md).
5. [Control the exceptional hubs and recover charged implementations](05-all.md).

## What can be replayed

From this directory, with dependencies as in the archive and B pointing to the pinned engine, run

~~~sh
python3 -B steps.py 11 63/100
python3 -B steps.py 12 65585/100000
python3 -B steps.py 11 16/25 --save 5
bash local.sh --render
bash verify.sh
~~~

The examples return 17, 20 and False. Use rational squared biases. The calculator implements the shortcuts, emits the single path test at minimum count and retains the [Report 11](../report-11/bands.py) exact general fallback for other unresolved inputs. The new general reduction in Chapter 05 is a written theorem. Exact real solving can be expensive. The --quick option skips the general expensive fallback in the new large steps and can report that further testing is required. The full replay runs Reports 01–11 before local checks. Add --render to regenerate the eight plates and audit the interactive controls. The [receipt](certificates/replay.log) concatenates the earlier suite and this local run in the same clean staging tree.

* **Proof certificates.** [Contact equations](five.py), [outward-rounded verification](contact.py) and [rival exclusions](reject.py) use the [eleven](certificates/eleven-contact.json) and [twelve](certificates/twelve-contact.json) coordinates and the [fifth-step receipt](certificates/five.log). [Integration with explicit residual bounds](wave.py), [degree three](three.py), [short paths](short.py) and [fork duals](fork.py) produce the [geometry receipt](certificates/geometry.log). Certificate files in this directory tree suffice without a numerical optimizer.
* **Formal and language controls.** [Lean](Extremal.lean) verifies fifteen supporting lemmas. [Eleven](Path11.obl) and [twelve](Path12.obl) exercise one hundred native judgments with [individual reversals](native12.py). The [finite receipt](certificates/finite.log) includes the engine hash, which can vary with the build path. These checks cover finite and arithmetic parts. The analytic theorem is a written proof with computer-checked inequalities.
* **Independent checks.** [Reconstructed readouts](device.py) test 143,360 signed cases at numerical tolerance $10^{-12}$. [The audit](audit.py) compares 27,688 rational prices, checks 429 path diagrams and numerically reconstructs Fourier blocks. Neither floating-point check decides a threshold.
* **Atlas.** [Source](atlas.js) · [build](build.py) · [render checks](render.py) · [11 cases](figures/01-price.png) · [11 device](figures/02-device.png) · [12 cases](figures/03-price.png) · [12 device](figures/04-device.png) · [path](figures/05-path.png) · [two branches](figures/06-path.png) · [Fourier tests](figures/07-wave.png) · [mobile](figures/08-price.png). The exact contact selector is symbolic. Plotted matrix entries and Fourier samples are rounded.
