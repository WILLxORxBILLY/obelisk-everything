open(my $f, '<', 'own.txt') or die; local $/; my $own = <$f>; close $f;
s/def main \(args : List String\) : IO Unit := do\n/$own . "def main (args : List String) : IO Unit := do\n"/e or die 1;
s/  \| _ => wave D\n/  | "own" => own D "place" #[Array.mkArray D 0]; if D == 5 then own D "link" #[Array.mkArray D 0, (Array.mkArray D 0).set! 0 1]\n  | _ => wave D\n/ or die 2;
s/(   laws\.bin wave D )/   laws.bin own D                : laws that live only in the cells round one place (in five directions also round one link)\n$1/ or die 3;
# waves: say how many laws, not only if
s/\)\)\) 1\)\)\.2\n/))) 1)).2\n  let mut seen : List Nat := []\n/ or die 4;
s/if w\.any \(· != 1\) then \{ tried := tried \+ 1; if test w > 0 then found := found \+ 1 \}/if w.any (· != 1) then { tried := tried + 1; let t := test w; if !seen.contains t then seen := t :: seen; if t > 0 then found := found + 1 }/ or die 5;
s/w := w\.push \(\(s >>> 3\) % \(q - 2\) \+ 1\) \}; if test w > 0 then found := found \+ 1 \}/w := w.push ((s >>> 3) % (q - 2) + 1) }; let t := test w; if !seen.contains t then seen := t :: seen; if t > 0 then found := found + 1 }/ or die 6;
s/any wave, 40 drawn: laws found for \{found\}"/any wave, 40 drawn: laws found for {found}. Number of laws for each wave of all these: {seen}"/ or die 7;
