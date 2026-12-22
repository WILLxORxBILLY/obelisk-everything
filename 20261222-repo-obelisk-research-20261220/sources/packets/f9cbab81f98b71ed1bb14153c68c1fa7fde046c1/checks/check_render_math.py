"""Independent text oracles for mathematical notation and report navigation."""

from __future__ import annotations

import argparse
import hashlib
import importlib.util
import json
import re
from html.parser import HTMLParser
from pathlib import Path
from types import ModuleType
from typing import Any

ROOT = Path(__file__).resolve().parents[1]
T6_ID = "temporal-t6-exact-endpoint-realization-and-its-surviving-limitation"
C6_ID = "coupling-c6-small-incompatible-conjunctions-not-silently-repaired-definitions"
FINISH_CONTEXTS = ("finish time t⋆;", "g(t⋆)=0.", "once t⋆ is in the domain.")
CRITERION = "|log(q1/q0)|≤τaΔ."
CORRUPTED = (
    '<div class="table-scroll"><table><tr><th>log(q1/q0)</th><th>≤τaΔ.</th></tr></table></div>'
)


class Text(HTMLParser):
    def __init__(self, section: str | None = None) -> None:
        super().__init__()
        self.section = section
        self.active = section is None
        self.parts: list[str] = []
        self.tags: list[str] = []

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        if self.section and tag == "h3":
            self.active = dict(attrs).get("id") == self.section
        if self.active:
            self.tags.append(tag)

    def handle_data(self, data: str) -> None:
        if self.active:
            self.parts.append(data)


def parsed(value: str, section: str | None = None) -> Text:
    result = Text(section)
    result.feed(value)
    return result


def validate_t6(rendered: str) -> None:
    """Use literal mathematical content, not regenerate-and-compare as the oracle."""
    result = parsed(rendered, T6_ID)
    content = " ".join(" ".join(result.parts).split())
    if CRITERION not in content or "table" in result.tags:
        raise ValueError("T6 must retain both absolute-value bars in its two-sided criterion")
    if "if and only if" not in content or "Integrating qdot/q" not in content:
        raise ValueError("T6 statement/proof context missing")


def validate_finish_text(content: str) -> None:
    """Check all three mathematical uses independently of Markdown regeneration."""
    if content.count("t⋆") != 3 or any(token not in content for token in FINISH_CONTEXTS):
        raise ValueError("C6 must preserve all three finish-time symbols and their contexts")


def validate_finish_time(rendered: str) -> None:
    validate_finish_text(" ".join(" ".join(parsed(rendered, C6_ID).parts).split()))


CURRENT_SCOPE = {
    "surface-s3-full-population-and-continuous-reconstruction": (
        "proofs/surface.md",
        "## S3.",
        (
            "Current system reporting additionally requires L1 iff a>0",
            "both before and after each update",
            "restricted continuous-time surface family with optional NZ",
            "stationarity contradicts only its optional NZ premise",
            "n=−qdot/(τa q)=0 is defined throughout the interval",
            "Failure to recover latent u does not make the observed rate unavailable",
            "tuple from old T2 is auxiliary and incompatible with current operative reporting",
        ),
        (
            "contradicting the current L3 rule",
            "The direct-controller/median-zero example in T2 still has a separate available L3=1",
            "does not license a measured zero step to persist",
        ),
    ),
    "model-m12": (
        "MODEL.md",
        "## M12",
        (
            "current zero-permitted L3 domain after L2R2872",
            "NZ only as an optional restricted premise",
        ),
        ("now-settled L3 no-zero-interval rule",),
    ),
    "joined-j1-typed-parameters-and-uniform-theorem": (
        "proofs/joined.md",
        "## J1.",
        (
            "Current operative reporting additionally requires L1 iff s(D)>0",
            "preserved at each T-related state",
        ),
        ("For every bounded s and signed n∈[-1,1], the operative measured report",),
    ),
    "joined-j8-work-density-heterogeneous-allocation-and-loss-in-the-same-carrier-written-only": (
        "proofs/joined.md",
        "## J8.",
        (
            "current compatibility also requires s(Dactive)>0",
            "S₀ alone is insufficient for current reporting",
        ),
        ("positive active output is an additional inverse-observation hypothesis",),
    ),
}


