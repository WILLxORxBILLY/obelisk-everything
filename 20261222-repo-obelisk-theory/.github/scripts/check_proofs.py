# SPDX-License-Identifier: MIT
"""Check the preserved Lean formalization, its claim map, and unfinished-proof markers.

This checker does not compile Lean and does not run the Obelisk application.
"""

from __future__ import annotations

import hashlib
import json
import re
import sys
from pathlib import Path

SOURCE_REPOSITORY = "canonicledaddy/canonicle"
SOURCE_REVISION = "00505c3d3eaceb86e4525227fe8a02deb3d82b35"
OBELISK_BASE = "c8a28015efa6484a70f0fd0152fcf89c46f85e87"
SOURCE_MANIFEST_SHA256 = "f97e14f5cac3dabe1b0c46d4e2e7f916b72170a4d8f5e11bae4f4a7ec892ada3"
MATHLIB_REV = "5ed2965256430c3649e86755f9576b54eca72435"
LEAN_TOOLCHAIN = "leanprover/lean4:v4.34.0"

EXTERNAL_ROOTS = {
    "Mathlib",
    "Batteries",
    "Aesop",
    "Qq",
    "ProofWidgets",
    "Plausible",
    "ImportGraph",
    "LeanSearchClient",
    "Cli",
    "Lake",
    "Lean",
    "Std",
    "Init",
}

REQUIRED_CLAIMS = {
    "h1": ("hypothesis_not_asserted", "do not assert"),
    "circle-segment": ("proved", "single expression"),
    "cylinder-candidate": ("candidate_not_selected", "not a selected"),
    "state-law-domain": ("encoding_limit", "WellFormed"),
    "full-cone-versus-bounded-solid": ("proved", "truncation"),
    "state-space-expressions": ("encoding_limit", "does not require the carrier to contain"),
    "header-status": ("encoding_limit", "PROPOSED"),
    "model-nonvacuity": ("proved", "not empirical"),
    "exterior-links": ("conditional", "not selected"),
}

ALLOWED_STATUS = {
    "proved",
    "conditional",
    "candidate_not_selected",
    "hypothesis_not_asserted",
    "absent",
    "encoding_limit",
}

DECL_RE = re.compile(
    # An attribute on the same line (`@[simp] theorem ...`) is allowed since tracker #132; before it,
    # such declarations were invisible to the inventory. No root module had one when this was added.
    r"^(?:@\[[^\]\n]*\]\s*)?(?:(?:private|protected|noncomputable|unsafe|partial)\s+)*"
    r"(theorem|lemma|def|abbrev|structure|inductive|opaque|instance|class|axiom)\s+"
    # Names may contain non-ASCII letters such as Greek (tracker #132, 2026-11-11): before, the name
    # stopped at the first one, so `lemma aOf_ρstar_sq` was read as `aOf_` and `lemma ρstar_pos` was
    # not seen at all. Only Lipschitz.lean has such names; its inventory entry was regenerated.
    r"([^\W\d][\w'.!?]*)",
    re.MULTILINE,
)
IMPORT_RE = re.compile(r"^import\s+([A-Za-z0-9_.]+)", re.MULTILINE)
AXIOM_RE = re.compile(r"^\s*axiom\s+[A-Za-z_]", re.MULTILINE)
PLACEHOLDER_RE = re.compile(r"\b(sorry|admit)\b")
PRINT_AXIOMS_RE = re.compile(r"^#print\s+axioms\s+(\S+)", re.MULTILINE)
NAMESPACE_RE = re.compile(r"^namespace\s+(\S+)")
SECTION_RE = re.compile(r"^(?:noncomputable\s+)?section\b")
END_RE = re.compile(r"^end\b")
OPEN_RE = re.compile(r"^open\s+(?!scoped\b)(.+)$", re.MULTILINE)

# TC-030 (tracker #107; Will, W-071, 2026-10-29: "Update them"). The live files in UPDATED_FILES were
# updated to encode Will's later rulings, so they are no longer the preserved bytes. The preserved
# bytes are kept in the dated copy ORIGINALS_DIR (under proofs/lean/, outside the Lake build and
# outside the project's Lean files), and the manifest's pins are checked there. Coverage.lean was
# copied too but needed no change: its live file and its dated copy are both checked against the pin.
ORIGINALS_DIR = "history/2026-10-29-canonicle-originals"
UPDATED_FILES = frozenset({
    "Obelisk.lean", "Obelisk/Core.lean", "Obelisk/StateLaw.lean", "Obelisk/Geometry.lean",
    "Obelisk/Residual.lean", "Obelisk/Model.lean", "Obelisk/Interior.lean",
})
DATED_COPY_FILES = UPDATED_FILES | {"Obelisk/Coverage.lean"}

