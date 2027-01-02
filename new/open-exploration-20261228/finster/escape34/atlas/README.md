# 268–270 · Spectral certificates, compression and the seventeen-site law

Open [Population.html](Population.html) locally. Select a plate and move its slider. Drag the last plate, or focus the figure and use the arrow keys. The two charts stack at narrow widths. The HTML includes all data and uses no external resources.

## [268 · The cubic certificate](268.png)

[Report 229](../hinge/README.md) uses three moments of one angular law while allowing the radius to depend on direction. The slider moves the determinant loss $d=|v|^2+S-1-\sqrt{\det Y}$ through the 288 midpoints of sixteenth-width bins on $[0,18]$. The horizontal coordinate is $B=\sqrt3|v|$, vertical $S=\tau(Z^2)$ in the Clifford expansion of the probe. The full partition is a box relaxation. A displayed cell does not imply the existence of a matrix at every point of that box.

The left colors vary from orange to teal with increasing certified excess. White outlines the box with the least floor on the selected slice. The right chart ranks all 54 boxes by their floors minus $.94$ on a logarithmic vertical axis, with the intersected boxes marked below. Each displayed floor is the leaf constant $p_{15}$ after subtracting the $10^{-5}$ safety allowance, for **exact** spherical moments. The weaker global price bound $.9401$ applies under the angular errors of 229 with all analytic tails. [Source tree](../hinge/turn.json).

## [269 · When the compression bound improves](269.png)

[Report 230](../spectrum/README.md) uses three coarse and two fine complex coordinates at a singleton–triple spectral break. Each complex coordinate contributes two real coordinates. The matrix diagram encodes the relative resolution of the corresponding rotations, with proportionality constants suppressed. The signs show one admissible order.

The vertical axis on the right is the decimal log of [117](../../partners/reduce/README.md)'s K error bound divided by the new bound for an active law. For $N=10^k$ it equals
$$
 k/28-\log_{10}(4\cdot10^{20}/2080).
$$
Integer exponentiation brackets the root strictly between 483 and 484. Neither bound is a lower estimate on the true approximation cost. The vertical marker follows the chosen exponent.

## [270 · One insertion and 289 ordered terms](270.png)

[Report 231](../insert/README.md) supplies 23 values of a for a family of seventeen actual sites and their [directed price calculations](../insert/costs.csv). The three angular latitudes are $1,r,-z$. Within each nonpolar latitude h the other four coordinates are $\pm\sqrt{1-h^2}\,e_j$. To draw them the renderer maps the four coordinate vectors to the vertices of a regular tetrahedron with entries $\pm1/2$ of positive sign product, and the latitude direction to $(.24,-.12,1.25)$. The result is rotated and projected to screen coordinates, centering and rescaling for the current view. Each node's area represents its mass. Solid lines join distinct nonopposite directions at a common latitude and dotted lines pair directions across latitudes. The displayed geometry is a projection. The weights, cosines and prices all use the original representation.

The matrix shows $p_i p_j C(X_i,X_j)$, brightening with square root of the ratio to the largest current term. Both orders and all diagonals count. The fixed external probe has squared radius $2.18630654$. Its cross price can be smaller than $.94$ despite a large iid price. The sign at the closest control is taken from the Arb-verified CSV. Display arithmetic is approximate and does not certify an inequality.

## Reproduction

Run [verify.sh](verify.sh) with Python 3, Playwright, Chromium and the release fonts. [build.py](build.py) verifies the hashes of both data inputs and the area of every slice. For all 23 controls it checks the one-dimensional moments, reconstructs the angles and compares the direct cross and iid prices with the archived numbers within $10^{-13}$. These are display checks. The exact proofs and independent readers belong to the respective reports. The [renderer](render.py) checks all slider positions at widths 1360 and 320 with the network disabled, tests both keyboard and pointer rotation, and regenerates the three plates. The shell driver compares the regenerated [data](data.json), HTML, images and transcript. Pixel identity depends on the rendering platform. The interface adapts the [preceding atlas](../../exterior33/atlas/README.md).
