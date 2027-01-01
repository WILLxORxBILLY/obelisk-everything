# Reading the experiments

## The shared carrier

The [offline atlas](atlas.html) combines 17 spatial presets, the trace experiment, filtered ranks, three scaling plots and the [previous six experiments](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9699806743afab2e52129fb721326f679bd5908f/new/paper-frontier/15/README.md#L1-L8). In the nine-label view, each rail is an original token and each section perpendicular to elapsed calls gives a placement. One label occupies the axis. Eight labels occupy the regular octagon. Select a number to isolate its trajectory. At a swap, two rails exchange slots. The graph on the right joins **labels**, not slots. Visit an edge twice and it disappears in the binary record.

Start at the last section in the nine-label chart. Every rail arrives at the slot where it started. Yet the 36 exchanges cover all unordered pairs and the two-subset sign is negative on every input. Switch to six labels and pair counts. The required graph has just two triangles. Three more edges appear twice each, returning the slots and making one continuous walk. At ten labels the two five-cliques each pay their own two-call deficit. The uniform star family in the browser includes every admissible size through 26. The exact plot and checked constructions run through 102.

In the seven-cycle view the two endpoint labels wind twice in opposite directions. The graph of odd crossings vanishes, but the sign need not. In the tree views choose a basis index to move the local square to a distant fork. These are different mechanisms. The [previous theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9699806743afab2e52129fb721326f679bd5908f/new/paper-frontier/15/Tree.md#L30-L84) computes tree costs by overlapping cone spaces, and its [circle calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9699806743afab2e52129fb721326f679bd5908f/new/paper-frontier/15/Prices.md#L40-L62) prices winding. Each trajectory is generated from actual slot calls. The cross-section graph is a sufficient sign record on closed tree words, not on arbitrary carriers.

## From calls to a CAD solid

The [STEP model](K9.step) contains nine separate swept solids. [Source](cad.py) · [GLB view](K9.glb). Coordinates are millimetres for drawing. No length, force or speed is inferred for an Obelisk installation. Let $a,b$ be the start and end slot positions of a label on a call. Center is zero, outer radius 28. With $0\le t\le1$, use
$$
 c(t)=a+(3t^2-2t^3)(b-a)
       +5\cdot16t^2(1-t)^2 J(b-a)/28 ,
$$
where $J$ rotates by a quarter turn and the axial coordinate is $16(j+t)$ on zero-based call $j$. Tangents agree at boundaries. Stationary sections are vertical. At each midpoint the opposite rails are separated by 10 mm. Parallel circular sections of radius 0.48 mm are translated along the quartic splines. Reimport checks validity and nine solids. A separate size check gives $9\pi(0.48)^2(36\cdot16)$ cubic millimetres, about 3,752.3.

The rails do not meet. Outside the middle half-call the moving pair's longitudinal separation is at least $28(1-2\cdot5/32)$ mm. Within that half it has lateral separation at least $10(3/4)^2$ mm. Other leaves are at least $28/\sqrt 2$ mm from the unperturbed spoke and displacement is at most five. These separations exceed the combined section diameters required for disjointness. Projection can still show an overlap. Rotate to distinguish that from an intersection.

Select CAD scale in the atlas to preserve the time-axis spacing. The initial picture and distributed [GLB](K9.glb) use a compressed time axis and illustrative tube radii for legibility. Use STEP for dimensions. The live GLB export uses the current display proportions. All static scene files represent data trajectories, not a certified mechanism or manufacturing tolerance.

## Reproduction and limits

The [build](bundle.py) embeds the data, Three.js renderer, controls, GLB exporter and previous atlas in one file. It can be opened offline. The live WebGL view supports orbit, zoom, isolation, step selection, projection presets, pair multiplicities and image, vector, model and CSV export. If WebGL is absent a software line projection preserves the data and camera interaction. The browser replay exercises the WebGL path.

The 55-call view shows 63 starting masks by their distinct guard columns. The seven vertical bits are current guards, and signs use the ordered-product gauge based at each row. A prefix sign alone is not a negative relation. In the final section all masks are home and the panel XOR is one. The rank plate uses independent loops, not prefixes of that single trajectory.

**Verification levels.** The general arguments and the synthesis proof are written mathematics. [Lean](Law.lean) checks the three base tours, the square obstruction with coincident frame endpoints, the seven panel outputs and the 128-column residual of the hard word. [Native replay](Witness.obl) checks specialized signed products and comparisons on E and on a separate formal four-slot chart. It does not acquire an observation from a scheduled source. The [certificate](Witness.cert.lean) removes the unused unavailable StandardComplexity import as in [prior replay](../replay.py) and uses its inherited comparison stand-in. The exhaustive group searches and the upper-rank audit are reproducible finite computations outside Lean.

The most important open problem is a matching bound on $B(d)$ above eight. The sharp uniform problem is settled here under independent normalized guarded calls. Hidden dependencies, central phases beyond binary signs, fixed quotas and restrictions on shared preparation each change the problem. No rule from the visual embedding, probability model or physical clock is used by the proofs.
