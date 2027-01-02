-- Four valuations in order 00 01 10 11. Coefficient bits select 1, x, y.
def aff (c : Nat) : Nat :=
  (if c.testBit 0 then 15 else 0) ^^^
  (if c.testBit 1 then 12 else 0) ^^^
  (if c.testBit 2 then 10 else 0)
def fits (p : Nat) : Bool :=
  (List.range 4).all fun i => (List.range 4).all fun j =>
    (p.testBit i != p.testBit j) || ((i == 3) == (j == 3))
theorem no_zero_product_panel : ((List.range 8).any fun c => fits (aff c)) = false := by decide
theorem one_product_panel : fits (aff 2 &&& aff 4) = true := by decide
-- Each force status of a query on a support uses two bits for attainable 0 and 1.
def status (s q : Nat) : Nat :=
  (if s &&& q == 0 then 0 else 2) + (if s &&& (15 ^^^ q) == 0 then 0 else 1)
def decodeSupport (s : Nat) : Nat :=
  (List.range 4).foldl (fun acc i =>
    if (status s (2^i)).testBit 1 then acc + 2^i else acc) 0
theorem recovers : ((List.range 16).all fun s => decodeSupport s == s) = true := by decide
theorem missing : ((List.range 16).all fun q =>
  ((List.range 4).filter fun i => status 15 q != status (15 - 2^i) q).length ≤ 1) = true := by decide
#print axioms no_zero_product_panel
#print axioms one_product_panel
#print axioms recovers
#print axioms missing
