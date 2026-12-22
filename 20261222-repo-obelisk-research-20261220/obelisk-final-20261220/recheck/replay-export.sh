#!/bin/bash
set -euo pipefail
path=$1
trap 'rm -f "$path"' EXIT
leanexport Result Flags.Exponent -- Phantom.Product.b03a Phantom.Product.unconditional Phantom.Product.Physical.physical_cnot Phantom.Product.Physical.strings_coordinates Phantom.Product.Physical.unitary Phantom.Product.Interval.five Phantom.Product.Interval.exact_witnesses Phantom.Product.product_bound Phantom.Exponent.leading_four Phantom.Exponent.hgp Phantom.Exponent.overhead Phantom.Exponent.target_attainment > "$path"
wc -lc "$path"
echo 'Lean default kernel'
leanchecker --from-export "$path"
echo 'Lean paranoid kernel'
leanchecker-paranoid --from-export "$path"
echo 'Nanoda type checker'
nanoda_bin nanoda.json < "$path"
