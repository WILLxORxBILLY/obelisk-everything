# 21 · The order witness

[Report, 18 pages](Report-21.pdf) · [Start in Markdown](REPORT-21.md) · [Offline 3D atlas](atlas/index.html) · [36-second walkthrough](atlas/Flight-21.mp4) · [Six plates](atlas/Atlas-21.pdf) · [Proof ledger](LEDGER.md) · [Previous report](../20/README.md)

![The exchange matrix on the actual ten-bank inventory](atlas/01.png)

A bank selector can act on the same occupied right operand as the order witness. Both lists move the service through grades 7, 71 and 7. The five-operand scalar is negative for 63 first, positive for 94 first. A three-turn reselection can defeat the reported association. The experiment separates a signed calculation, a continuing resident implementation and a physically authenticated event.

## Suggested experiments

1. Download [index.html](atlas/index.html) and open it locally. Rotate the actual tessellation, isolate the selected edge and reverse the second product line. The matrix stays on aligned lines for comparison. Click the 63 / 94 replay to enter the mounted experiment. The 3D camera has arrow-key controls and the matrix is keyboard accessible. A projected line and hub renderer is used when WebGL is absent.
2. In **Live replay** set the slider to zero, press Play and follow both directions. Switch E to U, or resident selection to a reversed provider. The latter is a separate program with 22 operations per direction. The resident program uses 24. The seam diagnostics consult the full trace. [Mount paths](data/install.json) · [Selector](resident.py) · [Proof](RESIDENT.md)
3. In **Signed paths**, repeat the word and then compare with actual inverse use. The graph uses canonical shift signs, the resident table uses the mounted ones. [Algebra](TRANSFER.md) · [Exact states](data/experiment.json)
4. In **Readout faults**, flip Y at nine slots. Then locate the same flip with the thirteen-slot decoder. The two fault controls are independent. Change the stock and tap order. Try a reversed provider to see the residual obstruction. [Code proof](RECOVERY.md) · [All cases](data/repair.json)
5. In **512 starts**, select any entrance and view all three numerical fields through two services. The bars report closure over arbitrary words. [Joint proof](JOINT.md) · [Data](data/joint.json). The final tab contains the preceding offline atlas.

## CAD and motion

[STEP assembly](cad/Stock.step) · [GLB](cad/Stock.glb) · [Bill of materials](cad/parts.csv) · [Dimensions](cad/frame.json) · [Perspective-free studio view](atlas/assembly.png) · [Second view](atlas/orthographic.png) · [Geometry log](checks/cad.log). The graph is a Schlegel projection. Ten hubs have radius 11 mm. The bore radius is 1.3 mm, with floor 8.75 mm from each center. Thirty 1.1 mm radius rods end 9 mm from the hub centers. There are six long, twelve intermediate and twelve short rods. These are drawing dimensions and computational clearance tests. They do not specify assembly order, fastening or working tolerances.

The [CAD generator](model.py) uses CadQuery 2.7.0 and cadquery-ocp 7.8.1.1.post1. Open CASCADE can emit different STEP style reference orderings. The verifier checks solids, geometry and the shipped normalized files. The mesh coordinates are in mm and GLB uses metres and a changed up axis. Blender 4.3.2 exports the actual mesh with four studio lights. The offline atlas embeds Three.js 0.160.0 with its [MIT notice](vendor/three.LICENSE). No remote resources are required. The motion study captures the camera, controls and exact live paths with [this renderer](film.py) and [scene](motion.js). Playback time is illustrative.

## Replay

From a new extraction of `Obelisk-21.zip` enter `Obelisk-21`. Use a fresh absolute scratch path outside the extraction.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 21
CARGO_NET_OFFLINE=true sh replay.sh "$PWD/../../fresh-21"
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Script](replay.sh) · [Core log](checks/core.log) · [Browser tests](checks/browser.py) · [Geometry test](checks/geometry.py) · [Portable packaging](../checks/package21.py). The script rebuilds the pinned historical compiler and Lean modules, reruns Report 20's coherent, shift and stock controls on a copy, recomputes 21, recertifies the small example with the documented missing-import exception, checks native reversal cases, regenerates CAD in scratch, checks the GLB triangle by triangle, rebuilds both PDFs and the HTML, exercises three viewports, renders seven movie keyframes and decodes all 864 archived frames. Regenerate the full studio renders and film separately if desired, from this directory.

~~~sh
blender -b -t 3 -P render.py -- "$PWD/../../fresh-21/studio"
python3 film.py "$PWD/../../fresh-21"
~~~

Use the [20 environment](../20/README.md) with [Python requirements](../requirements.txt), [SymPy](../16/requirements.txt), Pillow 13.0.0, the CAD versions above and FFmpeg 7.1.5. The archive includes the historical project inputs. System tools, fonts, locked Cargo dependency cache and Python packages are environment dependencies. Renderer versions and the Lean library path in raw diagnostics can affect byte equality. The raw Anchor certification exits 2 on a missing import. [The retained script](checks/cert.sh) checks 36 declarations after removing only that import. See the [ledger](LEDGER.md) for limitations and the [study index](../README.md) for earlier reports.
