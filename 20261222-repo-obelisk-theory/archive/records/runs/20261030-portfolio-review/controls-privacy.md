# Controls, privacy, source access and deployment (tracker #109)

Head session, 2026-10-30. Version reviewed: the SHA-256 pins in `PINNED-VERSION.sha256` (rechecked at the end: unchanged). Served from a copy in this run's ignored `work/` folder on a local static server (`python -m http.server`, 127.0.0.1); built-in browser at desktop width and at 375 × 812 (mobile emulation). Nothing in `.arkenos/` was changed; nothing published.

## Checked and correct

- **ZIP = folder.** All 10 files in `obelisk-portfolio.zip` are byte-identical to the folder; `manifest.json` sizes and SHA-256 match all 9 listed files.
- **data.js = data.json** (parsed objects equal). The page loads data only from `data.js` (a script tag), so it works from `file://` and from any static host; `data.json` is used only by the optional arkenOS bridge and the download link.
- **No network beyond its own files.** Network log: only `index.html`, `base.css`, `portfolio.css`, `data.js`, `portfolio.js` requested; the portable edition makes no request at all. No analytics, fonts, CDNs or third-party scripts (only `http://www.w3.org/2000/svg` as an SVG namespace string). No console errors.
- **Source pins.** All nine cited sources' SHA-256 values match the files at `e03099a` exactly.
- **Experiments controls.** All 24 combinations (timed/route × one/five windows × six noise levels) display exactly the value in the table and in `records/runs/20261025-ident-test-v4/RESULTS.md` lines 18–25; the 1.9 % uncertainty note (275 / 14,400; 99 % interval 1.63–2.22 %) appears only at its own cell.
- **Theory sliders.** Geometry matches the package: departure is horizontal distance beyond the surface (`package/src/obelisk/geometry.py` lines 8, 63–64); radius 1 − h + d and distance from A √(r² + (1 − h)²) are right for the 45° cone; at h 0.90, d 0.80 it shows 0.900 / 0.906 / "No".
- **Proof switcher.** Three buttons, `aria-pressed` updates; statement, assumptions, meaning, code and source change together.
- **Tabs.** Click, Left/Right (wrapping), Home, End, fragment links and `hashchange` all work; an unknown fragment falls back to Overview. Without JavaScript a `<noscript>` style shows every panel and hides the tab bar, as the README says.
- **Mobile 375 px.** No page-level horizontal scroll on any tab; tabs wrap to two rows with 48 px tall targets.
- **Privacy scan** of all 12 files: no e-mail address, key, token, local path (`/Users/...`), account name of Will's, private source (`theory/sources/`, Will's words page, notes vault), Hermes or arkenOS run path. The only identity string is the copyright line in `MIT.txt` (see L1).

## Findings, ranked

### M1 (medium). Chart and figure labels are unreadable on a phone
The experiments chart is an SVG with `viewBox="0 0 650 330"` drawn at 297 px wide on a 375 px screen, so its 12-unit labels render at about **5.5 px** (axis numbers, "Chance error · 66.7%", axis titles). The theory figure (`viewBox 0 0 640 320`, 273 px wide, 14-unit labels) renders labels at about **6 px**. Evidence: measured with `getBoundingClientRect` at 375 × 812; screenshots in this session.
**Fix:** below 600 px, either raise the SVG font sizes in `portfolio.css` (`@media (max-width:600px){#error-chart text{font-size:26px}}` and similar for the theory figure), or switch the chart to a narrower `viewBox` (e.g. `0 0 360 260`) with fewer x labels; keep the data table as the readable fallback.

### M2 (medium). Deploying "only the files in this folder" publishes the internal README and manifest
`README.md` says to deploy everything in the folder, and the ZIP holds the same 10 files. That would put `README.md` (internal guidance: "Public upload and any new hosting account or charges require Will's separate approval", the suggested résumé wording, "Tailor personal contribution claims…") and `manifest.json` at public URLs. They are not linked from the page but are fetchable by name.
**Fix:** deploy only `index.html, base.css, portfolio.css, portfolio.js, data.js, data.json, evidence-notes.txt, MIT.txt`; keep `README.md` and `manifest.json` out of the deployable bundle (or in a separate "notes" ZIP), and say so in the README.

### L1 (low). Copyright holder is a handle, not a person
`MIT.txt`: "Copyright (c) 2026 canonicledaddy and contributors" (copied from the repository's licence). On a résumé page a recruiter sees a handle as the rights holder.
**Fix:** Will's call: his name (and "contributors"), or leave as is deliberately.

### L2 (low). In the portable edition, "MIT notice" is a top-level `data:` link without `download`
In `obelisk-portfolio-portable.html` both "MIT notice" links are `href="data:text/plain;base64,…"` with no `download` attribute. Chrome and Edge block top-level navigation to `data:` URLs, so the click does nothing there (known browser behaviour; not clicked here because the link was off-canvas in the test pane). The other two downloads carry `download` and are fine.
**Fix:** add `download="MIT.txt"` to both links in the portable build.

### L3 (low). The horizontally scrolling data table is not keyboard-reachable
At 375 px the identification table (`#ident-table`, 350 px) overflows its `div.table-wrap` (297 px, `overflow-x:auto`), which has no `tabindex`, role or label, so keyboard users cannot scroll it.
**Fix:** `<div class="table-wrap" tabindex="0" role="region" aria-label="Identification results table">`.

### L4 (low). Unknown fragment leaves a stale hash
`#nonsense` shows Overview but the address bar keeps `#nonsense` (`showTab(..., updateHash=false)` on `hashchange`).
**Fix:** in the `hashchange` handler, call `showTab(name, false, !names.includes(name))`.

### L5 (low). Buttons default to `type="submit"`
All tab, proof and "go" buttons have no `type`, so they are submit buttons. Harmless today (no form), fragile if the page is embedded in a form.
**Fix:** add `type="button"`.

### L6 (low). "0 %" for the timed rows at noise 0.001
The record gives 0.000 % (rounded); the table and chart show "0". Fine as rounding, but "0" reads as "never".
**Fix:** show "< 0.001" or "0.000" for those two cells, as the record does.

### L7 (low). The ZIP has no top-level folder
Unzipping drops 10 files into the current folder.
**Fix:** zip the folder (`obelisk-portfolio/…`) rather than its contents.

## Not tested
A real public host (none exists; nothing published); Safari and Firefox (only the built-in Chromium pane); screen-reader output beyond the ARIA attributes read; print styles; dark mode (the page declares `color-scheme: light` only).
