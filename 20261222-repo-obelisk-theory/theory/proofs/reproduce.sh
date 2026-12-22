#!/bin/sh
# SPDX-License-Identifier: MIT
# Reproduce the Obelisk Lean build from theory/proofs/lean (tracker #222 layout, 2026-11-14).
#
# GENERATED from theory/proofs/lean/ROOTS.json by .github/scripts/lean_roots.py; do not edit by hand.
# .github/scripts/check_proofs.py regenerates this file and fails if it differs by one byte.
#
# Four roots, one per group of ROOTS.json: Obelisk.lean (core, the default target `lake build`),
# ObeliskInstrument.lean, ObeliskCandidates.lean and ObeliskHistory.lean. Every module under Obelisk/
# is listed in exactly one root. The preserved lakefile.toml (hash-pinned) declares only the library
# Obelisk, so for the other three roots this script builds the group's modules with one
# `lake build Obelisk.<M> ...` and then checks the root file with `lake env lean <root>`. Then it runs
# every module's axiom report, grouped and labelled by group, then the dependency audit, and last the
# axiom gate: it fails if any report names an axiom other than propext, Classical.choice and
# Quot.sound, or names sorryAx. Being built here means compiled and axiom-checked; it adopts nothing.
#
# Downloads: this script runs no download command. It never runs `lake exe cache get` (that downloads
# prebuilt Mathlib oleans; it is not a cold compile of Mathlib) or `lake update`. Before any build it
# checks that every package pinned in lake-manifest.json is present under .lake/packages and, where git
# metadata exists, checked out at the pinned revision, and stops with a message otherwise. It cannot
# otherwise constrain what Lake does. A cold dependency rebuild is `lake build` with the pinned package
# sources present and no prebuilt oleans; it takes hours.

set -eu
cd "$(dirname "$0")/lean"

for tool in lake lean python3 git; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "$tool must be on PATH. The Lean pin is lean-toolchain." >&2
    exit 1
  fi
done

echo "lean: $(lean --version)"
echo "lake: $(lake --version)"
echo "commit: $(git rev-parse HEAD)"
echo "worktree status (git status --porcelain, empty when clean):"
git status --porcelain
echo "end of worktree status"
if [ -n "${OBELISK_FETCH_CACHE:-}" ]; then
  echo "olean-cache: OBELISK_FETCH_CACHE is set and ignored; this script never runs lake exe cache get."
else
  echo "olean-cache: not fetched. lake exe cache get is never run here; lake build uses the oleans already in .lake, or compiles from source."
