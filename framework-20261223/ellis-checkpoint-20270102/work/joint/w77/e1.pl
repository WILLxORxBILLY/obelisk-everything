s{/-- maps\.bin N PART PARTS DIR : .*?-/}{/-- maps.bin N PART PARTS DIR : for the waves of a round net of N x N x N coarse places, what the law leaves open at the cut, as gaps.
maps.bin N PART PARTS DIR Y Z : only the N waves that run across with Y / 100 and Z / 100 of a full turn for each link -/};
s{for n in \[0:N/2\*N\*N\] do}{let slice := args.length > 5; let yz := fun (i : Nat) => 2*pi*((args[i]?.getD "0").toNat!).toFloat/1800\n  for n in [0:if slice then N else N/2*N*N] do};
s{let k : Array Float := #\[}{let k : Array Float := if slice then #[2*pi*(n.toFloat + 0.5)/(18*N.toFloat), yz 4, yz 5] else #[};