# L3 regressions target current argument sections; immutable source quotes remain legal.
CURRENT_SCOPE.update(
    {
        "model-m5": (
            "MODEL.md",
            "## M5",
            ("superseded by L3R3291", "historical auxiliary strict enclosure"),
            ("interior is geometrically defined and semantically unassigned",),
        ),
        "model-m15": (
            "MODEL.md",
            "## M15",
            ("not the full semantic universe", "For the cylinder profiles use H10"),
            (
                "Missing interior meaning is not empty-package meaning: no ℓ is defined there",
                "retain their proofs under the new actual contact indicator",
            ),
        ),
        "model-m18": (
            "MODEL.md",
            "## M18",
            ("provisional assent", "not extra actual shrinkage", "counted once"),
            ("L3 is net progress divided by effort", "V computes the geometric gap"),
        ),
        "model-m19": (
            "MODEL.md",
            "## M19",
            (
                "not required scaffold shape",
                "Local separation at the rim and apex is zero",
                "historical family",
            ),
            ("The current scaffold is strictly separated from the cone everywhere",),
        ),
        "model-m20": (
            "MODEL.md",
            "## M20",
            (
                "absence of interior dynamics is not an integration defect",
                "not signed cancellation",
                "difference-of-difference instrument is intentionally deferred",
                "Height is inverse falsifiability",
                "H1's formulas are unchanged",
            ),
            (
                "Exterior gap volume accounts for all inward elaboration",
                "The center means neutrality",
                "Height remains falsifiability",
            ),
        ),
        "model-m21": (
            "MODEL.md",
            "## M21",
            (
                "We have no need to model the interior of the cone. It’s all theoretical an imaginary",
                "Hermes's interpretation, not a founder requirement",
                "SEAL.md accepts the surface-placement correction",
            ),
            (
                "interior model remains required",
                "Independent review of that correction is pending.",
            ),
        ),
        "conjecture-q2-allowance-surface-and-expression": (
            "CONJECTURE.md",
            "## Q2",
            (
                "L3R3291 supersedes",
                "Height is inverse falsifiability",
                "Distance below the apex is the degree of falsifiability",
            ),
            (
                "Its geometric interior exists but has no assigned semantic contents",
                "Falsifiability below the apex concerns height",
                "normalized semantic falsifiability height",
            ),
        ),
        "proof-p14": (
            "PROOF.md",
            "## P14",
            ("historical S2–S4 family", "finite interior expression records"),
            ("The cone interior receives no semantic label",),
        ),
        "applications-a5-perfect-cone-curved-ground-and-distinct-deviations": (
            "proofs/applications.md",
            "## A5.",
            (
                "The interior remains theoretical/imaginary reference geometry and is not a modeled subsystem",
            ),
            ("Interior nonassignment is the settled source correction",),
        ),
        "applications-a11-gdp-loss-and-finite-semantic-economy": (
            "proofs/applications.md",
            "## A11",
            (
                "The US ranks somewhere in the world in GDP per capita",
                "not verified economic data",
                "cannot give them equal exact height",
            ),
            ("Nominal GDP is the accepted outward replacement",),
        ),
        "model-m30": (
            "MODEL.md",
            "## M30",
            (
                "inverse falsifiability",
                "Base-plane placement",
                "not a universal activation floor",
            ),
            ("Height remains falsifiability", "budget-set certificate is adopted"),
        ),
        "model-m23": (
            "MODEL.md",
            "## M23",
            (
                "does not exclude that work from the observed scaffold",
                "does not revise or falsify the fixed A",
                "tenet-holding",
                "not an adopted default",
            ),
            (
                "can exclude an essay from this local observing set",
                "remains recorded outside that local package",
                "best available estimator",
            ),
        ),
        "model-m24": (
            "MODEL.md",
            "## M24",
            (
                "concrete ↔ abstract × instrumental ↔ terminal",
                "do not survive a relabeling",
                "remains unresolved",
                "not unsettled geometry",
            ),
            (
                "qualitative–quantitative and means–ends are the current base axes",
                "Instrumental/terminal still leans toward height",
                "How those coordinates are read, so that a corpus point stays outside the circle, is open.",
            ),
        ),
        "model-m31": (
            "MODEL.md",
            "## M31",
            (
                "operative axiom",
                "passing clock does not move the point",
                "does not fit the cone",
                "The Fed-memo conclusion is material",
                "not a founder ruling",
            ),
            (
                "conclusions are oughts",
                "elapsed time moves height",
                "the corpus fits the surface",
                "as the current base axes",
            ),
        ),
        "axiom-allowance-ql1-fixed-axiom-membership-after-preserving-essay-meaning": (
            "proofs/axiom-allowance.md",
            "## QL1.",
            (
                "does not remove the essay from the observed scaffold",
                "does not supply a numerical radial distance",
            ),
            ("justify exclusion from this local observing set",),
        ),
        "axiom-allowance-ql3-simultaneous-finite-composition-and-its-limits": (
            "proofs/axiom-allowance.md",
            "## QL3.",
            (
                "does not represent the contradictory essays as compatible",
                "Individual compatibility alone does not imply",
            ),
            ("individual nonexclusion alone does not imply it",),
        ),
        "model-m26": (
            "MODEL.md",
            "## M26",
            (
                "The bottom pin is withdrawn",
                "The flawed study does not crown one",
            ),
            ("The bottom pin remains a current requirement",),
        ),
        "interfaces-i1-activation-input-cost-and-the-c3-example": (
            "proofs/interfaces.md",
            "## I1.",
            ("not a sign reversal", "V = L2 × L3", "diminishing returns"),
            ("E = N a is the activation law", "Near-cone costs may diminish"),
        ),
        "interfaces-i4-centroid-family-and-distinct-instability-modes": (
            "proofs/interfaces.md",
            "## I4.",
            ("(2−√2)/3", "volume centroid", "1/3"),
            ("scaffold centroid minus (0,0,1/4)", "it is not a radial graph"),
        ),
        "proof-p17": (
            "PROOF.md",
            "## P17",
            ("linear in N", "Suppression with capacity remaining"),
            ("two population-monotone effort bridges that are not proportional",),
        ),
        "height-composition-h10-cylinder-geometry-finite-contacts-population-and-continuous-dynamics-together": (
            "proofs/height-composition.md",
            "## H10",
            (
                "optional conditional normalization",
                "same records used by L2",
                "activation is already present exactly once",
            ),
            ("The old q observer automatically applies to the revised geometry",),
        ),
    }
)


