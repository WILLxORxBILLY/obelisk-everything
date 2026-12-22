def og_gens_13 : List Nat := [15, 12, 10]
def og_aff_13 (c : Nat) : Nat := (List.range 3).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_13.getD i 0) else acc) 0
def fits_13 (p : Nat) : Bool :=
  (List.range 4).all fun i => (List.range 4).all fun j =>
    (p.testBit i != p.testBit j) || ((i == 3) == (j == 3))
theorem j_13_encode_w1_b0_refuted :
    ((List.range 8).any fun c => fits_13 (og_aff_13 c)) = false := by decide

#print axioms j_13_encode_w1_b0_refuted
