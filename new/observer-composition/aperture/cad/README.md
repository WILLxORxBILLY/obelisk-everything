# A teaching model of the missing operation

[Three A3 plates](Guide.pdf) · [Studio view](studio.png) · [Exploded view](exploded.jpg) · [Analytic STEP assembly](Aperture.step) · [3D viewing model](Aperture.glb) · [Schedule](schedule.json)

![Two occupied slots and two gated orderings](studio.png)

### What to look for

**The E bank.** The top rail gives the eight original grades in their declared order. Each modelled key stands for a supplied input. The small numbers below these keys are slot indices, starting at zero.

**Transfer.** Read left to right. The paired disks in each column show the *same two slots* at successive moments, called slot 1 and slot 2 locally. Opening 100 by 64 gives 36. Two hits change the pair from (36, 64) through (100, 64) to (100, 36). The orange disk now occupies the other position. Its hit on 128 still returns 164. The final two columns undo the writes. The detour requires no additional occupied slot. The signed extension of this argument appears in [Report 44 §1](../../REPORT-44.md). The relief itself shows grades.

**Orders.** The two lower rows are separate possible scripts. A gold E key now means the fifth command, a required miss. It is distinct from the name of the original bank. Both scripts return to grade 128. Their signed products under the conditional fixed lifts of Report 44 are opposite at Γ = 0 and equal at Γ = 1. If the branch tags remain distinguishable in independent output sectors, neither sum nor difference can vanish for nonzero returns. The ring with the question mark marks the missing operation. Its physical dimensions carry no algebraic significance. The board has no functional electronics or optical elements and supplies no physical witness of use.

### Geometry and provenance

The CAD source [model.py](model.py) generates one nominal 304 × 204 × 18.85 mm classroom relief in millimetres, with an assembly schedule of 97 single-solid occurrences from 23 shape templates. The aggregate solid volume is 655,174.844 mm³. Names distinguish occurrences including repeated disks with identical geometry. Parameters govern plate dimensions, spacing and ring size. Changing the design requires checking the envelope and the nominal drawing annotations. Engineering dimensions are illustrative and do not specify a manufacturing fit.

The STEP file contains the solid shapes and colours. [studio.py](studio.py) uses their direct tessellations with 69 additional surface labels. These labels are graphical decals rather than extra solids. The GLB uses metres and Y up, the STEP file uses millimetres and Z up. For the exploded diagram add each GLB node's `extras.rise_mm` divided by 1,000 to its assembled Y coordinate. Offsets are 0, 26, 51, 74, 98 and 125 mm across the six labelled groups. Each sheet uses the same assembly. [sheets.py](sheets.py) derives simplified drawing contours from the tessellated projected envelopes. For exact details use STEP. Sheet 2 is nominally 1:1 when printed on A3 without scaling. Its check bar should measure 50 mm.

### Independent inspection and regeneration

Run the following from this folder. The last two commands need fresh, separate output directories that do not yet exist.

```bash
python3 -B verify.py
bash rebuild.sh /path/to/solids --solids-only
bash rebuild.sh /path/to/complete
```

* [verify.py](verify.py) needs Python 3 and the sibling study's [gate data](../../contact/gate.json). It checks the published STEP component IDs, the 166-node GLB with 78,396 triangles, translation mapping, projected words, three PDF pages and the two terminal results against the Report 44 table.
* The second command uses CadQuery 2.7.0 and cadquery-ocp 7.8.1.1.post1. Creation checks all solids, tests positive-volume collision candidates after bounding-box filtering and imports the exported STEP again. It checks validity, count, occupied envelope and individual volumes as a sorted multiset. The replay gave two candidate bounding-box overlaps, zero positive-volume intersections and an identical component schedule. STEP timestamps and styled-item order can vary.
* The full [driver](rebuild.sh) also uses Blender 4.3.2, ReportLab 4.4.9, pypdf 6.21.4, ImageMagick's convert and the Open Sans Bold/Regular and DejaVu Sans Mono/Serif fonts at the system paths in the scripts. It generates an additional GLB, a studio render, an exploded render and the sheets. Blender uses CPU Cycles and a bilateral compositor filter. The default is three rendering threads. Render bytes can depend on library and device versions. No network services are required when these tools are installed.
