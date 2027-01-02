if ($ARGV =~ /Reader/) {
  s/sum_congr rfl fun x _ => prod_add_one, sum_comm/sum_congr rfl fun x _ => prod_add_one univ, sum_comm/ or die 1;
} else {
  s/s := next s; let mut u := unit s \* z; let mut a := 0\n(\s*)for i in \[1:F\.top\+1\] do \{ let x := w i; if u >= 0 && x > 0 then \{ a := i; u := u - x \} \}/s := next s; let mut left := unit s * z; let mut a := 0\n$1for i in [1:F.top+1] do { let x := w i; if left >= 0 && x > 0 then { a := i; left := left - x } }/ or die 2;
}
