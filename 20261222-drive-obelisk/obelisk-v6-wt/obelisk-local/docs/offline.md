# Offline title search and cone data

`offline_data` supplies data and numerical results for the six original Python files that used network access, graphics helpers or report editing. It does no file or network I/O. It accepts JSON only. The original code is available through `research_search` and `research_read`. 

| View | Original v6 files | Offline calculation |
|---|---|---|
| `titles` | `engine/seam/find.py` | Filter the 27 title queries by literal substring of key or title. Optionally match them to supplied titles. |
| `cone45_boundary_term` | `cell05.py`, `cell06.py` | Recompute integer counts and plotted remainders for three cones or a supplied slope. |
| `cone_angle_map` | `cell11.py`, `cell12.py` | Compare the square lattice predictions and 13 fits. Return the largest error reported in the notebook. |
| `lattice_dependence` | `cell16.py`, incorporating the figure from `cell15.py` | Compare the square and hexagonal lattice predictions, 18 fits and corrected interpretation of the peaks. |

The notebook cells are under `research/cone-lattice-deficit/original-cells/`. The tool omits graphics rendering, helper loading, publishing and live arXiv metadata. Use the [example](../examples/offline_data.json) for the two-lattice view.

## Match titles

```json
{"view":"titles","query":"commutator","catalog":["Modular commutators in conformal field theory"]}
```

Supply your own `titles` array of 1–100 targets to replace the 27 original queries. In that case matches identify each target by index. The optional `catalog` is an array of up to 200 title strings. The tool returns zero-based matching indices after normalizing whitespace and case. Original search titles are research leads. They do not establish publication details.

## Count a cone

```json
{"view":"cone45_boundary_term","lattice":"hexagonal","alpha":"3/4","height":20000,"start":200,"step":25,"limit":4}
```

Alpha is the squared tangent of the half-angle. Supply a positive rational up to 16, using at most four digits per part, or the string `"pi/3"` for the numerical control. Omitting alpha gives the original three curves for 1, 2 and π/3. The default lattice is square.

At each integer height z the tool counts lattice sites with squared radius at most αz². The square lattice uses x²+y² and hexagonal layers use x²+xy+y². The implementation counts one sector, restores rotations and reflections, and counts boundary sites only once. Counts include the apex. Rational cutoffs use integer division. The π/3 control uses floating point.

`counts` and `normalized_remainder` line up with `heights`. The remainder subtracts πα(T³/3 + T²/2) divided by the lattice cell area, then divides by T^(3/2). The proposed limiting value is −κ. The fit uses every integer height from floor(height/10) through height. This differs from the stride of 250 in the independent `recheck.py`. Changing `step`, `start` or `limit` affects the requested samples only.

## Compare lattice predictions

For a new grid supply `slopes` with 1–512 squared slopes in the same format as alpha. Optionally set `height` to recompute fits at each slope on the requested page. Reduce `limit` or the height if the joint work budget is exceeded. [Try the custom example](../examples/offline_grid.json).

Without slopes the maps use the notebook's 3,430 rational slopes from 15 to 80 degrees. The denominator and the squarefree part of the numerator are both at most 40. Points with zero predicted deficit are included in the output and can be omitted when plotting. `normalized` is κ divided by α^(1/4) and by that lattice's calibration. The measurement tables contain fits regenerated over T = 2,000 through 20,000 and stored for quick paging. Repeat any individual fit with the count view. The hexagonal table includes the π/3 control, which the original chart omitted.

The model predicts the first peak at 45 degrees for square layers and approximately 40.9 degrees for hexagonal layers in the stated units. This is a numerical comparison and a candidate asymptotic law. The underlying research leaves the general proof open.

All three cone views accept `limit` from 1 to 160. To continue, repeat the call with `cursor` set to the returned `next_cursor` until that field is null.
