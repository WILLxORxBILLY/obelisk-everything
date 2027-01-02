if ($ARGV =~ /kinds/) {
  s/for \(const x of \[1\]\) \{ const Y = M\.filter\(y => par\(y & R\.get\(x\)\)\);/{ const Y = M.filter(y => par(y & A[0]));/ or die 1;
  s/    all made things are alike, so one x is enough/all made things are alike, so the first item as the one in the middle is enough/;
  s/const links = A => \{.*?\n(?=function goFrom)/const links = A => { const n = A.length, order = [0]; while (order.length < n) order.push([...Array(n).keys()].find(i => !order.includes(i) && order.some(j => A[i] >> j & 1))); const P = Array(n); P[0] = [0, 1]; return goFrom(A, order, P) };\n/s or die 2;
} else {
  s/  simp only \[common, LinearMap\.mk₂_apply, word, ← ite_and.*?\n  simp\n/  have e : ∀ p, word x p * word y p = if p ∈ x ∩ y then 1 else 0 := fun p => by\n    simp only [word, mem_inter]; by_cases a : p ∈ x <;> by_cases b : p ∈ y <;> simp [a, b]\n  simp only [common, LinearMap.mk₂_apply, e]; rw [sum_ite_mem, univ_inter]; simp\n/s or die 3;
}
