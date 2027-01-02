s/let mut once := all; let mut N := 0;/let mut once := all; let mut strict := all; let mut N := 0; let mut S := 0;/ or die 1;
s/let mut g : D := #\[1\]; let mut N := 0/let mut g : D := #[1]; let mut N := 0; let mut S := 0/ or die 2;
s/\{ g := conv g \(blockD c\); N := N \+ 1;/{ g := conv g (blockD c); N := N + 1; S := S + c.foldl min c[0]!;/ or die 3;
s/return \(ofD g, N\)/return (ofD g, N, S)/ or die 4;
s/let \(f1, n1\) := first k1; let \(f2, n2\) := first k2/let (f1, n1, s1) := first k1; let (f2, n2, s2) := first k2/ or die 5;
s/let o := line \(bins f1\) \(bins f2\)\n/let o := line (bins f1) (bins f2); let q := line (bins (ofD (walk s1))) (bins (ofD (walk s2)))\n/ or die 6;
s/N := N \+ n1 \+ n2; cnt := cnt \+ 1/strict := (Array.range 3).map fun i => strict[i]! + q[i]!; N := N + n1 + n2; S := S + s1 + s2; cnt := cnt + 1/ or die 7;
s/; each act once \(\{Float\.round \(N\.toFloat \/ \(2 \* cnt\.toFloat\)\)\} first readers for a gap\): \{out once\}"/; only at the first reader ({Float.round (N.toFloat \/ (2 * cnt.toFloat))} first readers): {out once}; and no act twice ({Float.round (S.toFloat \/ (2 * cnt.toFloat))} rings): {out strict}"/ or die 8;
s/Each ring once, against each act once \(the first ring it gets into\)\. The mean of g1 over t, beside the least squares part\./Three ways to count: each ring once; only at the first reader in each branch; and there so that no act is used twice. The mean of g1 \/ t over the least squares part: 1 = the least gap. For t near 0.5, 1 and 2 times its usual size./ or die 9;
