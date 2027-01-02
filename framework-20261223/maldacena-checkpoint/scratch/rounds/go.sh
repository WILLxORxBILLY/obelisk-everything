#!/bin/bash
# go.sh LETTER PREV...
S=<scratch>; L=$1; shift
imports="import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Algebra.Order.LiminfLimsup
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.Sequences
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic"
( [ $# = 0 ] && echo "$imports" || for p in $@; do echo "import R$p"; done
echo 'open Finset Filter Topology
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace Rounds
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M]'
[ $# = 0 ] || echo 'variable {F : Frame M} {K : Finset M} {x : M → ℝ} {κ : ℝ}'
cat $S/rounds/r$L.lean; echo "end Rounds") > $S/shape/ol/R$L.lean
$S/shape/dev.sh olean R$L 2>&1
