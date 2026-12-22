set -eu
L="$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean"
"$L" --version
for f in ../obl-settlement-20261220/machine/Uniform.lean ../obl-reconciliation-20261220/proof/{Release,Repairs}.lean ../obl-a1-a2-derivation/Boundary.lean ../obl-final-20261220/{Rigidity,First,Conservation}.lean; do
shasum -a256 "$f"
"$L" -j1 -DwarningAsError=true "$f"
echo PASS
done
"$L" -j1 -DwarningAsError=true TwoTap.lean
echo 'PASS TwoTap'
