import Std
namespace Elementary
set_option maxHeartbeats 18000000
set_option maxRecDepth 8192

/- The policy sees its transcript. Fold any common random tape into the policy. -/
def run {S I R : Type} (step : S → I → S × R)
    (policy : List R → I) (s : S) (hist : List R) : Nat → List R
  | 0 => hist
  | n+1 =>
    let (t,r) := step s (policy hist)
    run step policy t (r :: hist) n

theorem common {S I R : Type} (a b : S → I → S × R)
    (eq : ∀ s i, a s i = b s i) (policy : List R → I)
    (s : S) (h : List R) (n : Nat) :
    run a policy s h n = run b policy s h n := by
  rw [show a = b from funext (fun s => funext (eq s))]

/- Local polynomial identity. Coordinates v,x,y are the bits of the three
   vectors, a=B(v,x), b=B(v,y), c=B(x,y). -/
def echo (v x y a b c : Bool) :=
  let mid := y ^^ (b && v)
  let flag := c ^^ (a && b)
  (mid ^^ (flag && x)) ^^ ((b ^^ (a && flag)) && v) ^^ y
theorem expand : ∀ v x y a b c : Bool,
    echo v x y a b c =
      ((c && x) ^^ (a && b && x) ^^ (c && a && v) ^^ (a && b && v)) := by decide

/- A probe block has Boolean product in factor coordinates. -/
def meet {ι : Type} (x y : ι → Bool) := fun i => x i && y i
def atom {ι : Type} (x : ι → Bool) :=
  (∃ i, x i = true) ∧ ∀ y, meet x y = y → (∃ j, y j = true) → y = x

theorem atoms {ι : Type} (x : ι → Bool) :
    atom x ↔ ∃ i, ∀ j, x j = true ↔ j = i := by
  classical
  constructor
  · rintro ⟨⟨i,hi⟩,minim⟩
    let e := fun j => decide (j = i)
    have sub : meet x e = e := by
      funext j
      by_cases h : j = i
      · simp [meet,e,h,hi]
      · simp [meet,e,h]
    have eq := minim e sub ⟨i,by simp [e]⟩
    exact ⟨i,fun j => by rw [← eq]; simp [e]⟩
  · rintro ⟨i,hi⟩
    refine ⟨⟨i,(hi i).mpr rfl⟩,?_⟩
    rintro y sub ⟨j,hj⟩
    have le : ∀ k, y k = true → k = i := by
      intro k hk
      have e := congrFun sub k
      apply (hi k).mp
      simpa [meet,hk] using e
    have ji := le j hj
    subst j
    funext k
    by_cases h : k = i
    · rw [h,hj,(hi i).mpr rfl]
    · have hy := mt (le k) h
      have hx := mt (hi k).mp h
      exact (Bool.eq_false_iff.mpr hy).trans (Bool.eq_false_iff.mpr hx).symm

/- Finite comparison certificate including composite common pin launches. -/
abbrev Word := BitVec 4
def w (x : Word) : Nat := (x.getLsbD 0).toNat + (x.getLsbD 1).toNat +
    (x.getLsbD 2).toNat + (x.getLsbD 3).toNat
def parity (x : Word) := (x.getLsbD 0) ^^ (x.getLsbD 1) ^^ (x.getLsbD 2) ^^ (x.getLsbD 3)
def twin (x : Word) : Word := if parity x then ~~~x else x
def readBit (m x y : Word) := parity (m &&& x &&& y)
def panel (m : Word) (f : Word → Word) :=
  (readBit m (f 1) (f 2),
   if w m = 2 then readBit m (f 1) (f 4) else readBit m (f 4) (f 8))
theorem two : ∀ m : Word, panel m id = (false,false) ∧
    (panel m twin = (false,false) ↔ m = 0 ∨ m = 15) := by decide +kernel
theorem orthogonal : ∀ x y : Word, parity (twin x &&& twin y) = parity (x &&& y) := by
  decide +kernel
theorem split : parity (1 &&& 2 &&& 4 : Word) = false ∧
    parity (twin 1 &&& twin 2 &&& twin 4) = true := by decide +kernel

def tie (x y : Word) (k : Nat) := ∃ m : Word, w m = k ∧
    ∃ t : Word, w t = k ∧ readBit m x y = readBit t (twin x) (twin y)
theorem one : ∀ x y : Word, tie x y 1 ∧ tie x y 2 ∧ tie x y 3 := by
  unfold tie
  decide +kernel

/- The blind-query capacity recurrence, with rank 3 a terminal block. -/
def cost (n : Nat) := if n < 4 then 0 else (n-1)/2
theorem delay (n : Nat) (h : 4 ≤ n) :
    cost n = 1 + cost (n-2+n%2) := by unfold cost; split <;> split <;> omega

#print axioms common
#print axioms expand
#print axioms atoms
#print axioms two
#print axioms orthogonal
#print axioms split
#print axioms one
#print axioms delay
end Elementary
