# Multiscale Geometry and Learning · XI

**Every eight-port grade triple fits the same contact layout.** Load A, B and C independently. The data reside in 24 wheels. The strongest design operates on the actor and target alone, leaving every bit of the third register untouched. A second design trades temporary access to one spectator bit for fewer physical components. Neither needs a blank register or an orbit index.

[Offline interactive atlas](atlas.html) · [Two-register theorem](PAIR.md) · [Borrowing theorem](THEOREM.md) · [Build and limits](BUILD.md) · [Plate](Plate.pdf) · [Matrix STEP](mechanism/Matrix.step) · [Wheel STEP](mechanism/Wheel.step) · [Complete ZIP](Obelisk-Scale-XI.zip) · [Evidence](SOURCE.md) · [Handoff](HANDOFF.md)

## Two complete implementations

| Per three-turn lap | Strict pair | Reversible borrowing |
|---|---:|---:|
| Data wheels | 24 | 24 |
| Rods | 180 | 48 |
| Crank revolutions | 27 | 54 |
| Maximum wheel advances | 42 | 72 |
| Third register during one turn | Untouched | One bit borrowed |
| Starts verified on reconstructed geometry | 16,777,216 | 16,777,216 |

**Strict pair.** The actor's first occupied coordinate selects a corresponding target wheel through the physical stops. Two identical banks of contacts change and restore the coordinates around seven serial opportunities to turn that wheel. Alternation makes the quantity that must be added independent of the pivot's current value in the changed coordinates. No erased bit or stored pivot address is needed. See [PAIR.md](PAIR.md), [Pair STEP](mechanism/Pair.step) and [DualRead STEP](mechanism/DualRead.step).

## Borrowing identity

Let u act on v. Take any spare bit b, including a bit already holding meaningful data. Repeat these two actions twice.

1. Add the comparison B(u,v) into b modulo two.
2. Add u into v if the **current** b is one.

The invariant B(u,v+u)=B(u,v) guarantees that the second comparison cancels the first. The two conditional writes together have exactly the required effect v←v+B(u,v)u. Both original values of b work. The converse and minimality in this two-operation grammar are in THEOREM.md. The min/max contacts that blocked evolution in IX now select an **angular** change, and that change moves the next read cam.

![Exact results for stored bits, contact travel, internal information loss and marked orientation](Plate.png)

## What changed physically

In the borrowing design the same 48-rod plate stack and 24 crosses cover all 16,777,216 starts. One shaft turns through 54 strokes per lap. Its 54:1 program drum determines the allowed pairs of contacts. Only the actual read surfaces decide which pins engage. Geometry recovered from Matrix.step reproduces the grade law at all 50,331,648 turn boundaries in the exhaustive discrete test. Nine challenge triples detect all 240 modeled single omissions at logical ports.

The old and new machines can be separated with two starts. The same q=101 record gives period 16 on (1,2,8) and 8 on (1,2,1). No changes to installed contacts are required. For (65,2,1) the grades take 16 laps, while marked wheel orientations take 32. For (1,1,0) all three grades stay fixed. Some marks reverse on the borrowing design while the pair-only design stays still.

![One wheel and the sliding drive crank](XI.png)

**Unbuilt mechanism.** This is a local, reversible computation in a specified contact model. The 513-solid pair head, 289-solid borrowing matrix, dual read detail and eleven-solid wheel module are separate assemblies. Bearings, frame, counterbalances, fitted linkages, power distribution, guarding and qualification under load remain engineering work. The model uses a direction, positive shaft coupling, holding friction, spring bias and tolerances. Its Boolean action is physically fixed in the contact geometry. No claim of self-power, timing-independent operation at arbitrary speed or a physically demonstrated device is made.

## Reproduce

Open atlas.html locally. Edit the decimal grade fields, click Load, step by stroke or turn, change the fault selector and inspect the two return times. The atlas computes from the recovered contacts, with a separate scalar reference. For full verification extract the archive and enter Obelisk-Scale-XI. Use versions in SOURCE.md with Cargo, Lean and g++ on PATH.

~~~sh
sha256sum --check --quiet SHA256SUMS
python -m pip install -r requirements.txt
sh replay.sh
~~~

CHECK_BROWSER=1 adds Playwright and Chromium tests. CHROMIUM overrides /usr/bin/chromium. CHECK_CAD=0 skips CAD regeneration, keeping the archived STEP and DXF audit. REPLAY_PARENT chooses a writable working parent. The printed temporary directory is preserved. The Rust interpreter and locked dependency sources are bundled. The optional STEP illustration uses `python mesh.py body.json` followed by `blender -b -P render.py -- body.json`. Regenerate the distribution from the repository with `python package.py` and cached Cargo sources. See BUILD.md for the scope of the synthetic bench intake.
