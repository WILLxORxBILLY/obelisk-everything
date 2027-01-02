open(my $f, '<', 'sum.txt') or die; local $/; my $own = <$f>; close $f;
s/def main \(args : List String\) : IO Unit := do\n/$own . "def main (args : List String) : IO Unit := do\n"/e or die 1;
s/  let D := args\[1\]!\.toNat!\n  match args\[0\]! with\n/  let D := (args[1]?.bind String.toNat?).getD 4\n  match args[0]! with\n  | "sum" => sums\n/ or die 2;
s/(   laws\.bin wave D )/   laws.bin sum                  : in four directions: the law of one place; and a number for each place x the law of that place, added up\n$1/ or die 3;
s/let t := test w; if !seen\.contains t then seen := t :: seen; if t > 0 then found := found \+ 1/let t := test w; seen := (if seen.contains t then seen else t :: seen); if t > 0 then found := found + 1/g;
