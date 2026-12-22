"""Optional offline browser inspection; existing Playwright/Chrome, no installs.

Run with --output-directory outside the accepted package. The stdlib proof verifier
checks deterministic rendering without requiring a browser.
"""

from __future__ import annotations

import argparse
import hashlib
import importlib.metadata
import json
import sys
import time
from pathlib import Path
from typing import Any

from playwright.sync_api import sync_playwright

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--output-directory", type=Path, required=True)
args = parser.parse_args()
root = Path(__file__).resolve().parents[1]
out = args.output_directory
out.mkdir(parents=True, exist_ok=True)
result: dict[str, Any] = {
    "command": [sys.executable, *sys.argv],
    "playwright_version": importlib.metadata.version("playwright"),
    "started_unix": time.time(),
    "html_sha256": hashlib.sha256((root / "REPORT.html").read_bytes()).hexdigest(),
    "inspections": [],
}
with sync_playwright() as p:
    browser = p.chromium.launch(
        executable_path="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
        headless=True,
    )
    result["browser"] = browser.version
    page = browser.new_page(viewport={"width": 1440, "height": 1100}, device_scale_factor=1)
    errors: list[str] = []
    requests: list[str] = []
    page.on("pageerror", lambda error: errors.append(str(error)))
    page.on("request", lambda request: requests.append(request.url))
    page.goto((root / "REPORT.html").as_uri(), wait_until="load")

    def inspect_l3(viewport_name: str) -> None:
        figure = page.locator("figure").filter(
            has_text="Reference cross-section of the local 45° cone"
        )
        assert figure.count() == 1
        image_path = out / ("sealed-reference-" + viewport_name + ".png")
        figure.screenshot(path=str(image_path))
        result["inspections"].append(
            {
                "name": "sealed-reference",
                "viewport": viewport_name,
                "screenshot": str(image_path),
                "sha256": hashlib.sha256(image_path.read_bytes()).hexdigest(),
            }
        )
        for name, selector, required in [
            ("sealed-axes", "#model-m22", "qualitative–quantitative"),
            ("sealed-essay", "#model-m23", "corpus-warranted domain"),
            (
                "language-experiment",
                "[id$='-language-semantic-continuation']",
                "matched whole-source",
            ),
            (
                "sealed-contacts",
                "#surface-s12-new-semantic-anchors-and-exact-boundary-alternatives",
                "Σ∩W",
            ),
            (
                "sealed-membership",
                "#axiom-allowance-ql1-fixed-axiom-membership-after-preserving-essay-meaning",
                "Missing interpretation",
            ),
            (
                "l3-geometry",
                "#surface-s9-cylinder-confined-boundary-transport-and-flush-limit",
                "G(R)",
            ),
            (
                "l3-interior",
                "#surface-s10-interior-expressions-retained-distinctions-and-the-frontier-interface",
                "author effort",
            ),
            (
                "l3-composition",
                "#height-composition-h10-cylinder-geometry-finite-contacts-population-and-continuous-dynamics-together",
                "A_total",
            ),
            (
                "l3-reference",
                "#model-m20",
                "absence of interior dynamics is not an integration defect",
            ),
            (
                "governing-correction",
                "#model-m21",
                "We have no need to model the interior of the cone. It’s all theoretical an imaginary",
            ),
            (
                "finite-comparisons",
                "#surface-s11-finite-comparison-consistency-at-theoretical-scope",
                "acyclic",
            ),
            (
                "frontier-hypothesis",
                "#applications-a13-explicit-frontier-hypothesis-and-finite-comparison-limits",
                "comparison-coverage",
            ),
            (
                "shared-measure",
                "#coupling-c8-shared-finite-reference-measure-without-an-interior-subsystem",
                "reference",
            ),
            (
                "primitive-axes",
                "#model-m31",
                "passing clock does not move the point",
            ),
            (
                "connected-input",
                "#interfaces-i1-activation-input-cost-and-the-c3-example",
                "not a sign reversal",
            ),
            (
                "connected-centroids",
                "#interfaces-i4-centroid-family-and-distinct-instability-modes",
                "17/36",
            ),
        ]:
            heading = page.locator(selector)
            heading.evaluate("el => el.scrollIntoView({block: 'start', behavior: 'instant'})")
            text = heading.evaluate(
                "el => {let s=''; for(let n=el.nextElementSibling;n&&!/^H[23]$/.test(n.tagName);n=n.nextElementSibling)s+=' '+n.innerText;return s;}"
            )
            assert required in text, (selector, required)
            bounds = heading.bounding_box()
            assert bounds is not None and 0 <= bounds["y"] < 800
            path = out / (name + "-" + viewport_name + ".png")
            page.screenshot(path=str(path))
            result["inspections"].append(
                {
                    "name": name,
                    "viewport": viewport_name,
                    "selector": selector,
                    "screenshot": str(path),
                    "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                    "required_text": required,
                }
            )

        corrected = "The interior remains theoretical/imaginary reference geometry and is not a modeled subsystem"
        paragraph = page.locator("p").filter(has_text=corrected)
        assert paragraph.count() == 1
        assert (
            "Interior nonassignment is the settled source correction" not in paragraph.inner_text()
        )
        paragraph.evaluate("el => el.scrollIntoView({block: 'start', behavior: 'instant'})")
        path = out / ("a5-theoretical-interior-" + viewport_name + ".png")
        page.screenshot(path=str(path))
        result["inspections"].append(
            {
                "name": "a5-theoretical-interior",
                "viewport": viewport_name,
                "screenshot": str(path),
                "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                "visible_text": paragraph.inner_text(),
            }
        )

        for name, formula_text in [
            ("l3-volume-formula", "G(R)"),
            ("l3-profile-formula", "R(z,h,t)"),
            ("l3-channel-formula", "β_j′"),
        ]:
            formula = page.locator(".formula").filter(has_text=formula_text).first
            assert formula.count() == 1
            formula.evaluate("el => el.scrollIntoView({block: 'start', behavior: 'instant'})")
            path = out / (name + "-" + viewport_name + ".png")
            page.screenshot(path=str(path))
            result["inspections"].append(
                {
                    "name": name,
                    "viewport": viewport_name,
                    "screenshot": str(path),
                    "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                    "visible_text": formula.inner_text(),
                }
            )

    def inspect_t6(viewport_name: str) -> None:
        heading = page.locator(
            "#temporal-t6-exact-endpoint-realization-and-its-surviving-limitation"
        )
        parts = heading.evaluate(
            """node => { const out=[]; for(let e=node.nextElementSibling;e && !/^H[23]$/.test(e.tagName);e=e.nextElementSibling) out.push({tag:e.tagName,text:e.innerText,tables:e.querySelectorAll('table').length}); return out; }"""
        )
        assert any(part["text"] == "|log(q1/q0)|≤τaΔ." and not part["tables"] for part in parts)
        assert "if and only if" in parts[0]["text"]
        proof_index = next(
            i
            for i, part in enumerate(parts)
            if part["text"].startswith("Proof. Integrating qdot/q")
        )
        captures = []
        for label, target in [
            ("statement", heading),
            ("proof", heading.locator(f"xpath=following-sibling::*[{proof_index + 1}]")),
        ]:
            target.evaluate("node => node.scrollIntoView({block:'start',behavior:'instant'})")
            bounds = target.bounding_box()
            assert bounds is not None and -1 <= bounds["y"] < 40, bounds
            path = out / f"t6-{viewport_name}-{label}.png"
            page.screenshot(path=str(path))
            captures.append(
                dict(screenshot=str(path), sha256=hashlib.sha256(path.read_bytes()).hexdigest())
            )
        result["t6_" + viewport_name] = dict(
            parts=parts, captures=captures, both_absolute_bars=True
        )

    def inspect_integration(viewport_name: str) -> None:
        captures = []
        for name, selector, expected in [
            ("activation", "#model-m2", "M2"),
            ("operative-boundary", "#model-m4", "M4"),
            ("zero-dynamics", "#model-m6", "M6"),
            ("temporal-cross-reference", "#model-m12", "M12"),
            (
                "surface-reporting",
                "#surface-s3-full-population-and-continuous-reconstruction",
                "Full population",
            ),
            (
                "maintenance",
                "#applications-a10-conditional-maintenance-and-spatial-conversion",
                "Conditional maintenance",
            ),
            (
                "finish-time",
                "#coupling-c6-small-incompatible-conjunctions-not-silently-repaired-definitions",
                "C6",
            ),
            ("conjecture", "#conjecture-q1-an-operative-theory-of-a-subject", "operative theory"),
            (
                "height-policy",
                "#height-composition-h3-all-occurrence-allowed-height-composition-and-exact-obstruction",
                "All-occurrence",
            ),
            (
                "height-contact",
                "#height-composition-h4-same-surface-heights-and-actual-scaffold-contacts",
                "actual scaffold contacts",
            ),
            (
                "height-dynamics",
                "#height-composition-h6-continuous-time-general-composition-with-pointwise-observation",
                "pointwise observation",
            ),
            (
                "residual",
                "#applications-a9-residual-quantifiers-and-conditional-aggregation",
                "Residual quantifiers",
            ),
            (
                "calibration",
                "#applications-a3-product-tests-calibration-and-causal-limits",
                "Product tests",
            ),
            (
                "surface",
                "#surface-s1-surface-carrier-and-arbitrary-finite-compatibility",
                "Surface carrier",
            ),
            ("apex", "#surface-s5-apex-membership-and-closure-exact-criteria", "Apex membership"),
            (
                "energy",
                "#applications-a8-material-inference-energy-and-a-future-physical-test",
                "Material inference",
            ),
            (
                "grounding",
                "#applications-a5-perfect-cone-curved-ground-and-distinct-deviations",
                "Perfect cone",
            ),
        ]:
            target = page.locator(selector)
            assert expected in target.inner_text()
            target.evaluate("node => node.scrollIntoView({block:'start',behavior:'instant'})")
            bounds = target.bounding_box()
            assert bounds is not None and -1 <= bounds["y"] < 40, bounds
            path = out / f"{name}-{viewport_name}.png"
            page.screenshot(path=str(path))
            captures.append(
                dict(
                    screenshot=str(path),
                    sha256=hashlib.sha256(path.read_bytes()).hexdigest(),
                    selector=selector,
                )
            )
        for name, text in [
            ("surface-compatibility", "Current system reporting additionally requires"),
            ("surface-nz", "Theorem S4 (restricted continuous-time"),
            ("surface-null-channel", "This restricted theorem has no cardinality ceiling"),
            ("surface-median", "The direct-controller/median-zero tuple from old T2"),
            ("direction", "For the specificity hypothesis"),
            ("energy-proof", "Conditional non-identification of energetic readings."),
        ]:
            target = page.locator("main p").filter(has_text=text).first
            if name == "direction":
                assert "Warp decreases with narrowness" in target.inner_text()
            elif name == "energy-proof":
                assert "not evidence" in target.inner_text()
            target.evaluate("node => node.scrollIntoView({block:'start',behavior:'instant'})")
            path = out / f"{name}-{viewport_name}.png"
            page.screenshot(path=str(path))
            captures.append(
                dict(
                    screenshot=str(path),
                    sha256=hashlib.sha256(path.read_bytes()).hexdigest(),
                    text=target.inner_text(),
                )
            )
        result["integration_" + viewport_name] = captures

    for expected in [
        "h(e)=1−(r(e)+1)/(m+1)",
        "z_q=1/2+(1+q)(h−1/2)",
        "L3(t)=−qdot(t)/(τa(t)q(t))=u(t)",
        "h≥q/[2(1+q)]",
    ]:
        assert expected in page.locator("main").inner_text(), expected
    from check_render_math import C6_ID, validate_finish_text

    finish = page.locator("#" + C6_ID).locator("xpath=following-sibling::*[1]").locator("li").first
    validate_finish_text(finish.inner_text())
    assert not finish.locator("em").count()
    result["finish_time_regression"] = {"text": finish.inner_text(), "stars": 3}
    edition = json.loads((root / "INCORPORATION.json").read_text())["edition"]
    assert "edition " + edition in page.locator("#model").inner_text()
    assert "epistemic activation of commitment" in page.locator("main").inner_text()
    inspect_l3("desktop")
    inspect_integration("desktop")
    inspect_t6("desktop")
    for name, selector in [
        ("opening", "h1"),
        (
            "general-proof",
            "#general-g2-full-cone-occupancy-with-arbitrary-finite-prescribed-contacts",
        ),
        ("work-proof", "#proof-p8"),
        ("finite-stage", "#model-m14"),
        (
            "temporal-proof",
            "#temporal-t3-uniform-continuous-realization-now-including-zero-intervals",
        ),
        ("axiom-allowance-proof", "#axiom-allowance"),
    ]:
        page.locator(selector).scroll_into_view_if_needed()
        path = out / (name + ".png")
        page.screenshot(path=str(path))
        result["inspections"].append(
            {
                "name": name,
                "selector": selector,
                "screenshot": str(path),
                "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                "visible_text": page.locator(selector).inner_text(),
            }
        )
    result["desktop"] = page.evaluate(
        """() => ({width:innerWidth,scrollWidth:document.documentElement.scrollWidth,mathCount:document.querySelectorAll('math').length,mainWords:document.querySelector('main').innerText.split(/\\s+/).length,headings:document.querySelectorAll('h2,h3,h4').length,paragraphs:document.querySelectorAll('main p').length,tableRows:document.querySelectorAll('table tr').length,details:document.querySelectorAll('details').length})"""
    )
    page.set_viewport_size({"width": 390, "height": 844})
    inspect_l3("mobile")
    inspect_integration("mobile")
    inspect_t6("mobile")
    page.evaluate("scrollTo(0,0)")
    page.screenshot(path=str(out / "mobile.png"))
    result["mobile"] = page.evaluate(
        """() => ({width:innerWidth,scrollWidth:document.documentElement.scrollWidth})"""
    )
    result["page_errors"] = errors
    result["remote_requests"] = [x for x in requests if x.startswith(("https:", "http:"))]
    result["overflow_elements"] = page.evaluate(
        """() => Array.from(document.querySelectorAll('main *')).filter(e => e.getBoundingClientRect().right > innerWidth+1).slice(0,20).map(e => ({tag:e.tagName,right:e.getBoundingClientRect().right,text:e.innerText.slice(0,200)}))"""
    )
    (out / "diagnostic.json").write_text(json.dumps(result, indent=2) + "\n")
    assert not errors and not result["remote_requests"]
    assert result["desktop"]["scrollWidth"] <= result["desktop"]["width"]
    assert result["mobile"]["scrollWidth"] <= result["mobile"]["width"]
    browser.close()
result["elapsed_seconds"] = time.time() - result["started_unix"]
result["status"] = "PASS_BROWSER_RENDER_CHECKS"
(out / "result.json").write_text(json.dumps(result, indent=2) + "\n")
print(json.dumps(result, indent=2))
