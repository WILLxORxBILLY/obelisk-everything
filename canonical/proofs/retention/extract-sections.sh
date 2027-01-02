#!/usr/bin/env bash
set -euo pipefail

mode=$1
archive=$2

if [[ "$mode" = late ]]; then
    printf 'import RetentionSections\nimport Obelisk.Readings.Seed\nimport Mathlib.Data.Rat.Lemmas\nimport Mathlib.Data.Rat.Encodable\nimport Mathlib.Data.Set.Finite.Basic\nimport Mathlib.Data.Finset.Union\nimport Mathlib.Data.Fintype.Card\nimport Mathlib.Tactic.FieldSimp\nimport Mathlib.Tactic.Linarith\nimport Mathlib.Tactic.Ring\nimport Mathlib.Tactic.NormNum\n\n'
    sed -n '6388,11401p' "$archive"
    exit
fi

if [[ "$mode" = quantum ]]; then
    {
        printf 'import Mathlib.Analysis.InnerProductSpace.PiL2\nimport Mathlib.Algebra.Order.Ring.Int\nimport Obelisk.Recovery\n\nopen Module\nopen scoped InnerProductSpace\nnoncomputable section\nnamespace Seven\n'
        sed -n '746,774p;778,805p' "$archive"
        printf 'end Seven\n\nnamespace Return\n'
        sed -n '1295,1296p' "$archive"
        printf 'end Return\n\nnamespace Boundary\n'
        sed -n '4859p' "$archive"
        printf 'end Boundary\n\n'
        sed -n '4971,5038p' "$archive"
        printf '\n#print axioms Seven.dimension\n#print axioms Seven.attains\n'
    }
    exit
fi

if [[ "$mode" != sections ]]; then
    exit 2
fi

{
    printf 'import Mathlib.Algebra.Order.Ring.Int\nimport Mathlib.Data.Fintype.EquivFin\nimport Mathlib.Data.Fintype.Card\nimport Mathlib.Data.Fintype.Prod\nimport Mathlib.GroupTheory.Perm.Basic\nimport Mathlib.Tactic.Ring\nimport Mathlib.Tactic.SplitIfs\nimport Obelisk.Recovery\n\nnamespace Return\n'
    sed -n '1284p;1287p;1295,1296p' "$archive"
    printf 'end Return\n\n'
    sed -n '1713,1722p' "$archive"
    printf 'end Line\n\n'
    sed -n '3402,3462p' "$archive"
    printf 'end Direction\n\n'
    sed -n '3500,3617p;4147,4250p' "$archive"
    sed -n '4253,4271p' "$archive"
    printf 'end Anonymity\n\n'
    sed -n '4433,4968p;4971,5017p' "$archive"
    printf 'end Budget\n\nnamespace Realization\nopen RelationLine Endpoint Dihedral Factor\n'
    sed -n '5044,5066p' "$archive"
    printf 'end Realization\n\n'
    sed -n '5198,6385p' "$archive"
}
