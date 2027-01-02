/-- A linear log may be used with arbitrary nonlinear decoding.
r i x is the additional output discrepancy caused by fault i,
after removing constants and correcting the working flag. -/
theorem sameResponse {X I L : Type} (q : X → Bool) (r : I → X → Bool)
    (log : X → L) (obs : I → X → L) (shift : I → L → L)
    (lin : ∀ i x, obs i x = shift i (log x))
    (dec : L → Bool → Bool)
    (ok : ∀ i x e, dec (obs i x) ((e ^^ q x) ^^ r i x) = (e ^^ q x))
    {x y : X} (h : log x = log y) (i : I) : r i x = r i y := by
  have a := ok i x (q x ^^ r i x)
  have b := ok i y (q y ^^ r i y)
  rw [lin,h] at a
  rw [lin] at b
  have one (f : Bool → Bool) (s d : Bool) (eq : f (((s ^^ d) ^^ s) ^^ d) = ((s ^^ d) ^^ s)) : f false = d := by
    cases s <;> cases d <;> exact eq
  exact (one _ _ _ a).symm.trans (one _ _ _ b)

theorem needsAll {X I L : Type} (q : X → Bool) (r : I → X → Bool)
    (separates : ∀ x y, (∀ i, r i x = r i y) → x = y)
    (log : X → L) (obs : I → X → L) (shift : I → L → L)
    (lin : ∀ i x, obs i x = shift i (log x))
    (dec : L → Bool → Bool)
    (ok : ∀ i x e, dec (obs i x) ((e ^^ q x) ^^ r i x) = (e ^^ q x)) :
    ∀ x y, log x = log y → x = y := by
  intro x y h
  exact separates x y (sameResponse q r log obs shift lin dec ok h)

theorem repair (t e q u v w r : Bool) :
    let T := t ^^ u
    let M := e ^^ q ^^ (v && t) ^^ w ^^ r
    (T ^^ u, M ^^ (v && (T ^^ u)) ^^ w ^^ r) = (t,e ^^ q) := by
  revert t e q u v w r
  decide +kernel

#print axioms sameResponse
#print axioms needsAll
#print axioms repair
