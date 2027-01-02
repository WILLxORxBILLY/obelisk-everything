# goes.mjs: answers of things that square to minus are i or -i; Minus.lean: names of lemmas, conditions not needed
if ($ARGV =~ /goes/) {
  s/const b = swap\(A, sum, x\); if \(size\)/const b = swap(A, sum, x) ^ (size & 1); if (size)/ or die 1;
  s/(\/\/ Words: start things square to minus, others change sign when they swap\.)/$1 So each made thing squares to minus, and its answer is i or -i. Two of them bring one more minus (size & 1 below)./ or die 2;
} else {
  s/\(mul_eq_right\.1 h5\.symm\)/mul_left_eq_self.1 h5.symm/ or die 3; s/exact mul_eq_right\.1 l/exact mul_left_eq_self.1 l/ or die 4;
  s/ \(c5 : x₃ \* e = e \* x₃\)// or die 5;
  s/\n    \(a1 : x₂ \* x₁ = x₁ \* x₂\) \(a2/\n    (a2/ or die 6;
  s/\n    \(b1 : x₃ \* x₁ = x₁ \* x₃\) \(b2 : x₃ \* y₁ = y₁ \* x₃\) \(b3/\n    (b3/ or die 7;
  s/\n    \(d1 : x₃ \* x₂ = x₂ \* x₃\) \(d2 : x₃ \* y₂ = y₂ \* x₃\) \(d3/\n    (d3/ or die 8;
  s/simp only \[mul_assoc, ee, c1, c2, c3, c4, c5, c6, o1.*?\]/simp only [mul_assoc, ee, c1, c2, c3, c4, c6, o1, o2, o3, a2, a3, a4, b3, b4, d3, d4, up ee, up c1, up c2, up c3, up c4, up c6, up o1, up o2, up o3, up a2, up a3, up a4, up b3, up b4, up d3, up d4, one_mul, mul_one]/s or die 9;
}
