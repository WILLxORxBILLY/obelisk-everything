s/    linear_combination β \* \(show \(2 : ZMod 2\) = 0 from rfl\)\n/    linear_combination β * two\n/ or die 1;
s/    linear_combination α \* \(show \(2 : ZMod 2\) = 0 from rfl\)\n/    linear_combination α * two\n/ or die 2;
s/(  refine ⟨s \+ \(α • x \+ β • y\), ⟨\?_, \?_⟩, \?_⟩\n)/  have two : (2 : ZMod 2) = 0 := rfl\n$1/ or die 3;
s/\(x y a b a' b' : V\)/(x y a b a' : V)/ or die 4;
s{/-- \*\*8\. A half turn of the whole\..*?(?=end Rest)}{}s or die 5;