fi
python3 - <<'PINS'
import json, os, subprocess, sys
manifest = json.load(open("lake-manifest.json", encoding="utf-8"))
base = manifest.get("packagesDir", ".lake/packages")
bad = []
for package in manifest.get("packages", []):
    name, rev = package["name"], package.get("rev", "")
    path = os.path.join(base, package.get("dir") or name) if package.get("type") != "path" else package.get("dir", "")
    if not os.path.isdir(path):
        bad.append(f"{name}: absent ({path})")
        continue
    if os.path.exists(os.path.join(path, ".git")):
        head = subprocess.run(["git", "-C", path, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip()
        if head != rev:
            bad.append(f"{name}: at {head or 'unknown'}, pinned {rev}")
            continue
        print(f"package {name}: present at the pinned revision {rev}")
    else:
        print(f"package {name}: present; no git metadata, lake-manifest.json remains the pin ({rev})")
if bad:
    print("package-tree: a pinned package is missing or at another revision. This script does not download; "
          "put the packages of lake-manifest.json at their pinned revisions in .lake/packages first.", file=sys.stderr)
    for line in bad:
        print("  " + line, file=sys.stderr)
    sys.exit(1)
PINS

REPORTS="$(mktemp "${TMPDIR:-/tmp}/obelisk-axiom-reports.XXXXXX")"
trap 'rm -f "$REPORTS"' EXIT
report() {
  out="$(lake env lean "$1" 2>&1)" || { printf '%s\n' "$out"; echo "axiom-report failed: $1" >&2; exit 1; }
  printf '%s\n' "$out"
  printf '%s\n' "$out" >> "$REPORTS"
}

echo "== roots: building the four roots (ROOTS.json) =="
echo "project-build [core]: lake build (the default target, root Obelisk.lean, 10 modules listed)"
lake build
echo "project-build [instrument]: lake build of the 9 modules listed in ObeliskInstrument.lean"
lake build Obelisk.CoupledMemory Obelisk.ReplyConservation Obelisk.ReplyCount Obelisk.RoundTheAxis Obelisk.Trunk Obelisk.WholeSystem Obelisk.WholeSystemExistence Obelisk.WholeSystemFlow Obelisk.WholeSystemRuns
echo "root-check [instrument]: lake env lean ObeliskInstrument.lean"
lake env lean ObeliskInstrument.lean
echo "project-build [candidate]: lake build of the 57 modules listed in ObeliskCandidates.lean"
lake build Obelisk.AnyMedium Obelisk.ArrivalProfile Obelisk.ArrivalShare Obelisk.BalancedOrDriven Obelisk.CandidateLawFacts Obelisk.CastGeometry Obelisk.CheckBalancedLoops Obelisk.CheckLoopSwitch Obelisk.CheckRoundTrip Obelisk.CheckStoreMemoryMedium Obelisk.CheckWavesInsideCone Obelisk.ConeField Obelisk.ConeFlow Obelisk.ConeFolds Obelisk.ConeLitState Obelisk.ConeSwitch Obelisk.ConeWithStores Obelisk.DepartureMeasures Obelisk.DriftDiffusion Obelisk.DriftDiffusionConvergence Obelisk.FieldReadings Obelisk.FieldWave Obelisk.FixedCells Obelisk.FoldBridge Obelisk.FoldClosure Obelisk.HiddenInformation Obelisk.InteriorDynamics Obelisk.InteriorStore Obelisk.KeepsTime Obelisk.LandingKernel Obelisk.LatticeDynamics Obelisk.LitPatchRests Obelisk.MarginFacts Obelisk.MediumWalk Obelisk.MemoryDivide Obelisk.OutAndBack Obelisk.OutsideComplexity Obelisk.PersuasionCoupling Obelisk.PixelNodes Obelisk.PlaceLattice Obelisk.ProductReply Obelisk.RecordSharpenings Obelisk.RectangleSplit Obelisk.RightAngleLaw Obelisk.ShadowKernel Obelisk.ShapeNearSwitch Obelisk.SignalNoise Obelisk.StaleFactspace Obelisk.StokesCone Obelisk.StoreRestRise Obelisk.StoresRoundTheAxis Obelisk.SurfaceBook Obelisk.SurfaceLoop Obelisk.TheWall Obelisk.TwoPartState Obelisk.WaveOnLattice Obelisk.WaveToFlow
echo "root-check [candidate]: lake env lean ObeliskCandidates.lean"
lake env lean ObeliskCandidates.lean
echo "project-build [history]: lake build of the 34 modules listed in ObeliskHistory.lean"
lake build Obelisk.Aperture Obelisk.Arrangement Obelisk.Attraction Obelisk.Boundary Obelisk.CellAdmissibility Obelisk.CellRules Obelisk.Cells Obelisk.CircleSegment Obelisk.ConeDynamics Obelisk.Consequences Obelisk.ContentLink Obelisk.CylinderModel Obelisk.DiminishingReturns Obelisk.Expressionspace Obelisk.FactSaturation Obelisk.FiniteSandwich Obelisk.GatedSlide Obelisk.Heredity Obelisk.InsideInfluence Obelisk.InsideToOutside Obelisk.Interior Obelisk.LevelMotionFacts Obelisk.Lipschitz Obelisk.MoveKinds Obelisk.NeverRaisesInstances Obelisk.ReachInSweep Obelisk.RelDeparture Obelisk.RelDepartureRecovery Obelisk.SlideLaw Obelisk.VersionCandidates Obelisk.VersionReadings2 Obelisk.WedgeLorentz Obelisk.Wedges Obelisk.WeekFacts
echo "root-check [history]: lake env lean ObeliskHistory.lean"
lake env lean ObeliskHistory.lean

echo "== group core: axiom reports of the 10 modules listed in Obelisk.lean =="
echo "axiom-report [core] ArrowRate: check/ArrowRateAxioms.lean"
report check/ArrowRateAxioms.lean
echo "axiom-report [core] ConeMirror: check/ConeMirrorAxioms.lean"
report check/ConeMirrorAxioms.lean
echo "axiom-report [core] ConeStateSpace: check/ConeStateSpaceAxioms.lean"
report check/ConeStateSpaceAxioms.lean
echo "axiom-report [core] Core: check/CellEraUpdateAxioms.lean (every declaration of the seven original modules, TC-030; Interior among them is in the history group)"
report check/CellEraUpdateAxioms.lean
echo "axiom-report [core] Core: check/Axioms.lean (preserved upstream report; imports Obelisk)"
report check/Axioms.lean
echo "axiom-report [core] FoldCondition: check/FoldConditionAxioms.lean"
report check/FoldConditionAxioms.lean

echo "== group instrument: axiom reports of the 9 modules listed in ObeliskInstrument.lean =="
echo "axiom-report [instrument] CoupledMemory: check/CoupledMemoryAxioms.lean"
report check/CoupledMemoryAxioms.lean
echo "axiom-report [instrument] ReplyConservation: check/ReplyConservationAxioms.lean"
report check/ReplyConservationAxioms.lean
echo "axiom-report [instrument] ReplyCount: check/ReplyCountAxioms.lean"
report check/ReplyCountAxioms.lean
echo "axiom-report [instrument] RoundTheAxis: check/RoundTheAxisAxioms.lean"
report check/RoundTheAxisAxioms.lean
echo "axiom-report [instrument] Trunk: check/TrunkAxioms.lean (also checks by rfl that the trunk's restated definitions equal their originals; it imports Obelisk.ArrowRate)"
report check/TrunkAxioms.lean
echo "axiom-report [instrument] WholeSystem: check/WholeSystemAxioms.lean"
report check/WholeSystemAxioms.lean
echo "axiom-report [instrument] WholeSystemExistence: check/WholeSystemExistenceAxioms.lean"
report check/WholeSystemExistenceAxioms.lean
echo "axiom-report [instrument] WholeSystemFlow: check/WholeSystemFlowAxioms.lean"
report check/WholeSystemFlowAxioms.lean
echo "axiom-report [instrument] WholeSystemRuns: check/WholeSystemRunsAxioms.lean"
report check/WholeSystemRunsAxioms.lean

echo "== group candidate: axiom reports of the 57 modules listed in ObeliskCandidates.lean =="
echo "axiom-report [candidate] AnyMedium: check/AnyMediumAxioms.lean"
report check/AnyMediumAxioms.lean
echo "axiom-report [candidate] ArrivalProfile: check/ArrivalProfileAxioms.lean"
report check/ArrivalProfileAxioms.lean
echo "axiom-report [candidate] ArrivalShare: check/ArrivalShareAxioms.lean"
report check/ArrivalShareAxioms.lean
echo "axiom-report [candidate] BalancedOrDriven: check/BalancedOrDrivenAxioms.lean"
report check/BalancedOrDrivenAxioms.lean
echo "axiom-report [candidate] CandidateLawFacts: check/CandidateLawFactsAxioms.lean"
report check/CandidateLawFactsAxioms.lean
echo "axiom-report [candidate] CastGeometry: check/CastGeometryAxioms.lean"
report check/CastGeometryAxioms.lean
echo "axiom-report [candidate] CheckBalancedLoops: check/CheckBalancedLoopsAxioms.lean"
report check/CheckBalancedLoopsAxioms.lean
echo "axiom-report [candidate] CheckLoopSwitch: check/CheckLoopSwitchAxioms.lean"
report check/CheckLoopSwitchAxioms.lean
echo "axiom-report [candidate] CheckRoundTrip: check/CheckRoundTripAxioms.lean"
report check/CheckRoundTripAxioms.lean
echo "axiom-report [candidate] CheckStoreMemoryMedium: check/CheckStoreMemoryMediumAxioms.lean"
report check/CheckStoreMemoryMediumAxioms.lean
echo "axiom-report [candidate] CheckWavesInsideCone: check/CheckWavesInsideConeAxioms.lean"
report check/CheckWavesInsideConeAxioms.lean
echo "axiom-report [candidate] ConeField: check/ConeFieldAxioms.lean"
report check/ConeFieldAxioms.lean
echo "axiom-report [candidate] ConeFlow: check/ConeFlowAxioms.lean"
report check/ConeFlowAxioms.lean
echo "axiom-report [candidate] ConeFolds: check/ConeFoldsAxioms.lean"
report check/ConeFoldsAxioms.lean
echo "axiom-report [candidate] ConeLitState: check/ConeLitStateAxioms.lean"
report check/ConeLitStateAxioms.lean
echo "axiom-report [candidate] ConeSwitch: check/ConeSwitchAxioms.lean"
report check/ConeSwitchAxioms.lean
echo "axiom-report [candidate] ConeWithStores: check/ConeWithStoresAxioms.lean"
report check/ConeWithStoresAxioms.lean
echo "axiom-report [candidate] DepartureMeasures: check/DepartureMeasuresAxioms.lean"
report check/DepartureMeasuresAxioms.lean
echo "axiom-report [candidate] DriftDiffusion: check/DriftDiffusionAxioms.lean"
report check/DriftDiffusionAxioms.lean
echo "axiom-report [candidate] DriftDiffusionConvergence: check/DriftDiffusionConvergenceAxioms.lean"
report check/DriftDiffusionConvergenceAxioms.lean
echo "axiom-report [candidate] FieldReadings: check/FieldReadingsAxioms.lean"
report check/FieldReadingsAxioms.lean
echo "axiom-report [candidate] FieldWave: check/FieldWaveAxioms.lean"
report check/FieldWaveAxioms.lean
echo "axiom-report [candidate] FixedCells: check/FixedCellsAxioms.lean"
report check/FixedCellsAxioms.lean
echo "axiom-report [candidate] FoldBridge: check/FoldBridgeAxioms.lean"
report check/FoldBridgeAxioms.lean
echo "axiom-report [candidate] FoldClosure: check/FoldClosureAxioms.lean"
report check/FoldClosureAxioms.lean
echo "axiom-report [candidate] HiddenInformation: check/HiddenInformationAxioms.lean"
report check/HiddenInformationAxioms.lean
echo "axiom-report [candidate] InteriorDynamics: check/InteriorDynamicsAxioms.lean"
report check/InteriorDynamicsAxioms.lean
echo "axiom-report [candidate] InteriorStore: check/InteriorStoreAxioms.lean"
report check/InteriorStoreAxioms.lean
echo "axiom-report [candidate] KeepsTime: check/KeepsTimeAxioms.lean"
report check/KeepsTimeAxioms.lean
echo "axiom-report [candidate] LandingKernel: check/LandingKernelAxioms.lean"
report check/LandingKernelAxioms.lean
echo "axiom-report [candidate] LatticeDynamics: check/LatticeDynamicsAxioms.lean"
report check/LatticeDynamicsAxioms.lean
echo "axiom-report [candidate] LitPatchRests: check/LitPatchRestsAxioms.lean"
report check/LitPatchRestsAxioms.lean
echo "axiom-report [candidate] MarginFacts: check/MarginFactsAxioms.lean"
report check/MarginFactsAxioms.lean
echo "axiom-report [candidate] MediumWalk: check/MediumWalkAxioms.lean"
report check/MediumWalkAxioms.lean
echo "axiom-report [candidate] MemoryDivide: check/MemoryDivideAxioms.lean"
report check/MemoryDivideAxioms.lean
echo "axiom-report [candidate] OutAndBack: check/OutAndBackAxioms.lean"
report check/OutAndBackAxioms.lean
echo "axiom-report [candidate] OutsideComplexity: check/OutsideComplexityAxioms.lean"
report check/OutsideComplexityAxioms.lean
echo "axiom-report [candidate] PersuasionCoupling: check/PersuasionCouplingAxioms.lean"
report check/PersuasionCouplingAxioms.lean
echo "axiom-report [candidate] PixelNodes: check/PixelNodesAxioms.lean"
report check/PixelNodesAxioms.lean
echo "axiom-report [candidate] PlaceLattice: check/PlaceLatticeAxioms.lean"
report check/PlaceLatticeAxioms.lean
echo "axiom-report [candidate] ProductReply: check/ProductReplyAxioms.lean"
report check/ProductReplyAxioms.lean
echo "axiom-report [candidate] RecordSharpenings: check/RecordSharpeningsAxioms.lean"
report check/RecordSharpeningsAxioms.lean
echo "axiom-report [candidate] RectangleSplit: check/RectangleSplitAxioms.lean"
report check/RectangleSplitAxioms.lean
echo "axiom-report [candidate] RightAngleLaw: check/RightAngleLawAxioms.lean"
report check/RightAngleLawAxioms.lean
echo "axiom-report [candidate] ShadowKernel: check/ShadowKernelAxioms.lean"
report check/ShadowKernelAxioms.lean
echo "axiom-report [candidate] ShapeNearSwitch: check/ShapeNearSwitchAxioms.lean"
report check/ShapeNearSwitchAxioms.lean
echo "axiom-report [candidate] SignalNoise: check/SignalNoiseAxioms.lean"
report check/SignalNoiseAxioms.lean
echo "axiom-report [candidate] StaleFactspace: check/StaleFactspaceAxioms.lean"
report check/StaleFactspaceAxioms.lean
echo "axiom-report [candidate] StokesCone: check/StokesConeAxioms.lean"
report check/StokesConeAxioms.lean
echo "axiom-report [candidate] StoreRestRise: check/StoreRestRiseAxioms.lean"
report check/StoreRestRiseAxioms.lean
echo "axiom-report [candidate] StoresRoundTheAxis: check/StoresRoundTheAxisAxioms.lean"
report check/StoresRoundTheAxisAxioms.lean
echo "axiom-report [candidate] SurfaceBook: check/SurfaceBookAxioms.lean"
report check/SurfaceBookAxioms.lean
echo "axiom-report [candidate] SurfaceLoop: check/SurfaceLoopAxioms.lean"
report check/SurfaceLoopAxioms.lean
echo "axiom-report [candidate] TheWall: check/TheWallAxioms.lean"
report check/TheWallAxioms.lean
echo "axiom-report [candidate] TwoPartState: check/TwoPartStateAxioms.lean"
report check/TwoPartStateAxioms.lean
echo "axiom-report [candidate] WaveOnLattice: check/WaveOnLatticeAxioms.lean"
report check/WaveOnLatticeAxioms.lean
echo "axiom-report [candidate] WaveToFlow: check/WaveToFlowAxioms.lean"
report check/WaveToFlowAxioms.lean

echo "== group history: axiom reports of the 34 modules listed in ObeliskHistory.lean =="
echo "axiom-report [history] Aperture: check/ApertureAxioms.lean"
report check/ApertureAxioms.lean
echo "axiom-report [history] Arrangement: check/ArrangementAxioms.lean"
report check/ArrangementAxioms.lean
echo "axiom-report [history] Attraction: check/AttractionAxioms.lean"
report check/AttractionAxioms.lean
echo "axiom-report [history] Boundary: check/BoundaryAxioms.lean"
report check/BoundaryAxioms.lean
echo "axiom-report [history] CellAdmissibility: check/CellAdmissibilityAxioms.lean"
report check/CellAdmissibilityAxioms.lean
echo "axiom-report [history] CellRules: check/CellRulesAxioms.lean"
report check/CellRulesAxioms.lean
echo "axiom-report [history] Cells: check/CellsAxioms.lean"
report check/CellsAxioms.lean
echo "axiom-report [history] CircleSegment: check/CircleSegmentAxioms.lean"
report check/CircleSegmentAxioms.lean
echo "axiom-report [history] ConeDynamics: check/ConeDynamicsAxioms.lean"
report check/ConeDynamicsAxioms.lean
echo "axiom-report [history] Consequences: check/ConsequencesAxioms.lean"
report check/ConsequencesAxioms.lean
echo "axiom-report [history] ContentLink: check/ContentLinkAxioms.lean"
report check/ContentLinkAxioms.lean
echo "axiom-report [history] CylinderModel: check/CylinderModelAxioms.lean"
report check/CylinderModelAxioms.lean
echo "axiom-report [history] DiminishingReturns: check/DiminishingReturnsAxioms.lean"
report check/DiminishingReturnsAxioms.lean
echo "axiom-report [history] Expressionspace: check/ExpressionspaceAxioms.lean"
report check/ExpressionspaceAxioms.lean
echo "axiom-report [history] FactSaturation: check/FactSaturationAxioms.lean"
report check/FactSaturationAxioms.lean
echo "axiom-report [history] FiniteSandwich: check/FiniteSandwichAxioms.lean"
report check/FiniteSandwichAxioms.lean
echo "axiom-report [history] GatedSlide: check/GatedSlideAxioms.lean"
report check/GatedSlideAxioms.lean
echo "axiom-report [history] Heredity: check/HeredityAxioms.lean"
report check/HeredityAxioms.lean
echo "axiom-report [history] InsideInfluence: check/InsideInfluenceAxioms.lean"
report check/InsideInfluenceAxioms.lean
echo "axiom-report [history] InsideToOutside: check/InsideToOutsideAxioms.lean"
report check/InsideToOutsideAxioms.lean
echo "axiom-report [history] Interior: check/InteriorAxioms.lean (preserved upstream report; imports Obelisk, whose import closure must contain Interior)"
report check/InteriorAxioms.lean
echo "axiom-report [history] LevelMotionFacts: check/LevelMotionFactsAxioms.lean"
report check/LevelMotionFactsAxioms.lean
echo "axiom-report [history] Lipschitz: check/LipschitzAxioms.lean"
report check/LipschitzAxioms.lean
echo "axiom-report [history] MoveKinds: check/MoveKindsAxioms.lean"
report check/MoveKindsAxioms.lean
echo "axiom-report [history] NeverRaisesInstances: check/NeverRaisesInstancesAxioms.lean"
report check/NeverRaisesInstancesAxioms.lean
echo "axiom-report [history] ReachInSweep: check/ReachInSweepAxioms.lean"
report check/ReachInSweepAxioms.lean
echo "axiom-report [history] RelDeparture: check/RelDepartureAxioms.lean"
report check/RelDepartureAxioms.lean
echo "axiom-report [history] RelDepartureRecovery: check/RelDepartureRecoveryAxioms.lean"
report check/RelDepartureRecoveryAxioms.lean
echo "axiom-report [history] SlideLaw: check/SlideLawAxioms.lean"
report check/SlideLawAxioms.lean
echo "axiom-report [history] VersionCandidates: check/VersionCandidatesAxioms.lean"
report check/VersionCandidatesAxioms.lean
echo "axiom-report [history] VersionReadings2: check/VersionReadings2Axioms.lean"
report check/VersionReadings2Axioms.lean
echo "axiom-report [history] WedgeLorentz: check/WedgeLorentzAxioms.lean"
report check/WedgeLorentzAxioms.lean
echo "axiom-report [history] Wedges: check/WedgesAxioms.lean"
report check/WedgesAxioms.lean
echo "axiom-report [history] WeekFacts: check/WeekFactsAxioms.lean"
report check/WeekFactsAxioms.lean

echo "dependency-audit: check/RuledOutBasesAudit.lean (tracker #144): the modules it lists rest on no basis since ruled out"
lake env lean check/RuledOutBasesAudit.lean

echo "axiom-gate: every #print axioms result above names only propext, Classical.choice and Quot.sound, and none names sorryAx"
python3 - "$REPORTS" <<'GATE'
import re, sys
text = open(sys.argv[1], encoding="utf-8").read()
flat = re.sub(r"\s+", " ", text)
standard = {"propext", "Classical.choice", "Quot.sound"}
results = re.findall(r"depends on axioms: \[([^\]]*)\]", flat)
none = len(re.findall(r"does not depend on any axioms", flat))
bad = sorted({a.strip() for r in results for a in r.split(",") if a.strip()} - standard)
if "sorryAx" in text:
    bad.append("sorryAx")
print(f"axiom-gate: {len(results) + none} results ({len(results)} with axioms, {none} with none); other axioms: {bad or 'none'}")
sys.exit(1 if bad or not (results or none) else 0)
GATE
echo "reproduce: done"