# Axiom-report coverage (tracker #70). The report of module Obelisk/X.lean is check/XAxioms.lean.
# Every declaration the claim map lists for a covered module needs a `#print axioms` line in its
# report, and every `#print axioms` line there must name a declaration of the module itself.
# Print lines for declarations the claim map does not list are a convention, not a check: they can
# be dropped or duplicated without failing.
#
# Covered modules: the 18 that had a report at 1904238, and those added since (Attraction, tracker
# #72; ReachInSweep, tracker #80). A covered module whose report disappears fails; a module with a report that is not on this
# list fails until it is added here. A test pins this list to contain the 18, so it can only grow.
AXIOM_REPORT_MODULES = frozenset({
    "Obelisk/Aperture.lean", "Obelisk/Arrangement.lean", "Obelisk/Boundary.lean",
    "Obelisk/CellAdmissibility.lean", "Obelisk/CellRules.lean", "Obelisk/Cells.lean",
    "Obelisk/CircleSegment.lean", "Obelisk/Consequences.lean", "Obelisk/DiminishingReturns.lean",
    "Obelisk/FiniteSandwich.lean", "Obelisk/Heredity.lean", "Obelisk/Interior.lean",
    "Obelisk/Lipschitz.lean", "Obelisk/NeverRaisesInstances.lean", "Obelisk/RelDeparture.lean",
    "Obelisk/RelDepartureRecovery.lean", "Obelisk/Wedges.lean", "Obelisk/WeekFacts.lean",
    "Obelisk/Attraction.lean", "Obelisk/ReachInSweep.lean",
    # tracker #132 (2026-11-11): ConeDynamics (in the build root) and the out-of-root modules below.
    # 2026-11-13 (agent-written; tracker #212, #140): ConeDynamics is out of the build root now (see
    # OUT_OF_ROOT_MODULES below); its axiom report stays covered here.
    # 2026-11-14 (agent-written; tracker #222): OUT_OF_ROOT_MODULES is replaced by ROOTS.json (ConeDynamics: history group).
    "Obelisk/ConeDynamics.lean",
    "Obelisk/CandidateLawFacts.lean", "Obelisk/ConeField.lean", "Obelisk/ContentLink.lean",
    "Obelisk/CylinderModel.lean", "Obelisk/DepartureMeasures.lean", "Obelisk/Expressionspace.lean",
    "Obelisk/FactSaturation.lean", "Obelisk/FixedCells.lean", "Obelisk/GatedSlide.lean",
    "Obelisk/InsideInfluence.lean", "Obelisk/InsideToOutside.lean", "Obelisk/InteriorDynamics.lean",
    "Obelisk/LevelMotionFacts.lean", "Obelisk/MoveKinds.lean", "Obelisk/OutsideComplexity.lean",
    "Obelisk/PersuasionCoupling.lean", "Obelisk/PixelNodes.lean", "Obelisk/RightAngleLaw.lean",
    "Obelisk/SignalNoise.lean", "Obelisk/SlideLaw.lean", "Obelisk/StaleFactspace.lean",
    "Obelisk/TwoPartState.lean", "Obelisk/VersionCandidates.lean", "Obelisk/VersionReadings2.lean",
    "Obelisk/WedgeLorentz.lean",
    # tracker #144, #145, #146 (2026-11-11, session e13cf057): out-of-root modules.
    "Obelisk/DriftDiffusion.lean", "Obelisk/DriftDiffusionConvergence.lean",
    "Obelisk/PlaceLattice.lean", "Obelisk/LatticeDynamics.lean", "Obelisk/FieldReadings.lean",
    # tracker #158 (2026-11-11, session e13cf057): out-of-root candidate module.
    "Obelisk/SurfaceBook.lean",
    "Obelisk/ArrivalShare.lean",
    "Obelisk/LitPatchRests.lean",
    "Obelisk/StoreRestRise.lean",
    "Obelisk/MarginFacts.lean",
    "Obelisk/TheWall.lean",
    "Obelisk/OutAndBack.lean",
    # tracker #203 (2026-11-13, worker session cone-state-space-af3d66): out-of-root candidate modules.
    "Obelisk/HiddenInformation.lean", "Obelisk/ConeStateSpace.lean", "Obelisk/ConeMirror.lean",
    "Obelisk/ArrowRate.lean", "Obelisk/FoldCondition.lean",
    # tracker #221 (2026-11-14, alpha-trion for the head session b7231f99): out-of-root candidate module.
    "Obelisk/ShadowKernel.lean",
    # tracker #225 (2026-11-14, worker session stokes-hermitian-cone-c382c2): out-of-root candidate modules.
    "Obelisk/StokesCone.lean", "Obelisk/FoldClosure.lean", "Obelisk/FoldBridge.lean",
    "Obelisk/KeepsTime.lean",
    "Obelisk/RectangleSplit.lean",
    "Obelisk/ProductReply.lean",
    "Obelisk/LandingKernel.lean",
    "Obelisk/ReplyCount.lean",
    "Obelisk/ConeFolds.lean",
    "Obelisk/AnyMedium.lean",
    "Obelisk/ConeFlow.lean",
    "Obelisk/MemoryDivide.lean",
    "Obelisk/ShapeNearSwitch.lean",
    "Obelisk/WholeSystemExistence.lean",
    "Obelisk/ConeLitState.lean",
    "Obelisk/StoresRoundTheAxis.lean",
    "Obelisk/WholeSystemFlow.lean",
    "Obelisk/RoundTheAxis.lean",
    "Obelisk/ConeWithStores.lean",
    "Obelisk/ConeSwitch.lean",
    "Obelisk/WholeSystemRuns.lean",
    "Obelisk/CheckWavesInsideCone.lean",
    "Obelisk/CheckBalancedLoops.lean",
    "Obelisk/CheckStoreMemoryMedium.lean",
    "Obelisk/CheckRoundTrip.lean",
    "Obelisk/CheckLoopSwitch.lean",
    "Obelisk/ArrivalProfile.lean",
    "Obelisk/WaveToFlow.lean",
    "Obelisk/WholeSystem.lean",
    "Obelisk/RecordSharpenings.lean",
    "Obelisk/BalancedOrDriven.lean",
    "Obelisk/CoupledMemory.lean",
    "Obelisk/FieldWave.lean",
    "Obelisk/WaveOnLattice.lean",
    "Obelisk/SurfaceLoop.lean",
    "Obelisk/InteriorStore.lean",
    "Obelisk/MediumWalk.lean",
    "Obelisk/CastGeometry.lean",
    # tracker #211 (2026-11-13, head session b7231f99): in the build root.
    "Obelisk/ReplyConservation.lean", "Obelisk/Trunk.lean",
})

