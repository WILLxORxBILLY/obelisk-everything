# Rebuild and independently inspect

The portable archive contains the original 11 proof release with this exhibit nested under it. Open exhibit/Obelisk.html directly for interactive use. For the pinned checkout use the commands below in new/correspondences/11. All mathematical calculations in the table builder use the Python standard library.

```sh
python3 -I replay.py
cd exhibit
python3 -IB tables.py --check
sha256sum -c SHA256SUMS
```

The first command uses the parent manifest. Its [optional full checks](../Replay.md) need Git objects, source PDFs and specific tools outside the bundle. The table check regenerates the 512 × 527 binary readings from the initial word and actor lists, the 526 raw edge menu, local repairs, all lag-three witnesses, relations, rack pools, native translation tests and exact counting controls. Run without --check to rewrite tables.json.

### Finite extension to T6

For each positive actor edge (a,b), put h(i) = B(a,xᵢ)B(b,xᵢ). Its lag-three eligibility at start i is h(i)h(i+3) with cyclic indexing. Summing this integer indicator over the exact edge list yields the chart in Plate 07. The released word has 10,780 eligible pairs of start and edge, with minimum 2 at start 89 and maximum 74 at start 57. Therefore every start has at least one witness. This is a finite census of one installed word. It does not assume a law of exposure, a new actor, or a controller that knows the phase. In the opposite summation order 432 edges have a nonempty set of starts. The browser check recomputes membership from binary readings. The archive verification below compares against a second bitset calculation.

```sh
python3 -IB census.py
npm ci --no-audit --no-fund
python3 -B build.py
python3 -B verify.py
python3 -B plates.py
```

The Node packages are locked. For an existing dependency installation, set NODE_PATH to the absolute node_modules directory. Playwright uses system Chromium on PATH in headless mode. It loads the HTML bytes with the browser offline. The verification sweeps five widths, 13 view states, numerical products, user controls and figure outputs. The PDF builder uses the generated viewer and Studio.png. Individual vector plates retain selectable text. The 3D renders are raster images. Save copies before rebuilding, since toolchain metadata can change output bytes.

### CAD and render pipeline

In a disposable working copy of exhibit with CadQuery, VTK and Blender available, run

```sh
MESH_FOLDER="$PWD/parts" python3 -B cad.py
python3 -B drawing.py
blender -b -t 3 --python-exit-code 1 -P studio.py -- "$PWD/parts"
blender -b Studio.blend --python-exit-code 1 -P exchange.py
```

The first script also works without MESH_FOLDER for CAD-only generation. It checks that both exported STEP files import as valid solids, reopens the STL, counts connected regions, and checks boundary edges, nonmanifold edges and Euler characteristic. The drawing uses Open CASCADE hidden-line removal on the fused STEP. Blender imports per-part tessellations, builds studio lighting and finishes, and renders a 1920 × 1600 still. The GLB exporter selects exactly 15 named parts, leaves out studio geometry, then verifies the names and reimports to measure its bounds.

The renderer and CAD frame have different purposes. The viewer provides a lightweight analytic reconstruction of the cylinders, collars and nodes. Use the STEP file for exact CAD surfaces. The static scene adds small rendering bevels. The portable viewer bundles Three.js under the included MIT licence. The dependency lock includes optional binaries for multiple platforms.
