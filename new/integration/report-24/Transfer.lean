import Std
namespace Service24

-- Local concatenation of any number of positive-sized incoming fibres.
def put : List Nat → Nat → Nat → Nat
  | [], _, _ => 0
  | _::_, 0, j => j
  | s::ss, i+1, j => s + put ss i j

def pop : List Nat → Nat → Nat × Nat
  | [], j => (0,j)
  | s::ss, j =>
      if j < s then (0,j) else
      let r := pop ss (j-s)
      (r.1+1,r.2)

theorem pop_put (L : List Nat) (i j : Nat) (h : j < L[i]?.getD 0) :
    pop L (put L i j) = (i,j) := by
  induction L generalizing i with
  | nil => simp at h
  | cons s ss ih =>
      cases i with
      | zero =>
          have js : j < s := by simpa using h
          simp [put, pop, js]
      | succ i =>
          have k := ih i (by simpa using h)
          have no : ¬s + put ss i j < s := by omega
          simp [put, pop, no, k]

theorem all_indices (L : List Nat) (j : Nat) (h : j < L.sum) :
    ∃ i t, t < L[i]?.getD 0 ∧ put L i t = j := by
  induction L generalizing j with
  | nil => simp at h
  | cons s ss ih =>
      by_cases a : j < s
      · exact ⟨0,j,by simpa using a,rfl⟩
      · simp only [List.sum_cons] at h
        obtain ⟨i,t,lt,eq⟩ := ih (j-s) (by omega)
        exact ⟨i+1,t,by simpa using lt,by simp only [put,eq]; omega⟩

theorem unique_label (L : List Nat) (i j a b : Nat)
    (u : a < L[i]?.getD 0) (v : b < L[j]?.getD 0)
    (h : put L i a = put L j b) : (i,a) = (j,b) := by
  exact (pop_put L i a u).symm.trans ((congrArg (pop L) h).trans (pop_put L j b v))

-- For a clean response with fixed observations the marker is a partial bijection.
theorem noMerge (f : X → Y) (inj : ∀ x y, f x = f y → x = y)
    (x y : X) (h : x ≠ y) : f x ≠ f y := fun eq => h (inj _ _ eq)

theorem stopCollision (prev : R → R) (seen : R → Bool)
    (x y : R) (different : seen (prev x) ≠ seen (prev y)) : x ≠ y :=
  fun e => different (congrArg seen (congrArg prev e))

theorem undetectable (O : X → Y) (T : X → Z) (x y : X)
    (h : O x = O y) (bad : T x ≠ T y) : ¬ ∃ g : Y → Z, ∀ v, g (O v) = T v := by
  rintro ⟨g,hg⟩
  exact bad ((hg x).symm.trans ((congrArg g h).trans (hg y)))

theorem sameRoot (p q t : Bool) : (p ^^ t) ^^ (q ^^ t) = (p ^^ q) := by
  cases p <;> cases q <;> cases t <;> decide

theorem sizeGate (k : Nat) (bound : k+12 ≤ 3*k) (sat : k+12 ≠ 3*k) : 7 ≤ k := by
  omega

def D (k h : Nat) := 7+k+567*h+220*((8+k)*(2*(9+k))+25+3*k)
theorem census : 1+2+8+16+44+68+104+148+176+220 = 787 := by decide
theorem five : D 5 2 = 90026 := by decide
theorem seven : D 7 1 = 116301 := by decide
theorem meet : pop [4,6,3] 10 = (2,0) := by decide
theorem stale : pop [1,1] 1 = (1,0) := by decide
theorem repair : ∀ (s t f : Bool), (s ^^ (s ^^ (t ^^ f))) = (t ^^ f) := by decide

#print axioms pop_put
#print axioms all_indices
#print axioms unique_label
#print axioms noMerge
#print axioms stopCollision
#print axioms undetectable
#print axioms sameRoot
#print axioms sizeGate
#print axioms census
#print axioms five
#print axioms seven
#print axioms meet
#print axioms stale
#print axioms repair
end Service24