# The four roots (tracker #222, 2026-11-14; replaces OUT_OF_ROOT_MODULES of tracker #132). Which root file lists which
# module is read from one machine-readable file, theory/proofs/lean/ROOTS.json, and checked here: every module under
# Obelisk/ is in exactly one group; each group's root file imports exactly its group's modules; lakefile.toml declares
# each group's lean_lib and keeps Obelisk the default target; reproduce.sh builds every root and runs every module's
# axiom report. Being listed in a root means compiled and axiom-checked; it adopts nothing. The groups follow the record
# (records/runs/20261114-lean-roots/classification.md), not this checker. The modules listed in OUT_OF_ROOT_MODULES
# until 2026-11-14 are in ROOTS.json's instrument, candidate and history groups; the dated history of that list is in
# git (this file at main 5b0c7141) and in theory/proofs/lean/history/ROOT-NOTES.md.
ROOTS_FILE = "ROOTS.json"
# 2026-11-14, review-222 finding 1: the default group is named "core" (it was "approved-text" at 4743bf6a).
ROOT_GROUPS = ("core", "instrument", "candidate", "history")
DEFAULT_GROUP = "core"
HISTORY_EXTENTS = ("whole", "part")
DEFAULT_LIB = "Obelisk"
# Preserved upstream reports (hash-pinned) that import the default root `Obelisk` as a whole, with the modules whose
# declarations they print; each such module must stay in the default root's import closure or the report cannot run.
PRESERVED_ROOT_REPORTS = {"check/Axioms.lean": (), "check/InteriorAxioms.lean": ("Obelisk/Interior.lean",)}
# Modules whose axiom report must print every theorem and lemma written in the module, not only
# the declarations the claim map lists (tracker #132). The out-of-root modules have no claim-map
# claims, so without this their reports would be checked only for stray names.
# 2026-11-11 (tracker #132, root coverage): extended to every root module with a report of its own
# that is not hash-pinned, that is, every covered module except Interior, whose report
# check/InteriorAxioms.lean is a preserved upstream file (see AXIOM_REPORT_UNPRINTED). The seven
# original modules (Core, StateLaw, Geometry, Residual, Model, Coverage, Interior) have every theorem
# and lemma printed in check/CellEraUpdateAxioms.lean (TC-030), which ORIGINAL_MODULES and
# original_modules_report_errors below tie to those modules (2026-11-11, seal); Core, StateLaw, Geometry, Residual, Model and Coverage have no report of their own.
# 2026-11-14 (tracker #222): every module that was on OUT_OF_ROOT_MODULES was also in AXIOM_REPORT_MODULES, so the
# union that stood here is this set.
FULL_THEOREM_COVERAGE = AXIOM_REPORT_MODULES - {"Obelisk/Interior.lean"}
# Exceptions: the 12 Interior gaps that remain of the 21 that existed at 1904238. An entry that is
# no longer needed is an error here. A test fixes the exceptions at these 12, so a new entry cannot
# be slipped in alongside a deleted print line; closing a gap means editing that test too.
# Interior's report (check/InteriorAxioms.lean) is a hash-pinned preserved upstream file, so its
# gaps cannot be closed there. The 8 gaps in added reports (Aperture, CircleSegment, Lipschitz,
# RelDeparture) were closed by adding print lines (tracker #71).
AXIOM_REPORT_UNPRINTED = {
    "Obelisk/Interior.lean": frozenset({
        "pair", "fromA", "Opp", "exprInterior", "irv", "iota", "roundCone", "trunc",
        "dual_roundCone_one", "selfDual_iff", "dual_trunc", "dual",
    }),
}
# Report lines that name a declaration of another module (fully qualified as printed). Empty since
# tracker #71 removed Obelisk.volume_room (declared in Geometry) from check/ConsequencesAxioms.lean;
# it is printed in check/Axioms.lean.
AXIOM_REPORT_FOREIGN: dict = {}
# The report that prints every theorem and lemma of the seven original root modules (tracker #107,
# TC-030). Only Interior has a report of its own besides; the other six have none. Tied here in
# tracker #132 (2026-11-11) so full coverage is enforced, not only observed. Interior's own report
# and its 12 allowed gaps are separate and unchanged.
ORIGINAL_MODULES_REPORT = "check/CellEraUpdateAxioms.lean"
ORIGINAL_MODULES = (
    "Obelisk/Core.lean", "Obelisk/StateLaw.lean", "Obelisk/Geometry.lean", "Obelisk/Residual.lean",
    "Obelisk/Model.lean", "Obelisk/Coverage.lean", "Obelisk/Interior.lean",
)


def original_modules_report_errors(lean_root: Path) -> list[str]:
    """Every theorem and lemma of the seven original modules is printed in CellEraUpdateAxioms.lean."""
    report = lean_root / ORIGINAL_MODULES_REPORT
    if not report.is_file():
        return [f"Axiom report missing for the original modules: {ORIGINAL_MODULES_REPORT}"]
    qualified: dict[str, tuple[str, str]] = {}
    owner: dict[str, str] = {}
    for relative in ORIGINAL_MODULES:
        module = lean_root / relative
        if not module.is_file():
            return [f"Original module {relative} is missing (ORIGINAL_MODULES in check_proofs.py)"]
        for full, value in qualified_declarations(module.read_text(encoding="utf-8")).items():
            qualified[full] = value
            owner[full] = relative
    printed, opened = printed_axiom_names(report.read_text(encoding="utf-8"))
    covered = set()
    errors: list[str] = []
    for name in printed:
        resolved = resolve_printed(name, opened, qualified)
        if resolved is None:
            errors.append(f"Axiom report {ORIGINAL_MODULES_REPORT} prints a name not declared in the original modules: {name}")
        else:
            covered.add(resolved)
    for full, (_written, kind) in sorted(qualified.items()):
        if kind in ("theorem", "lemma") and full not in covered:
            errors.append(f"Axiom report {ORIGINAL_MODULES_REPORT} omits #print axioms for {kind} {full} of {owner[full]}")
    return errors


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def strip_lean_comments(text: str) -> str:
    """Drop Lean block and line comments, including nested block comments."""
    out: list[str] = []
    index = 0
    limit = len(text)
    while index < limit:
        if text.startswith("/-", index):
            depth = 1
            index += 2
            while index < limit and depth:
                if text.startswith("/-", index):
                    depth += 1
                    index += 2
                elif text.startswith("-/", index):
                    depth -= 1
                    index += 2
                else:
                    index += 1
            continue
        if text.startswith("--", index):
            newline = text.find("\n", index)
            index = limit if newline < 0 else newline
            continue
        out.append(text[index])
        index += 1
    return "".join(out)


def declaration_index(text: str) -> dict[str, str]:
    return {match.group(2): match.group(1) for match in DECL_RE.finditer(text)}


def declaration_counts(text: str) -> dict[str, int]:
    counts: dict[str, int] = {}
    for kind in declaration_index(text).values():
        counts[kind] = counts.get(kind, 0) + 1
    return counts


def placeholder_findings(text: str) -> list[str]:
    return PLACEHOLDER_RE.findall(strip_lean_comments(text))


def tracked_lean(lean_root: Path) -> set[Path] | None:
    """tracker #214: the .lean files git tracks under lean_root (the index, so staged files count), resolved; None when
    git cannot say (not a repository), and then every file on disk counts, as before. An untracked draft module is not
    read, so it cannot fail this check before it is added."""
    import subprocess

    try:
        result = subprocess.run(["git", "-C", str(lean_root), "ls-files", "-z", "--", "*.lean"],
                                capture_output=True, timeout=60, check=False)
    except (OSError, ValueError, subprocess.SubprocessError):
        return None
    if result.returncode != 0:
        return None
    return {(lean_root / name).resolve() for name in result.stdout.decode("utf-8", "replace").split("\0") if name}


