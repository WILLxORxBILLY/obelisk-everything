# Mixed populations and persistent contacts · plates 203–211

Open [Frontier.html](Frontier.html) offline. Rotate either three-dimensional display by dragging. The numbered PNGs show the default settings. The two projections preserve linear combinations before recentering, with the two boosted clouds separately centered at their projected means. Use the full coordinates for distances and contacts. Physical prices appear on 204. The normalized crossing on the other panels is 47/50.

| Plate | Data and interpretation |
| --- | --- |
| [203](203.png) | [184](../charts/README.md) gives the six coordinate charts. Axis duplication across centers is removed before projection. |
| [204](204.png) | [155](../../advance25/global/README.md) gives the global interval. W and D lines are realized prices. Their crossing gives the left limit of the transition bracket. |
| [205](205.png) | [184 ledger](../charts/ledger.csv) records every quadtree leaf. Outside leaves are strictly in the omitted band. Some accepted boxes also extend beyond the required domain. Very fine cells merge on screen. |
| [206](206.png) | [185](../adverse/README.md) reweights both slots by one common density. The two labels illustrate the change of law. |
| [207](207.png) | [186A ledger](../spin/mesh.csv) supplies the cells and downward margins. Each bar spans one horizontal interval. Color varies monotonically with log margin. |
| [208](208.png) | [183](../trace/README.md) and [186](../spin/README.md) give angular lower bounds. The gold curve uses the simplified .98 coefficient. A thin teal stroke overlays the nearly coincident full angular function. |
| [209](209.png) | [186A](../spin/Angular.md) supplies the derivative payment. The graph sets ℓ to zero and measures terms in millionths. |
| [210](210.png) | [187](../native/README.md) relates projective signs to native comparisons. Rows consume two consecutive bits starting at the least significant bit. |
| [211](211.png) | [188](../lorentz/README.md) supplies the contact geometry. The plotted family boosts the standard frames along their first coordinate. The two uniform costs use separate populations. |

## Independent numerical controls

[boost.py](boost.py) recomputes both normalized prices for every slider setting by integer arithmetic in a quadratic field. Put $p=s_i s_j$. The invariant spatial dot minus p is 1 on the diagonal, −1 on edges and −3 on all other entries of these standard frames. The balanced cost above $.14p^2$ is respectively $4(1+p)$, zero and $4[1-p]_+$. The [resulting table](boost.csv) stores the rational and radical coefficients separately. The browser instead uses the boosted spatial vectors directly. Agreement after rounding on 142 costs checks the plotted formulas. Only the cited proofs establish the continuous bounds.

Run `sh verify.sh` here. The script rebuilds in a temporary directory, compares HTML and table bytes, exercises the offline controls and checks image hashes. Recorded with Chromium 156.0.8078.79 on Debian 13 and Playwright 1.62.0. Pixel hashes require matching browser and fonts. See [render.log](render.log) and [images.sha256](images.sha256). The proofs and their independent replays live in the corresponding report directories.