def validate_current_scope(sections: dict[str, str]) -> None:
    """Localized prose regression, not a proof or a ban on historical quotations."""
    for key, (_, _, required, forbidden) in CURRENT_SCOPE.items():
        content = " ".join(sections[key].split())
        for phrase in required:
            if phrase not in content:
                raise ValueError(f"{key}: missing current scope: {phrase}")
        for phrase in forbidden:
            if phrase in content:
                raise ValueError(f"{key}: stale current claim: {phrase}")


def current_scope_checks(root: Path, rendered: str) -> dict[str, Any]:
    source = {
        key: (root / file).read_text().split(start, 1)[1].split("\n## ", 1)[0]
        for key, (file, start, _, _) in CURRENT_SCOPE.items()
    }

    def extract(html: str) -> dict[str, str]:
        return {key: " ".join(parsed(html, key).parts) for key in CURRENT_SCOPE}

    validate_current_scope(source)
    validate_current_scope(extract(rendered))
    rejected = []
    for key, (_, _, required, forbidden) in CURRENT_SCOPE.items():
        # A contradictory old sentence must fail even beside the new correction.
        for phrase in forbidden:
            broken = {**source, key: source[key] + "\n" + phrase}
            try:
                validate_current_scope(broken)
            except ValueError:
                rejected.append(phrase)
            else:
                raise ValueError("stale current claim escaped: " + phrase)
        for phrase in required:
            broken = {**source, key: source[key].replace(phrase, "omitted")}
            try:
                validate_current_scope(broken)
            except ValueError:
                rejected.append("omitted: " + phrase)
            else:
                raise ValueError("scope omission escaped: " + phrase)
    # B1 must also be rejected when reintroduced only in the current HTML section.
    key = "applications-a5-perfect-cone-curved-ground-and-distinct-deviations"
    stale_clause = "Interior nonassignment is the settled source correction"
    start = rendered.index(f'id="{key}"')
    end = rendered.index("</h3>", start) + len("</h3>")
    broken_html = rendered[:end] + f"<p>{stale_clause}</p>" + rendered[end:]
    try:
        validate_current_scope(extract(broken_html))
    except ValueError:
        rejected.append("rendered B1: " + stale_clause)
    else:
        raise ValueError("rendered B1 escaped current-section regression")
    historical = '<h3 id="historical-regression-fixture">Historical quotation</h3>'
    historical += " ".join(p for _, _, _, phrases in CURRENT_SCOPE.values() for p in phrases)
    validate_current_scope(extract(rendered + historical))
    return dict(sections=len(source), rejected=rejected, historical_quotations="allowed")