TRACKED_LEAN: dict[Path, set[Path] | None] = {}


def lean_glob(lean_root: Path, folder: Path, pattern: str = "*.lean", recursive: bool = False) -> list[Path]:
    """``folder``'s Lean files (glob or rglob), only the tracked ones when git can say (tracker #214)."""
    if lean_root not in TRACKED_LEAN:
        TRACKED_LEAN[lean_root] = tracked_lean(lean_root)
    tracked = TRACKED_LEAN[lean_root]
    found = folder.rglob(pattern) if recursive else folder.glob(pattern)
    return [path for path in found if tracked is None or path.resolve() in tracked]


def project_lean_files(lean_root: Path) -> list[Path]:
    files = []
    for path in lean_glob(lean_root, lean_root, recursive=True):
        if ".lake" in path.parts:
            continue
        if path.relative_to(lean_root).parts[0] == "history":
            continue  # dated copies of originals (TC-030): not built, checked against the manifest
        files.append(path)
    return sorted(files)


def manifest_target(root: Path, key: str) -> Path:
    if ".." in Path(key).parts or Path(key).is_absolute():
        raise ValueError(key)
    if key.startswith("lean/") and key[len("lean/"):] in UPDATED_FILES:
        return root / "theory" / "proofs" / "lean" / ORIGINALS_DIR / key[len("lean/"):]
    if key.startswith("lean/"):
        return root / "theory" / "proofs" / key
    return root / "theory" / "proofs" / "upstream" / key


def qualified_declarations(text: str) -> dict[str, tuple[str, str]]:
    """Map each top-level declaration's namespace-qualified name to (written name, kind).

    Tracks unindented `namespace`, `section` and `end` lines in comment-stripped text; a
    `_root_.` prefix drops the enclosing namespaces. Uses the same declaration pattern as the
    inventory, so it sees the same declarations.
    """
    stack: list[list[str]] = []
    found: dict[str, tuple[str, str]] = {}
    for line in strip_lean_comments(text).splitlines():
        namespace = NAMESPACE_RE.match(line)
        if namespace:
            stack.append(namespace.group(1).split("."))
            continue
        if SECTION_RE.match(line):
            stack.append([])
            continue
        if END_RE.match(line):
            if stack:
                stack.pop()
            continue
        match = DECL_RE.match(line)
        if not match:
            continue
        kind, name = match.group(1), match.group(2)
        if name.startswith("_root_."):
            qualified = name[len("_root_."):]
        else:
            qualified = ".".join([part for frame in stack for part in frame] + [name])
        found[qualified] = (name, kind)
    return found


def printed_axiom_names(text: str) -> tuple[list[str], list[str]]:
    """Return the names on `#print axioms` lines and the namespaces the report opens."""
    stripped = strip_lean_comments(text)
    opened = [name for line in OPEN_RE.findall(stripped) for name in line.split()]
    names = []
    for name in PRINT_AXIOMS_RE.findall(stripped):
        names.append(name[len("_root_."):] if name.startswith("_root_.") else name)
    return names, opened


def resolve_printed(name: str, opened: list[str], qualified: dict[str, tuple[str, str]]) -> str | None:
    if name in qualified:
        return name
    for namespace in opened:
        candidate = f"{namespace}.{name}"
        if candidate in qualified:
            return candidate
    return None


RESERVED_SUFFIX_RE = re.compile(r"^(?:eq_\d+|eq_def|congr_simp)$")
DERIVED_INSTANCE_RE = re.compile(r"^inst(?:DecidableEq|Repr|Inhabited|BEq|Hashable|Ord|Nonempty)(\w+)$")


def generated_name_ok(name: str, opened: list[str], qualified: dict[str, tuple[str, str]],
                      project: dict[str, tuple[str, str]]) -> bool:
    """True when `name` is something Lean generated, not a declaration written elsewhere (tracker #132).

    Accepted: an auxiliary whose name extends a declaration of the module (structure fields,
    constructors, recursors, `_proof_N`); a reserved equation or congruence lemma (`eq_N`, `eq_def`,
    `congr_simp`) of a declaration of any project module, which Lean adds to the environment of the
    first module that uses it; an instance made by `deriving` for a type of the module.
    """
    parts = name.split(".")
    for cut in range(len(parts) - 1, 0, -1):
        if resolve_printed(".".join(parts[:cut]), opened, qualified) is not None:
            return True
    trimmed = [part for part in parts if not re.fullmatch(r"_proof_\d+", part)]
    if len(trimmed) >= 2 and RESERVED_SUFFIX_RE.match(trimmed[-1]):
        base = trimmed[:-1]
        if base[-1] == "mk":
            base = base[:-1]
        if resolve_printed(".".join(base), opened, project) is not None:
            return True
    derived = DERIVED_INSTANCE_RE.match(trimmed[-1]) if trimmed else None
    if derived and resolve_printed(".".join(trimmed[:-1] + [derived.group(1)]), opened, qualified) is not None:
        return True
    return False


