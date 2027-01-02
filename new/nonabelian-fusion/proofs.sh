#!/bin/sh
set -eu
cd "$(dirname "$0")"
pin=fc4f59e577feb1a4956671bc04ac18aaaf8cd842
case "$(lean --version)" in *'version 4.36.0,'*) ;; *) echo "Lean 4.36.0 required" >&2; exit 1;; esac
if [ -z "${MATHLIB_DIR:-}" ]; then
  MATHLIB_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/obelisk-mathlib-$pin"
  if [ ! -d "$MATHLIB_DIR" ]; then
    git clone --depth=1 --branch v4.36.0 https://github.com/leanprover-community/mathlib4.git "$MATHLIB_DIR" >&2
  fi
fi
test "$(git -C "$MATHLIB_DIR" rev-parse HEAD)" = "$pin"
test -z "$(git -C "$MATHLIB_DIR" status --porcelain --untracked-files=no)"
echo "Mathlib $pin"
if [ "${MATHLIB_OFFLINE:-0}" != 1 ]; then
  (cd "$MATHLIB_DIR" && lake exe cache get Mathlib/Analysis/InnerProductSpace/Basic.lean Mathlib/Analysis/InnerProductSpace/Projection/FiniteDimensional.lean \
   Mathlib/Topology/Instances/Matrix.lean Mathlib/Topology/Connected/Clopen.lean Mathlib/Topology/Order/IntermediateValue.lean \
   Mathlib/Algebra/Polynomial/BigOperators.lean Mathlib/Algebra/Polynomial/Degree/Operations.lean Mathlib/Tactic/IntervalCases.lean Mathlib/Tactic/Linarith.lean Mathlib/Tactic/Ring.lean Mathlib/LinearAlgebra/Eigenspace/Basic.lean \
   Mathlib/RingTheory/RootsOfUnity/PrimitiveRoots.lean \
   Mathlib/Topology/Homotopy/Contractible.lean Mathlib/Topology/MetricSpace/ProperSpace.lean \
   Mathlib/Analysis/Normed/Module/FiniteDimension.lean Mathlib/Topology/VectorBundle/Basic.lean \
   Mathlib/Analysis/Complex/RemovableSingularity.lean Mathlib/Analysis/Complex/AbsMax.lean Mathlib/Analysis/Complex/Liouville.lean \
   Mathlib/Analysis/Complex/CauchyIntegral.lean Mathlib/Analysis/SpecialFunctions/Complex/LogDeriv.lean \
   Mathlib/Analysis/SpecialFunctions/Complex/Log.lean Mathlib/Analysis/Analytic/IsolatedZeros.lean \
   Mathlib/Analysis/Calculus/Deriv/Pow.lean Mathlib/Analysis/Calculus/Deriv/Mul.lean \
   Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean Mathlib/Data/Finset/Max.lean \
   Mathlib/Analysis/Calculus/Deriv/MeanValue.lean Mathlib/Analysis/Calculus/LocalExtr/Basic.lean \
   Mathlib/Analysis/Calculus/MeanValue.lean Mathlib/Geometry/Manifold/Riemannian/PathELength.lean \
   Mathlib/Geometry/Manifold/IntegralCurve/UniformTime.lean Mathlib/Analysis/ODE/ExistUnique.lean \
   Mathlib/Tactic/LinearCombination.lean Mathlib/Tactic/FieldSimp.lean Mathlib/Tactic/Module.lean \
   Mathlib/Data/ZMod/Basic.lean Mathlib/LinearAlgebra/Pi.lean Mathlib/Algebra/Group/Conj.lean) >&2
fi
obj=$(mktemp -d "${TMPDIR:-/tmp}/fusion-lean.XXXXXXXX")
for file in Components Path Nine Audit Grading Analytic Support; do
  lean -DwarningAsError=true -o "$obj/$file.olean" "$file.lean"
done
lp=$(cd "$MATHLIB_DIR" && lake env printenv LEAN_PATH)
for file in Root Degree Geometry Blocks Index Connect Hodge Skein Curvature Maximum Chern Flow Transport Realization Assembly NineLink Charts Cluster Fibers Horizon Global Skeleton Removable Bundles Kummer Compact Atlas Incidence Plumbing PairChart Blowup CoverTrees Triple Polar Hecke Corner Cyclic Germ Defect Primary Rectify Interaction Symbols Ward Pivot Indicial Indices Weyl Closure Radial Obstruction Shifts Ratios EulerWeyl EulerSeries Readout Bracket Modes Translation Origin Estimate Converge CombLine Tangent Mixed TwoPivots IntervalData Complete Recover Seams MetricExtension; do
  LEAN_PATH="$obj:$lp" lean -DwarningAsError=true -o "$obj/$file.olean" "$file.lean"
done
