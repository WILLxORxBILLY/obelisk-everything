#!/bin/sh
# SPDX-License-Identifier: MIT
# Reproduce the Obelisk Lean build from proofs/lean.
# `lake exe cache get` reuses Mathlib's prebuilt oleans for the pinned revision.
# That step is not a cold compile of Mathlib. `lake build` then compiles this
# project's Lean sources. A cold dependency rebuild is `lake build` without
# `lake exe cache get`, after a fetch of the pinned package sources.

set -eu
cd "$(dirname "$0")/lean"

if ! command -v lake >/dev/null 2>&1 || ! command -v lean >/dev/null 2>&1; then
  echo "lake and lean must be on PATH. The pin is lean-toolchain." >&2
  exit 1
fi

echo "lean: $(lean --version)"
echo "lake: $(lake --version)"
if [ -d .lake/packages/mathlib ]; then
  echo "package-tree: present before this command"
  if [ -d .lake/packages/mathlib/.git ]; then
    echo "mathlib rev: $(git -C .lake/packages/mathlib rev-parse HEAD)"
  else
    echo "mathlib rev: git metadata is absent; lake-manifest.json remains the pin"
  fi
else
  echo "package-tree: absent; lake will fetch the revisions in lake-manifest.json"
fi
echo "olean-cache: lake exe cache get reuses prebuilt oleans for the pinned Mathlib revision. This is not a cold compile of Mathlib."
lake exe cache get
echo "project-build: compiling Obelisk from proofs/lean"
lake build
echo "axiom-report: check/Axioms.lean"
lake env lean check/Axioms.lean
echo "axiom-report: check/InteriorAxioms.lean"
lake env lean check/InteriorAxioms.lean
echo "project-build: compiling the added consequences module (not imported by the preserved Obelisk.lean)"
lake build Obelisk.Consequences
echo "axiom-report: check/ConsequencesAxioms.lean"
lake env lean check/ConsequencesAxioms.lean
echo "project-build: compiling the added single-expression circle-segment module"
lake build Obelisk.CircleSegment
echo "axiom-report: check/CircleSegmentAxioms.lean"
lake env lean check/CircleSegmentAxioms.lean
echo "project-build: compiling the added sharp-Lipschitz module"
lake build Obelisk.Lipschitz
echo "axiom-report: check/LipschitzAxioms.lean"
lake env lean check/LipschitzAxioms.lean
echo "project-build: compiling the added relative-departure module"
lake build Obelisk.RelDeparture
echo "axiom-report: check/RelDepartureAxioms.lean"
lake env lean check/RelDepartureAxioms.lean
echo "project-build: compiling the added aperture module"
lake build Obelisk.Aperture
echo "axiom-report: check/ApertureAxioms.lean"
lake env lean check/ApertureAxioms.lean
echo "project-build: compiling the added joint-share arrangement module"
lake build Obelisk.Arrangement
echo "axiom-report: check/ArrangementAxioms.lean"
lake env lean check/ArrangementAxioms.lean
echo "project-build: compiling the added diminishing-returns module"
lake build Obelisk.DiminishingReturns
echo "axiom-report: check/DiminishingReturnsAxioms.lean"
lake env lean check/DiminishingReturnsAxioms.lean
echo "project-build: compiling the added finite-sandwich declaration"
lake build Obelisk.FiniteSandwich
echo "axiom-report: check/FiniteSandwichAxioms.lean"
lake env lean check/FiniteSandwichAxioms.lean
echo "project-build: compiling the added relative-departure recovery module"
lake build Obelisk.RelDepartureRecovery
echo "axiom-report: check/RelDepartureRecoveryAxioms.lean"
lake env lean check/RelDepartureRecoveryAxioms.lean
echo "project-build: compiling the added boundary module"
lake build Obelisk.Boundary
echo "axiom-report: check/BoundaryAxioms.lean"
lake env lean check/BoundaryAxioms.lean
echo "project-build: compiling the added cell module (TC-020)"
lake build Obelisk.Cells
echo "axiom-report: check/CellsAxioms.lean"
lake env lean check/CellsAxioms.lean
echo "project-build: compiling the added cell drawing-rule module"
lake build Obelisk.CellRules
echo "axiom-report: check/CellRulesAxioms.lean"
lake env lean check/CellRulesAxioms.lean
echo "project-build: compiling this week's candidate-rule facts (tracker #23)"
lake build Obelisk.WeekFacts
echo "axiom-report: check/WeekFactsAxioms.lean"
lake env lean check/WeekFactsAxioms.lean
echo "project-build: compiling the never-raises instances for the tent, sector and sweep (tracker #42)"
lake build Obelisk.NeverRaisesInstances
echo "axiom-report: check/NeverRaisesInstancesAxioms.lean"
lake env lean check/NeverRaisesInstancesAxioms.lean
echo "project-build: compiling the heredity module (tracker #51)"
lake build Obelisk.Heredity
echo "axiom-report: check/HeredityAxioms.lean"
lake env lean check/HeredityAxioms.lean
echo "project-build: compiling the cell-admissibility module (tracker #59)"
lake build Obelisk.CellAdmissibility
echo "axiom-report: check/CellAdmissibilityAxioms.lean"
lake env lean check/CellAdmissibilityAxioms.lean
echo "project-build: compiling the wedges module (tracker #66)"
lake build Obelisk.Wedges
echo "axiom-report: check/WedgesAxioms.lean"
lake env lean check/WedgesAxioms.lean
echo "project-build: compiling the attraction module (tracker #72)"
lake build Obelisk.Attraction
echo "axiom-report: check/AttractionAxioms.lean"
lake env lean check/AttractionAxioms.lean
echo "project-build: compiling the reach-in-sweep module (tracker #80, TC-025)"
lake build Obelisk.ReachInSweep
echo "axiom-report: check/ReachInSweepAxioms.lean"
lake env lean check/ReachInSweepAxioms.lean