def axiom_report_errors(lean_root: Path, claim_map: dict) -> list[str]:
    """Check each module's axiom report against the claim map and the module (tracker #70)."""
    errors: list[str] = []
    listed: dict[str, list[str]] = {}
    for claim in claim_map.get("claims", []):
        for item in claim.get("declarations", []):
            names = listed.setdefault(item.get("file", ""), [])
            if item.get("name", "") not in names:
                names.append(item.get("name", ""))
    reports_seen: set[str] = set()
    modules_seen: set[str] = set()
    project: dict[str, tuple[str, str]] = {}
    if (lean_root / "Obelisk").is_dir():
        for path in sorted(lean_glob(lean_root, lean_root / "Obelisk")):
            project.update(qualified_declarations(path.read_text(encoding="utf-8")))
    on_disk = {
        f"Obelisk/{module.name}"
        for module in (lean_glob(lean_root, lean_root / "Obelisk") if (lean_root / "Obelisk").is_dir() else [])
    }
    for relative in sorted(AXIOM_REPORT_MODULES | on_disk):
        module = lean_root / relative
        report_relative = f"check/{module.stem}Axioms.lean"
        report = lean_root / report_relative
        if relative not in AXIOM_REPORT_MODULES:
            if report.is_file():
                errors.append(
                    f"Axiom report {report_relative} is not covered: add {relative} to AXIOM_REPORT_MODULES in check_proofs.py"
                )
            continue
        if not module.is_file():
            errors.append(f"Covered module {relative} is missing (AXIOM_REPORT_MODULES in check_proofs.py)")
            continue
        if not report.is_file():
            errors.append(f"Axiom report missing for covered module {relative}: {report_relative}")
            continue
        reports_seen.add(report_relative)
        modules_seen.add(relative)
        qualified = qualified_declarations(module.read_text(encoding="utf-8"))
        printed, opened = printed_axiom_names(report.read_text(encoding="utf-8"))
        covered = set()
        for name in printed:
            resolved = resolve_printed(name, opened, qualified)
            if resolved is None and relative in FULL_THEOREM_COVERAGE and generated_name_ok(name, opened, qualified, project):
                continue  # a generated auxiliary of one of the module's own declarations (tracker #132)
            if resolved is None:
                if name not in AXIOM_REPORT_FOREIGN.get(report_relative, frozenset()):
                    errors.append(f"Axiom report {report_relative} prints a name not declared in {relative}: {name}")
                continue
            covered.add(resolved)
        if relative in FULL_THEOREM_COVERAGE:
            for full, (written, kind) in sorted(qualified.items()):
                if written in listed.get(relative, []):
                    continue  # a claim-map declaration: the check below reports it, once
                if kind in ("theorem", "lemma") and full not in covered:
                    errors.append(f"Axiom report {report_relative} omits #print axioms for {kind} {full} of {relative}")
        allowed_gaps = AXIOM_REPORT_UNPRINTED.get(relative, frozenset())
        for name in listed.get(relative, []):
            targets = [full for full, (written, _kind) in qualified.items() if written == name]
            unprinted = [full for full in targets if full not in covered]
            if not targets:
                continue  # the existing "Missing declaration" check reports this
            if unprinted and name not in allowed_gaps:
                errors.append(
                    f"Axiom report {report_relative} omits #print axioms for {relative}:{name} ({', '.join(unprinted)})"
                )
            if not unprinted and name in allowed_gaps:
                errors.append(f"Stale axiom-report gap in check_proofs.py: {relative}:{name} is now printed")
        for name in sorted(allowed_gaps - set(listed.get(relative, []))):
            errors.append(f"Stale axiom-report gap in check_proofs.py: {relative}:{name} is not listed in the claim map")
        for name in sorted(AXIOM_REPORT_FOREIGN.get(report_relative, frozenset())):
            if name not in printed:
                errors.append(f"Stale foreign axiom-report line in check_proofs.py: {report_relative} no longer prints {name}")
            elif resolve_printed(name, opened, qualified) is not None:
                errors.append(f"Stale foreign axiom-report line in check_proofs.py: {name} is declared in {relative}")
    for relative in sorted(set(AXIOM_REPORT_UNPRINTED) - modules_seen):
        errors.append(f"Stale axiom-report gap in check_proofs.py: {relative} has no axiom report")
    for report_relative in sorted(set(AXIOM_REPORT_FOREIGN) - reports_seen):
        errors.append(f"Stale foreign axiom-report line in check_proofs.py: {report_relative} is not a module report")
    errors.extend(original_modules_report_errors(lean_root))
    return errors


def header_imports(text: str) -> list[str]:
    """The module names of a Lean file's header `import` lines (Lean 4 allows imports only before any other command)."""
    found: list[str] = []
    for line in strip_lean_comments(text).splitlines():
        stripped = line.strip()
        if not stripped:
            continue
        if not stripped.startswith("import "):
            break
        found.extend(stripped[len("import "):].split())
    return found


def lakefile_libs(text: str) -> tuple[list[str], list[str]]:
    """The `[[lean_lib]]` names and the `defaultTargets` of lakefile.toml (a plain reading of this project's file)."""
    libs: list[str] = []
    in_lib = False
    for line in text.splitlines():
        stripped = line.split("#", 1)[0].strip()
        if stripped.startswith("["):
            in_lib = stripped == "[[lean_lib]]"
            continue
        match = re.fullmatch(r'name\s*=\s*"([^"]+)"', stripped)
        if in_lib and match:
            libs.append(match.group(1))
    targets = re.search(r"^defaultTargets\s*=\s*\[([^\]]*)\]", text, re.MULTILINE)
    defaults = re.findall(r'"([^"]+)"', targets.group(1)) if targets else []
    return libs, defaults


