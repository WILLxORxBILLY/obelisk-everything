# Slice 01 — mobile presentation of the recovered BLM viewer

2026-10-31. Base: `app/Obelisk BLM.html` decoded from the public deployment
(sha256 `cbb861cb5208c77e3f9b3db9e7e148fa1f683384ddbe09e2babb961ae0cb7b28`, byte-identical to
`app/deployed-bundle.html` and to a live fetch of https://oblsk3d.vercel.app/ at slice start).

Nothing about the model changed. Coordinates, A, windows, L2, L3, gap, ι, Shapley attribution
and the coupling operator are untouched; desktop readings are bit-identical before and after.

## What was actually broken

1. **No viewport meta.** At 390×844 the layout viewport was 980 px wide: horizontal scroll,
   panel 306×1341 in an 844 px window, 3D stage 980×2120. The phone experience was unusable
   in the first frame, before any interaction.
2. **Axis labels left the viewport.** At 390 px the 1.5-radius pole ring projected off-screen:
   `global 0°` at x 483 (right edge 530), `local 180°` at x −40, `input 270°` at x −100..
   −47. Three of the four axis labels were never visible on a phone.
3. **Canvas one box behind.** The element's own ResizeObserver reports a stale box on the
   frame a layout class changes, so after opening the sheet the stage was 464 px tall while
   the renderer stayed at 804 px.
4. **Spectrum blank on open.** The `#spec` canvas has no box while the sheet is shut, so it
   was drawn at 0×0 and stayed 0×0 after expanding.

## Changes (all in `app/Obelisk BLM.html`)

- `meta viewport` with `viewport-fit=cover`.
- `@media (max-width: 760px)`: panel becomes a bottom sheet (default state **stated in CSS**,
  not applied after load, so the renderer sizes to the real box on first observation); stage
  band is `calc(100dvh - 40px)` collapsed and `55dvh` open; `body.sheet-open` drives the open
  state; `#spec` keeps its inline height, unchanged.
- `#sheet` toggle button in the panel header, desktop-hidden, `aria-expanded` maintained.
- `refitStage()` — explicit `setSize` + framing after a sheet toggle, on `setTimeout`
  (rAF is throttled when the page is not compositing and would leave the canvas stale).
- `fit()` now pulls the camera back on narrow aspects so the 1.5-radius ring fits, but only
  while the user has not orbited/zoomed (`controls` `start` sets `userMoved`).
- `tickLabels()` clamps label x into the viewport, so a label can never render off-edge.

## Verification (this machine, 2026-10-31)

```
$ python3 -m http.server 8090 --bind 127.0.0.1     # app/
```

| viewport | stage | panel | doc scroll | canvas3d |
|---|---|---|---|---|
| 1280×577 desktop | 1280×577 | 306×579, no toggle | 1280×577 | fills stage |
| 768×1024 tablet | 768×1024 | 306×1026, no toggle | 768×1024 | fills stage |
| 390×844 closed | 390×804 | 390×40 strip | 390×844, no h-scroll | 390×804 |
| 390×844 open | 390×464 | 390×371 at y 473 | 390×844 | 390×464 |

- Canvas matches the stage box in every state and through open→close→open.
- Labels: 11 shown at W1, **0 clipped** at 390 px in both states (was 3 clipped).
- Readings identical at 390 px and 1280 px: W1 gap 0.506, ι 68.1%, L2 0.30. W6: gap 1.749,
  ι 89.9%, ρ(M) 1.348, Δg −0.235, L3 −0.916, V −0.916.
- Cube picking on a phone: click at stage centre → `Cube [7, 0, 7] · height 0.00–0.25,
  material (0–0.25) · Direction 135°: between output and local, nearer local`.
- Layer toggle (lattice off) applied; labels still present after a composited frame.
- No page errors; spectrum drew at 366×220 CSS / 732×440 device after opening.
- Screenshots reviewed: `phone closed`, `phone open`, `desktop`.

Environment note: this harness does not composite while idle — `requestAnimationFrame` fired
**once in 1.5 s** until a screenshot forced a frame. That starves the label loop and the
render loop in headless reads; it is a harness artefact, not an app defect, and is why the
sheet refit uses `setTimeout` and why label checks take a screenshot first.

## Found, not fixed (needs a decision)

- The element's own chrome lives in `three-d-stage`'s shadow DOM: a "Drag to orbit · scroll to
  zoom · right-drag to pan" hint and two download buttons. On a phone the hint is wrong
  (no scroll wheel, no right-drag) and sits behind the download buttons. No `part` hooks are
  exposed, so fixing it means either editing `app/assets/d16c486c…js` or injecting a
  stylesheet into the shadow root from the page. Not done unilaterally.
- Tablet widths (761–1000 px) still get the desktop 306 px panel overlaying the 3D view.
  Usable, but the breakpoint is a choice, not a finding.
- The demo's national A ("all people are treated equal", 12 windows) and the research
  packet's bounded Minneapolis scenario (different local A, M00–M09) are still two separate
  objects. Nothing has been merged; the reconciliation is Will's call.

## Not done

No GitLab remote, no Vercel project link, no push, no deploy. Neither `glab` nor `vercel` is
installed on this machine and no GitLab credentials are present. All work is local.
