#!/bin/bash
# go.sh LETTER PREV... : build part LETTER on the earlier parts
S=<scratch>/shape; L=$1; shift
( [ $# = 0 ] && cat $S/a.lean || { for p in $@; do echo "import Shape$p"; done; echo 'open Finset Filter Topology
set_option linter.unusedSectionVars false
namespace Shape
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M] {F : Frame M} {w P R : M → ℝ}'; cat $S/$(echo $L | tr A-Z a-z).lean; }; echo "end Shape") > $S/ol/Shape$L.lean
$S/dev.sh olean Shape$L 2>&1