def roots_errors(lean_root: Path, script_text: str) -> list[str]:
    """tracker #222: ROOTS.json, the four root files, lakefile.toml and reproduce.sh agree; every module in one group."""
    path = lean_root / ROOTS_FILE
    if not path.is_file():
        return [f"Missing {ROOTS_FILE} (theory/proofs/lean/{ROOTS_FILE}): which root lists which module"]
    try:
        roots = json.loads(path.read_text(encoding="utf-8"))
    except json.JSONDecodeError as error:
        return [f"{ROOTS_FILE} is not valid JSON: {error}"]
    errors: list[str] = []
    groups = roots.get("groups", {})
    members = roots.get("modules", {})
    if tuple(groups) != ROOT_GROUPS or tuple(members) != ROOT_GROUPS:
        return [f"{ROOTS_FILE} must name the groups {', '.join(ROOT_GROUPS)}, in that order, under 'groups' and 'modules'"]
    on_disk = sorted(path.stem for path in lean_glob(lean_root, lean_root / "Obelisk")) if (lean_root / "Obelisk").is_dir() else []
    where: dict[str, list[str]] = {}
    for group in ROOT_GROUPS:
        for module in members[group]:
            where.setdefault(module, []).append(group)
    for module in on_disk:
        found = where.get(module, [])
        if not found:
            errors.append(f"Module Obelisk/{module}.lean is in no group ({ROOTS_FILE})")
        elif len(found) > 1:
            errors.append(f"Module Obelisk/{module}.lean is in more than one group ({ROOTS_FILE}): {', '.join(found)}")
    for module in sorted(set(where) - set(on_disk)):
        errors.append(f"{ROOTS_FILE} names a missing module: Obelisk/{module}.lean")
    # review-222 finding 2: every history module says whether it carries an ended picture wholly or in part; for
    # 'part', what stands, by what record, with declarations that exist in the module.
    for module, entry in members["history"].items():
        if not isinstance(entry, dict) or entry.get("extent") not in HISTORY_EXTENTS:
            errors.append(f"{ROOTS_FILE}: history module {module} has no extent 'whole' or 'part'")
            continue
        if entry["extent"] == "part":
            if not str(entry.get("stands", "")).strip() or not str(entry.get("stands_record", "")).strip():
                errors.append(f"{ROOTS_FILE}: history module {module} is 'part' but names no 'stands' or 'stands_record'")
            source = lean_root / "Obelisk" / f"{module}.lean"
            declared = qualified_declarations(source.read_text(encoding="utf-8")) if source.is_file() else {}
            short = {full.split(f"Obelisk.{module}.", 1)[-1] for full in declared} | {w for w, _k in declared.values()}
            short |= {full.split(".", 1)[-1] for full in declared}
            names = entry.get("stands_declarations") or []
            if not names:
                errors.append(f"{ROOTS_FILE}: history module {module} is 'part' but names no declarations")
            for name in names:
                if name not in short and not any(full.endswith("." + name) for full in declared):
                    errors.append(f"{ROOTS_FILE}: history module {module} names {name} as standing, not a declaration of it")
    for module in sorted(set(roots.get("not_settled", [])) - set(members["candidate"])):
        errors.append(f"{ROOTS_FILE} lists {module} as not settled by the record but not as a candidate")

    lakefile = lean_root / "lakefile.toml"
    libs, defaults = lakefile_libs(lakefile.read_text(encoding="utf-8")) if lakefile.is_file() else ([], [])
    # lakefile.toml is a preserved, hash-pinned file: it declares the one library Obelisk, the default target. The
    # other three roots are not Lake targets; reproduce.sh builds their modules and checks each root file.
    if defaults != [DEFAULT_LIB] or DEFAULT_LIB not in libs:
        errors.append(f"lakefile.toml must keep the library {DEFAULT_LIB} as its default target (the core root)")
    if groups[DEFAULT_GROUP].get("root") != f"{DEFAULT_LIB}.lean":
        errors.append(f"{ROOTS_FILE}: the {DEFAULT_GROUP} group's root must be {DEFAULT_LIB}.lean")
    build_lines = re.findall(r"^lake build(?: ([^\n]*))?$", script_text, re.MULTILINE)
    default_built = any(line.strip() in ("", DEFAULT_LIB) for line in build_lines)
    built_modules = {token[len("Obelisk."):] for line in build_lines for token in line.split() if token.startswith("Obelisk.")}
    for group in ROOT_GROUPS:
        meta = groups[group]
        root_file = meta.get("root", "")
        if group == DEFAULT_GROUP:
            if not default_built:
                errors.append(f"reproduce.sh does not build the default root {root_file} (a line `lake build`)")
        else:
            if not re.search(rf"^lake env lean {re.escape(root_file)}\s*$", script_text, re.MULTILINE):
                errors.append(f"reproduce.sh does not check root {root_file} of group {group} (a line `lake env lean {root_file}`)")
            for module in sorted(set(members[group]) - built_modules):
                errors.append(f"reproduce.sh does not build Obelisk.{module} (group {group}) in a `lake build` line")
        target = lean_root / root_file
        if not target.is_file():
            errors.append(f"Missing root file {root_file} (group {group})")
            continue
        imports = header_imports(target.read_text(encoding="utf-8"))
        expected = {f"Obelisk.{module}" for module in members[group]}
        for name in imports:
            if name in expected:
                continue
            module = name[len("Obelisk."):] if name.startswith("Obelisk.") else name
            other = where.get(module)
            if other:
                errors.append(f"{root_file} imports {name}, which {ROOTS_FILE} puts in group {', '.join(other)}, not {group}")
            else:
                errors.append(f"{root_file} imports {name}, which is not a module of group {group} in {ROOTS_FILE}")
        for name in sorted(expected - set(imports)):
            errors.append(f"{root_file} does not import {name} (group {group} in {ROOTS_FILE})")
        if len(imports) != len(set(imports)):
            errors.append(f"{root_file} imports a module twice")

    # review-222 finding 4: the roots and reproduce.sh are generated from ROOTS.json; any other byte fails (a hand edit,
    # `exit 0`, `|| true`, a build inside `if false`, a stale script).
    # Loaded by path: check_all.py runs this checker with `python -I`, which leaves the script's folder off sys.path.
    import importlib.util
    spec = importlib.util.spec_from_file_location("lean_roots", Path(__file__).resolve().parent / "lean_roots.py")
    lean_roots = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(lean_roots)
    script_path = lean_root.parent / "reproduce.sh"
    for path, text in lean_roots.expected_files(roots).items():
        target = lean_root / path.name if path.name != "reproduce.sh" else script_path
        actual = target.read_text(encoding="utf-8") if target.is_file() else ""
        if actual != text:
            shown = "reproduce.sh" if path.name == "reproduce.sh" else path.name
            errors.append(f"{shown} is not what ROOTS.json generates (first difference at line "
                          f"{lean_roots.first_difference(actual, text)}; python3 .github/scripts/lean_roots.py --write)")

    reports = roots.get("reports", {})
    for module in on_disk:
        for report in reports.get(module, [f"check/{module}Axioms.lean"]):
            if not (lean_root / report).is_file():
                if f"Obelisk/{module}.lean" not in AXIOM_REPORT_MODULES:  # covered modules: axiom_report_errors says it
                    errors.append(f"Axiom report missing for Obelisk/{module}.lean: {report}")
            elif not re.search(rf"^report {re.escape(report)}\s*$", script_text, re.MULTILINE):
                errors.append(f"reproduce.sh does not run the axiom report of Obelisk/{module}.lean: {report}")

    # The preserved reports that import `Obelisk` need the modules they print inside the default root's import closure.
    direct = {module: [name[len("Obelisk."):] for name in header_imports((lean_root / "Obelisk" / f"{module}.lean").read_text(encoding="utf-8"))
                       if name.startswith("Obelisk.")] for module in on_disk}
    closure: set[str] = set()
    stack = list(members[DEFAULT_GROUP])
    while stack:
        module = stack.pop()
        if module in closure or module not in direct:
            continue
        closure.add(module)
        stack.extend(direct[module])
    for report, needed in PRESERVED_ROOT_REPORTS.items():
        for relative in needed:
            if Path(relative).stem not in closure:
                errors.append(f"{report} (preserved, imports {DEFAULT_LIB}) prints declarations of {relative}, "
                              f"which is not in the import closure of {DEFAULT_LIB}.lean")
    return errors


