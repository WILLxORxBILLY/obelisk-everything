import Init
namespace Blueprint18.Noise
set_option autoImplicit false

variable {I J K M : Type}

def dist (a b : I → Bool) : List I → Nat
  | [] => 0
  | i::is => (if a i = b i then 0 else 1) + dist a b is

theorem triangle (a b c : I → Bool) (is : List I) :
    dist a c is ≤ dist a b is + dist b c is := by
  induction is with
  | nil => simp [dist]
  | cons i is ih =>
    simp only [dist]
    split <;> split <;> split <;> first | omega | grind

theorem symmetry (a b : I → Bool) (is : List I) : dist a b is = dist b a is := by
  induction is with
  | nil => rfl
  | cons i is ih => simp only [dist,ih,eq_comm]

/-- Any certified output in the strict decoding ball is the original message
    if the channel also meets the bound. No probability assumption. -/
theorem unique (enc : M → I → Bool) (is : List I) (d : Nat)
    (sep : ∀ a b, a ≠ b → d ≤ dist (enc a) (enc b) is)
    (a b : M) (r : I → Bool)
    (ha : 2 * dist (enc a) r is < d) (hb : 2 * dist (enc b) r is < d) :
    a = b := by
  by_cases e : a = b
  · exact e
  have h := triangle (enc a) r (enc b) is
  rw [symmetry r (enc b)] at h
  have := sep a b e
  omega

/-- Only this implication needs to hold for the inner decoder.
    Outside its radius its output may even be arbitrary. -/
def rowsGood (is : List I) (js : List J) (d : Nat)
    (truth estimate : I → K → Bool) (sent received : I → J → Bool) :=
  ∀ i ∈ is, 2 * dist (sent i) (received i) js < d → estimate i = truth i

def errors (js : List J) (sent received : I → J → Bool) : List I → Nat
  | [] => 0
  | i::is => dist (sent i) (received i) js + errors js sent received is

def col (m : I → K → Bool) (k : K) : I → Bool := fun i => m i k

theorem charge (is : List I) (js : List J) (d : Nat) (k : K)
    (truth estimate : I → K → Bool) (sent received : I → J → Bool)
    (ok : rowsGood is js d truth estimate sent received) :
    d * dist (col truth k) (col estimate k) is ≤ 2 * errors js sent received is := by
  induction is with
  | nil => simp [errors,dist]
  | cons i is ih =>
    have hi := ok i (by simp)
    have rest := ih (fun j mem => ok j (by simp [mem]))
    simp only [dist,errors,Nat.mul_add]
    split
    · simp only [Nat.mul_zero]; omega
    · have bad : d ≤ 2 * dist (sent i) (received i) js := by
        apply Nat.le_of_not_gt
        intro e
        have h := hi e
        rename_i neq
        exact neq (congrFun h.symm k)
      rw [Nat.mul_one]
      omega

/-- Two successive bounded-distance decoders suffice below one quarter
    of the product of the component distance guarantees. -/
theorem product (is : List I) (js : List J) (d e : Nat)
    (truth estimate : I → K → Bool) (sent received : I → J → Bool)
    (ok : rowsGood is js d truth estimate sent received)
    (target out : K → M)
    (outer : ∀ k, 2 * dist (col truth k) (col estimate k) is < e → out k = target k)
    (budget : 4 * errors js sent received is < d * e) :
    out = target := by
  funext k
  apply outer k
  apply Nat.lt_of_not_ge
  intro ge
  have hi := Nat.mul_le_mul_left d ge
  rw [← Nat.mul_assoc,Nat.mul_comm d 2,Nat.mul_assoc] at hi
  have h := charge is js d k truth estimate sent received ok
  omega

#print axioms triangle
#print axioms unique
#print axioms charge
#print axioms product
end Blueprint18.Noise
