# Work only on private copies. v4.36.0 of both Lean and Mathlib.
set -eu
a=${1:?archive root}
d=${2:?work directory}
mkdir -p "$d"
cp "$a"/*/*.lean "$d/"
sed -i 's/inner X Y : ℝ/inner ℝ X Y : ℝ/g' "$d/Derived.lean"
sed -i '33,35s/field_simp; ring/field_simp <;> ring/;231s/field_simp; ring/field_simp <;> ring/;322s/if_true\]/if_true, S]/;680s/if_neg hj\]/if_neg hj, L]/' "$d/Forced.lean"
sed -i '151s/field_simp; ring/field_simp <;> ring/' "$d/FreeRadius.lean"
sed -i '501s/List.mem_cons_self _ _/List.mem_cons_self/;s/pow_le_pow_left /pow_le_pow_left₀ /g;1376s/by decide +kernel/by intro i r s; fin_cases i <;> fin_cases r <;> fin_cases s <;> decide +kernel/' "$d/FreeRadius.lean"