def check_project(root: Path) -> list[str]:
    errors: list[str] = []
    root = root.resolve()
    required = [
        root / "theory" / "proofs" / "README.md",
        root / "theory" / "proofs" / "PROVENANCE.md",
        root / "theory" / "proofs" / "REPRODUCTION.md",
        root / "theory" / "proofs" / "CLAIM-MAP.md",
        root / "theory" / "proofs" / "claim-map.json",
        root / "theory" / "proofs" / "reproduce.sh",
        root / "theory" / "proofs" / "upstream" / "SOURCE-MANIFEST.json",
        root / "theory" / "PROOFS.md",
        root / "theory" / "proofs" / "lean" / "lean-toolchain",
        root / "theory" / "proofs" / "lean" / "lakefile.toml",
        root / "theory" / "proofs" / "lean" / "lake-manifest.json",
    ]
    for path in required:
        if not path.is_file():
            errors.append(f"Missing required file: {path.relative_to(root)}")
    if errors:
        return errors

    provenance = (root / "theory" / "proofs" / "PROVENANCE.md").read_text(encoding="utf-8")
    if SOURCE_REPOSITORY not in provenance or SOURCE_REVISION not in provenance:
        errors.append("PROVENANCE.md does not record the canonicle source revision")
    if OBELISK_BASE not in provenance:
        errors.append("PROVENANCE.md does not record the Obelisk base revision")

    manifest_path = root / "theory" / "proofs" / "upstream" / "SOURCE-MANIFEST.json"
    if sha256(manifest_path) != SOURCE_MANIFEST_SHA256:
        errors.append("SOURCE-MANIFEST.json bytes differ from the staged manifest")
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    if manifest.get("repository") != SOURCE_REPOSITORY or manifest.get("revision") != SOURCE_REVISION:
        errors.append("SOURCE-MANIFEST.json does not name the required source revision")
    for key, meta in manifest.get("files", {}).items():
        try:
            target = manifest_target(root, key)
        except ValueError:
            errors.append(f"Unsafe manifest path: {key}")
            continue
        if not target.is_file():
            errors.append(f"Missing preserved source file: {key}")
            continue
        actual = sha256(target)
        if actual != meta.get("sha256"):
            errors.append(f"Preserved bytes differ: {key}")
        relative_key = key[len("lean/"):] if key.startswith("lean/") else ""
        if relative_key in DATED_COPY_FILES and relative_key not in UPDATED_FILES:
            copy = root / "theory" / "proofs" / "lean" / ORIGINALS_DIR / relative_key
            if not copy.is_file():
                errors.append(f"Missing dated copy of preserved file: {key}")
            elif sha256(copy) != meta.get("sha256"):
                errors.append(f"Dated copy bytes differ: {key}")
    manifest_keys = {key[len("lean/"):] for key in manifest.get("files", {}) if key.startswith("lean/")}
    if not DATED_COPY_FILES <= manifest_keys:
        errors.append("Dated copy names a file the manifest does not pin")
    originals = root / "theory" / "proofs" / "lean" / ORIGINALS_DIR
    if originals.is_dir():
        present = {path.relative_to(originals).as_posix() for path in originals.rglob("*") if path.is_file()}
        extra = sorted(present - DATED_COPY_FILES - {"README.md"})
        if extra:
            errors.append("Unexpected file in the dated copy: " + ", ".join(extra))
        if "README.md" not in present:
            errors.append(f"Dated copy has no README.md: {ORIGINALS_DIR}")
    else:
        errors.append(f"Missing dated copy of the original modules: {ORIGINALS_DIR}")

    toolchain = (root / "theory" / "proofs" / "lean" / "lean-toolchain").read_text(encoding="utf-8").strip()
    if toolchain != LEAN_TOOLCHAIN:
        errors.append(f"Unexpected Lean toolchain pin: {toolchain}")
    lakefile = (root / "theory" / "proofs" / "lean" / "lakefile.toml").read_text(encoding="utf-8")
    if 'rev = "v4.34.0"' not in lakefile:
        errors.append("lakefile.toml does not pin Mathlib v4.34.0")
    lake_manifest = json.loads((root / "theory" / "proofs" / "lean" / "lake-manifest.json").read_text(encoding="utf-8"))
    mathlib = next((pkg for pkg in lake_manifest.get("packages", []) if pkg.get("name") == "mathlib"), None)
    if mathlib is None or mathlib.get("rev") != MATHLIB_REV or mathlib.get("inputRev") != "v4.34.0":
        errors.append("lake-manifest.json does not pin the recorded Mathlib revision")

    claim_map = json.loads((root / "theory" / "proofs" / "claim-map.json").read_text(encoding="utf-8"))
    claim_text = (root / "theory" / "proofs" / "CLAIM-MAP.md").read_text(encoding="utf-8")
    lean_root = root / "theory" / "proofs" / "lean"
    listed = claim_map.get("lean_files", [])
    on_disk = {path.relative_to(lean_root).as_posix() for path in project_lean_files(lean_root)}
    if set(listed) != on_disk:
        missing = sorted(set(listed) - on_disk)
        extra = sorted(on_disk - set(listed))
        if missing:
            errors.append("Claim map names missing Lean files: " + ", ".join(missing))
        if extra:
            errors.append("Unlisted Lean files: " + ", ".join(extra))
    manifest_lean = {
        key[len("lean/"):]
        for key in manifest.get("files", {})
        if key.startswith("lean/") and key.endswith(".lean")
    }
    # Lean files added after preservation, each under a recorded Will ruling. They are not
    # preserved bytes, so they stay out of the hash-pinned manifest.
    added = claim_map.get("added_files", {})
    for relative, meta in added.items():
        if relative in manifest_lean:
            errors.append(f"Added file is a preserved manifest file: {relative}")
        if not str(meta.get("ruling", "")).strip():
            errors.append(f"Added file has no ruling: {relative}")
    if manifest_lean | set(added) != on_disk:
        errors.append("Lean files on disk do not match the preserved manifest and the added files")
    updated = claim_map.get("updated_files", {})
    if set(updated) != set(UPDATED_FILES):
        errors.append("claim-map.json updated_files does not name exactly the updated files (TC-030)")
    for relative, meta in updated.items():
        if not str(meta.get("ruling", "")).strip():
            errors.append(f"Updated file has no ruling: {relative}")
    if "history" in (root / "theory" / "proofs" / "lean" / "lakefile.toml").read_text(encoding="utf-8"):
        errors.append("lakefile.toml names the dated copy; it must stay outside the build")

    indexes: dict[str, dict[str, str]] = {}
    for relative in sorted(on_disk):
        text = (lean_root / relative).read_text(encoding="utf-8")
        indexes[relative] = declaration_index(text)
        expected = claim_map.get("inventory", {}).get(relative)
        if expected is None:
            errors.append(f"No inventory entry: {relative}")
        elif declaration_counts(text) != expected:
            errors.append(f"Declaration inventory mismatch: {relative}")
        if "axiom" in declaration_counts(text):
            errors.append(f"Axiom declaration in {relative}")
        if placeholder_findings(text):
            errors.append(f"Incomplete proof placeholder in {relative}")
        if AXIOM_RE.search(strip_lean_comments(text)):
            errors.append(f"Axiom declaration in {relative}")
        for module in IMPORT_RE.findall(text):
            root_name = module.split(".", 1)[0]
            if root_name in EXTERNAL_ROOTS:
                continue
            imported = lean_root.joinpath(*module.split(".")).with_suffix(".lean")
            tracked = TRACKED_LEAN.get(lean_root)
            if not imported.is_file():
                errors.append(f"Broken import in {relative}: {module}")
            elif tracked is not None and imported.resolve() not in tracked:
                # tracker #214, review finding 4: the module is on disk but git does not track it, so every clone of
                # this commit would have a broken import (and lake builds the draft locally); `git add` it.
                errors.append(f"Broken import in {relative}: {module} imports an untracked module; `git add` it")

    script_text = (root / "theory" / "proofs" / "reproduce.sh").read_text(encoding="utf-8")
    errors.extend(roots_errors(lean_root, script_text))

    claims = claim_map.get("claims", [])
    seen: set[str] = set()
    for claim in claims:
        identifier = claim.get("id", "")
        status = claim.get("status", "")
        summary = claim.get("summary", "")
        seen.add(identifier)
        if status not in ALLOWED_STATUS:
            errors.append(f"Unknown claim status: {identifier}")
        if identifier == "h1" and status == "proved":
            errors.append(f"{identifier} is marked proved")
        if identifier == "circle-segment" and {
            "file": "Obelisk/CircleSegment.lean", "name": "interior_share_single", "kind": "theorem"
        } not in claim.get("declarations", []):
            errors.append("circle-segment omits its final theorem")
        if identifier not in claim_text or summary not in claim_text:
            errors.append(f"CLAIM-MAP.md does not carry claim {identifier}")
        declared_files = {item.get("file", "") for item in claim.get("declarations", [])}
        if declared_files & set(added) and not claim.get("assumptions"):
            errors.append(f"Claim {identifier} on an added file lists no assumptions")
        for item in claim.get("declarations", []):
            relative = item.get("file", "")
            name = item.get("name", "")
            kind = item.get("kind", "")
            found = indexes.get(relative, {}).get(name)
            if found is None:
                errors.append(f"Missing declaration {relative}:{name}")
            elif found != kind:
                errors.append(f"Declaration kind mismatch for {name}: {found} != {kind}")
            if name not in claim_text:
                errors.append(f"CLAIM-MAP.md omits declaration {name}")

    for identifier, (status, phrase) in REQUIRED_CLAIMS.items():
        matches = [claim for claim in claims if claim.get("id") == identifier]
        if len(matches) != 1:
            errors.append(f"Required claim missing or duplicated: {identifier}")
            continue
        claim = matches[0]
        if claim.get("status") != status:
            errors.append(f"{identifier} status is {claim.get('status')}, required {status}")
        summary = claim.get("summary", "")
        if phrase not in summary or phrase not in claim_text:
            errors.append(f"{identifier} does not keep the required limit: {phrase}")
    for constraint in claim_map.get("source_must_not_contain", []):
        relative = constraint["file"]
        text = (lean_root / relative).read_text(encoding="utf-8")
        if constraint["text"] in text:
            errors.append(f"{relative} contains forbidden text: {constraint['text']}")

    script = (root / "theory" / "proofs" / "reproduce.sh").read_text(encoding="utf-8")
    circle_report = lean_root / "check" / "CircleSegmentAxioms.lean"
    report_text = strip_lean_comments(circle_report.read_text(encoding="utf-8")) if circle_report.is_file() else ""
    for required in (
        "import Obelisk.CircleSegment",
        "#print axioms Obelisk.Interior.interior_share_single",
    ):
        if required not in report_text:
            errors.append(f"CircleSegment axiom report omits {required}")
    if "\nreport check/CircleSegmentAxioms.lean\n" not in script:
        errors.append("reproduce.sh does not run the CircleSegment axiom report")
    for phrase in ("lake build", "lake exe cache get", "not a cold compile"):
        if phrase not in script:
            errors.append(f"reproduce.sh does not disclose: {phrase}")
    reproduction = (root / "theory" / "proofs" / "REPRODUCTION.md").read_text(encoding="utf-8")
    for phrase in ("lake exe cache get", "not a cold compile", "sh theory/proofs/reproduce.sh"):
        if phrase not in reproduction:
            errors.append(f"REPRODUCTION.md does not disclose: {phrase}")
    if "proofs/README.md" not in (root / "theory" / "PROOFS.md").read_text(encoding="utf-8"):
        errors.append("theory/PROOFS.md does not link to the proofs entrypoint")
    errors.extend(axiom_report_errors(lean_root, claim_map))
    return errors


def main() -> int:
    root = Path(__file__).resolve().parents[2]
    errors = check_project(root)
    if errors:
        print("\n".join(errors), file=sys.stderr)
        print(f"FAIL: {len(errors)} proof-structure error(s)", file=sys.stderr)
        return 1
    print("PASS: preserved Lean sources, claim map, imports, and proof placeholders")
    print("This check does not compile Lean and does not establish empirical validity.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