def validate_navigation(root: Path, rendered: str) -> int:
    edition = json.loads((root / "INCORPORATION.json").read_text())["edition"]
    for name, title in [
        ("MODEL.md", "Typed three-layer specification"),
        ("PROOF.md", "Proof and counterexample scope"),
    ]:
        expected = f"{title} — edition {edition}"
        assert f"# {expected}\n" in (root / name).read_text()
        assert expected in "".join(parsed(rendered).parts)
    assert (root / "PROOF.md").read_text().startswith(f"> Edition{edition} scope:")
    model = (root / "MODEL.md").read_text()
    count = 0
    for row in json.loads((root / "INCORPORATION.json").read_text())["interfaces"]:
        anchors = {17}
        for lo, hi in re.findall(r"M(\d+)(?:–M(\d+))?", row["model_context"]):
            anchors.update(range(int(lo), int(hi or lo) + 1))
        destinations = {f"MODEL.md#m{number}" for number in anchors}
        assert destinations <= set(row["destinations"]), row["id"]
        for number in anchors:
            assert f"\n## M{number}\n" in model
            assert f'id="model-m{number}"' in rendered
        count += len(anchors - {17})
    return count


def load_renderer(path: Path) -> ModuleType:
    spec = importlib.util.spec_from_file_location("render_under_test", path)
    if spec is None or spec.loader is None:
        raise ValueError("cannot load renderer")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def run(renderer_path: Path, report_path: Path) -> dict[str, Any]:
    renderer = load_renderer(renderer_path)
    errors: list[str] = []
    expressions = [CRITERION, "|x|≤1.", "|u|≤1 and |v|≤2.", "|A|=|B|.", "||v||≤1.", "|x|"]
    for expression in expressions:
        output, _ = renderer.markdown(expression, "probe")
        view = parsed(output)
        if "".join(view.parts).strip() != expression or "table" in view.tags:
            errors.append("leading-bar expression changed: " + expression)
    # A bar paragraph beside a real table must not be consumed as a table row.
    table = "| Name | Bound |\n| :--- | ---: |\n| control | \\|u\\|≤1 |"
    table_output, _ = renderer.markdown(table, "table")
    table_view = parsed(table_output)
    if table_view.tags.count("table") != 1 or table_view.tags.count("th") != 2:
        errors.append("genuine delimiter-row table lost")
    if "|u|≤1" not in "".join(table_view.parts):
        errors.append("escaped absolute-value bars in a real table lost")
    adjacent, _ = renderer.markdown(table + "\n" + CRITERION, "adjacent")
    if CRITERION not in "".join(parsed(adjacent).parts):
        errors.append("formula after genuine table consumed")
    no_delimiter, _ = renderer.markdown("|a|b|\n|x|y|", "not-table")
    if "table" in parsed(no_delimiter).tags:
        errors.append("leading bars without a delimiter row became a table")
    mismatched, _ = renderer.markdown("|a|b|\n|---|", "not-table")
    if "table" in parsed(mismatched).tags:
        errors.append("mismatched header/delimiter became a table")
    rendered = report_path.read_text()
    current_scope: dict[str, Any] = {}
    try:
        current_scope = current_scope_checks(ROOT, rendered)
    except (ValueError, KeyError, IndexError) as error:
        errors.append(str(error))
    labels = re.findall(r"^## (C[0-9]+)\.", (ROOT / "proofs/coupling.md").read_text(), re.M)
    assert len(labels) == len(set(labels)), "duplicate coupling theorem label"
    assert "C7" in labels and "C8" in labels
    finish_source = (ROOT / "proofs/coupling.md").read_text().split("## C6.")[1].split("\n## ")[0]
    for content in [
        finish_source,
        " ".join(" ".join(parsed(rendered, C6_ID).parts).split()),
    ]:
        try:
            validate_finish_text(content)
        except ValueError as error:
            errors.append(str(error))
    # Published star-loss form: Markdown consumed the first two stars as emphasis.
    broken_finish = (
        f'<h3 id="{C6_ID}">C6</h3><p>finish time t<em>; finish defined by g(t</em>)=0. '
        "The first and last contradict once t* is in the domain.</p>"
    )
    try:
        validate_finish_time(broken_finish)
    except ValueError:
        finish_negative = "rejected"
    else:
        finish_negative = "escaped"
        errors.append("published finish-time star loss escaped the independent oracle")
    # Dropping any single occurrence must also fail, even if the other two survive.
    for token in FINISH_CONTEXTS:
        try:
            validate_finish_text(" ".join(FINISH_CONTEXTS).replace(token, token.replace("⋆", "")))
        except ValueError:
            pass
        else:
            errors.append("single finish-time symbol loss escaped: " + token)
    model_destinations = 0
    try:
        model_destinations = validate_navigation(ROOT, rendered)
    except AssertionError as error:
        errors.append("current edition/model navigation mismatch: " + str(error))
    try:
        validate_t6(rendered)
    except ValueError as error:
        errors.append(str(error))
    surface_text = " ".join(parsed(rendered).parts)
    if any(
        token not in surface_text
        for token in ["A⋆⊆B", "b∈A⋆", "A⋆∈K", "U_b⁺", "q_ref(t)", "q_ref_dot=v"]
    ):
        errors.append("surface apex membership notation lost")
    for token in [
        "h(e)=1−(r(e)+1)/(m+1)",
        "z_q=1/2+(1+q)(h−1/2)",
        "L3(t)=−qdot(t)/(τa(t)q(t))=u(t)",
        "h≥q/[2(1+q)]",
        "d_R(r)≤r²/R",
    ]:
        if token not in "".join(parsed(rendered).parts):
            errors.append("reconciled mathematical expression lost: " + token)
    # Independent negative control using the exact corrupted published form.
    corrupted = f'<h3 id="{T6_ID}">T6</h3><p>if and only if</p>{CORRUPTED}<p>Integrating qdot/q</p>'
    try:
        validate_t6(corrupted)
    except ValueError:
        negative = "rejected"
    else:
        negative = "escaped"
        errors.append("corrupted published T6 escaped the independent oracle")
    # Exact log-ratio counterexample: q0=1, q1=exp(-2), tau=a=Delta=1.
    log_ratio, budget = -2, 1
    assert log_ratio <= budget and not abs(log_ratio) <= budget
    # Scan every included authoring source, independently of renderer table detection.
    # Tables require a same-width delimiter; escaped pipes inside cells are not boundaries.
    inventory = []
    for name in ("MANUSCRIPT.md", *renderer.INCLUDES):
        lines = (ROOT / name).read_text().splitlines()
        in_table = False
        for i, line in enumerate(lines):
            line = line.strip()
            if not line.startswith("|"):
                in_table = False
                continue
            next_line = lines[i + 1].strip() if i + 1 < len(lines) else ""
            header_cells = re.split(r"(?<!\\)\|", line.strip("|"))
            delimiter = next_line.strip("|").split("|")
            starts_table = (
                next_line.startswith("|")
                and len(header_cells) == len(delimiter)
                and all(re.fullmatch(r"\s*:?-{3,}:?\s*", cell) for cell in delimiter)
            )
            classification = "table" if in_table or starts_table else "mathematical_or_prose"
            inventory.append(dict(file=name, line=i + 1, text=line, classification=classification))
            if classification != "table":
                output, _ = renderer.markdown(line, "scan")
                if "".join(parsed(output).parts).strip() != line:
                    errors.append(f"source leading-bar text changed: {name}:{i + 1}")
            in_table = in_table or starts_table
    return dict(
        status="FAIL" if errors else "PASS_INDEPENDENT_MATH_RENDER_ORACLES",
        errors=errors,
        renderer_sha256=hashlib.sha256(renderer_path.read_bytes()).hexdigest(),
        report_sha256=hashlib.sha256(report_path.read_bytes()).hexdigest(),
        leading_bar_cases=len(expressions),
        corrupted_published_form=negative,
        finish_time_symbols=3,
        corrupted_finish_time_form=finish_negative,
        substantive_model_destinations=model_destinations,
        current_scope_regressions=current_scope,
        exact_counterexample=dict(
            log_ratio=log_ratio, rate_budget=budget, one_sided=True, absolute=False
        ),
        leading_bar_inventory=inventory,
    )


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--renderer", type=Path, default=ROOT / "manuscript.py")
    parser.add_argument("--report", type=Path, default=ROOT / "REPORT.html")
    args = parser.parse_args()
    result = run(args.renderer, args.report)
    print(json.dumps(result, indent=2, ensure_ascii=False))
    return int(bool(result["errors"]))


if __name__ == "__main__":
    raise SystemExit(main())
