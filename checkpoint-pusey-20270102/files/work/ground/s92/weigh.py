C='/home/user/obelisk-everything/framework-20261223/checks/'; T='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/'
s=open(C+'CountsAndSign.lean',encoding='utf8').read(); assert 'two_ways_to_weigh' not in s
a="end CountsAndSign\n"; assert s.count(a)==1
new='''/-! ## 3. How a thing may be weighed (CHAIN step 134) -/
section Weigh
/-- a weight in a commutative group G (for example the positive reals, or the reals without 0): the weight of [u, v] is that of u times that of v, times a factor that depends on the two
meanings that fire -/
def weigh {G : Type} [CommGroup G] (X₀ Y₀ : G) (β : M → M → G) : Th → G
  | .x => X₀
  | .y => Y₀
  | .made u v => weigh X₀ Y₀ β u * weigh X₀ Y₀ β v * β (mean u) (mean v)
/-- the factor stays the same, up to a scale for each meaning, when the three meanings change places by g -/
def SameScale {G : Type} [CommGroup G] (g : M → M) (β : M → M → G) : Prop :=
  ∃ c : M → G, ∀ p r, p ≠ r → β (g p) (g r) = β p r * (c p * c r / c (third p r))
/-- **6. Two ways to weigh.** If no meaning is singled out, the weight is the product of the weights of the start items, times an e for each thing of the other sign, with e · e = 1, up
to a scale for each meaning. In the numbers e is 1 or −1. -/
theorem two_ways_to_weigh {G : Type} [CommGroup G] (X₀ Y₀ : G) (β : M → M → G) (h : SameScale nx β) (k : SameScale sw β) :
    ∃ (X Y e : G) (c : M → G), e * e = 1 ∧ ∀ d, Made d → weigh X₀ Y₀ β d = X ^ nX d * Y ^ nY d * (if rd d then e else 1) / c (mean d) := by
  obtain ⟨X, Y, a, c, a2, H⟩ := all_it_says (A := Additive G) (Additive.ofMul X₀) (Additive.ofMul Y₀) (fun p r => Additive.ofMul (β p r)) h k
  refine ⟨X.toMul, Y.toMul, a.toMul, fun p => (c p).toMul, a2, fun d m => ?_⟩
  have e : ∀ d, Additive.toMul (say (A := Additive G) (Additive.ofMul X₀) (Additive.ofMul Y₀) (fun p r => Additive.ofMul (β p r)) d) = weigh X₀ Y₀ β d := by
    intro d; induction d with
    | x => rfl
    | y => rfl
    | made u v iu iv => show Additive.toMul (say _ _ _ u) * Additive.toMul (say _ _ _ v) * β _ _ = _; rw [iu, iv]; rfl
  have q := congrArg Additive.toMul (H d m)
  rw [e] at q; rw [q]
  show _ * _ * Additive.toMul (bit (rd d) a) / _ = _
  congr 2
end Weigh
section Totals
variable {R : Type} [CommRing R]
/-- all things at most n deep: the start items, and [u, v] for all u and v of other meaning that are there -/
def fired (L : List Th) : List Th := L.flatMap fun u => L.flatMap fun v => if mean u ≠ mean v then [Th.made u v] else []
def upTo : ℕ → List Th
  | 0 => [.x, .y]
  | n + 1 => [Th.x, Th.y] ++ fired (upTo n)
/-- the weight with e = -1 -/
def signed (X Y : R) (d : Th) : R := X ^ nX d * Y ^ nY d * (if rd d then -1 else 1)
/-- the total of f over the things of L with meaning m -/
def total (f : Th → R) (L : List Th) (m : M) : R := (L.map fun d => if mean d = m then f d else 0).sum
theorem total_append (f : Th → R) (L K : List Th) (m : M) : total f (L ++ K) m = total f L m + total f K m := by simp [total]
theorem total_flat (f : Th → R) (m : M) (g : Th → List Th) (L : List Th) : total f (L.flatMap g) m = (L.map fun u => total f (g u) m).sum := by
  induction L with
  | nil => simp [total]
  | cons u L ih => simp only [List.flatMap_cons, total_append, ih, List.map_cons, List.sum_cons]
theorem by_meaning (f : Th → R) (g : M → R) (L : List Th) : (L.map fun v => f v * g (mean v)).sum = total f L x * g x + total f L y * g y + total f L z * g z := by
  induction L with
  | nil => simp [total]
  | cons v L ih =>
    simp only [List.map_cons, List.sum_cons, ih, total]
    cases mean v <;> simp <;> ring
theorem signed_made (X Y : R) (u v : Th) : signed X Y (.made u v) = signed X Y u * signed X Y v * (if sign (mean u) (mean v) then -1 else 1) := by
  unfold signed
  show X ^ (nX u + nX v) * Y ^ (nY u + nY v) * (if xor (xor (rd u) (rd v)) (sign (mean u) (mean v)) then -1 else 1) = _
  rw [pow_add, pow_add]; cases rd u <;> cases rd v <;> cases sign (mean u) (mean v) <;> simp <;> ring
/-- **7. With e = −1 all that is made cancels.** In any commutative ring, for any weights, at every depth: the total for each meaning is that of the start. -/
theorem only_the_start (X Y : R) (n : ℕ) (m : M) : total (signed X Y) (upTo n) m = total (signed X Y) [.x, .y] m := by
  cases n with
  | zero => rfl
  | succ n =>
    show total _ ([Th.x, Th.y] ++ fired (upTo n)) m = _
    rw [total_append, add_right_eq_self]
    unfold fired; rw [total_flat]
    have inner : ∀ u : Th, total (signed X Y) ((upTo n).flatMap fun v => if mean u ≠ mean v then [Th.made u v] else []) m =
        signed X Y u * ((upTo n).map fun v => signed X Y v * (if mean u ≠ mean v ∧ third (mean u) (mean v) = m then (if sign (mean u) (mean v) then -1 else 1) else 0)).sum := by
      intro u; rw [total_flat, ← List.sum_map_mul_left]; congr 1; apply List.map_congr_left; intro v _
      by_cases o : mean u = mean v
      · simp [o, total]
      · by_cases q : third (mean u) (mean v) = m
        · simp [o, q, total, signed_made, mean, mul_assoc]
        · simp [o, q, total, mean]
    simp only [inner]
    have outer := by_meaning (signed X Y) (fun p => total (signed X Y) (upTo n) x * (if p ≠ x ∧ third p x = m then (if sign p x then -1 else 1) else 0) +
      total (signed X Y) (upTo n) y * (if p ≠ y ∧ third p y = m then (if sign p y then -1 else 1) else 0) +
      total (signed X Y) (upTo n) z * (if p ≠ z ∧ third p z = m then (if sign p z then -1 else 1) else 0)) (upTo n)
    have e : ∀ u : Th, ((upTo n).map fun v => signed X Y v * (if mean u ≠ mean v ∧ third (mean u) (mean v) = m then (if sign (mean u) (mean v) then -1 else 1) else 0)).sum = _ :=
      fun u => by_meaning (signed X Y) (fun r => if mean u ≠ r ∧ third (mean u) r = m then (if sign (mean u) r then -1 else 1) else 0) (upTo n)
    simp only [e]; rw [outer]
    cases m <;> simp [third, sign, nx] <;> ring
end Totals
'''
s=s.replace(a,new+a).replace("import Mathlib.Tactic.Module\n","import Mathlib.Tactic.Module\nimport Mathlib.Tactic.Ring\nimport Mathlib.Algebra.BigOperators.Group.List\nimport Mathlib.Algebra.BigOperators.Ring.List\nimport Mathlib.Algebra.Group.TypeTags.Basic\n").rstrip('\n')+"\n#print axioms CountsAndSign.two_ways_to_weigh\n#print axioms CountsAndSign.only_the_start\n"
open(T+'Weigh.lean','w',encoding='utf8').write(s)
