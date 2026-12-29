import ForceDictionary

/-!
Use the dictionary's ordered product, including the phase, at every
active comparison. The comparison is the sign change under reversal.
We test the crossing for this right lift of the unsigned turn.

The unsigned law and signed associativity appear separately in
framework-20261223/checks/OblBridge.lean. That file is an appended
fragment. The bit and phase calculations below use ForceDictionary
directly, without a replacement definition of signed multiplication.
-/
namespace GroupCross
open ObeliskDictionary SignedWord
set_option autoImplicit false
set_option maxHeartbeats 4000000

variable {n : Nat}
local infixl:70 " ⋆ " => SignedWord.mul

def B (x y : SignedWord n) : Bool := dotBits x.z y.x ^^ dotBits y.z x.x

def R (a x : SignedWord n) : SignedWord n := if B x a then x ⋆ a else x

def lhs (a x y : SignedWord n) := R a (R y x)
def rhs (a x y : SignedWord n) := R (R a y) (R a x)

def squareBit (a : SignedWord n) := signBit (a ⋆ a)
def defect (a x y : SignedWord n) := B x y && B x a && B y a && !squareBit a

/-- A sign change adds two to the phase, including for imaginary phases. -/
def shift (b : Bool) (x : SignedWord n) : SignedWord n :=
  if b then ⟨x.x,x.z,⟨(x.phase.val + 2) % 4,Nat.mod_lt _ (by decide)⟩⟩ else x

private theorem fold_add (l : List (Fin n)) (f g : Fin n → Bool) (u v : Bool) :
    l.foldl (fun b i => b ^^ (f i ^^ g i)) (u ^^ v) =
      (l.foldl (fun b i => b ^^ f i) u ^^ l.foldl (fun b i => b ^^ g i) v) := by
  induction l generalizing u v with
  | nil => rfl
  | cons i l ih =>
    simp only [List.foldl_cons]
    rw [← ih]
    exact congrArg (fun b => l.foldl (fun c i => c ^^ (f i ^^ g i)) b) ((show ∀ p q r s : Bool, (p ^^ q ^^ (r ^^ s)) = (p ^^ r ^^ (q ^^ s))
      by decide) u v (f i) (g i))

private theorem dot_left (u v w : Fin n → Bool) :
    dotBits (fun i => u i ^^ v i) w = (dotBits u w ^^ dotBits v w) := by
  have e : ∀ a b c : Bool, ((a ^^ b) && c) = ((a && c) ^^ (b && c)) := by decide
  simp only [dotBits,e]
  exact fold_add _ (fun i => u i && w i) (fun i => v i && w i) false false

private theorem dot_right (u v w : Fin n → Bool) :
    dotBits u (fun i => v i ^^ w i) = (dotBits u v ^^ dotBits u w) := by
  have e : ∀ a b c : Bool, (a && (b ^^ c)) = ((a && b) ^^ (a && c)) := by decide
  simp only [dotBits,e]
  exact fold_add _ (fun i => u i && v i) (fun i => u i && w i) false false

private theorem sym (x y : SignedWord n) : B x y = B y x := Bool.xor_comm _ _
private theorem self (x : SignedWord n) : B x x = false := Bool.xor_self _

theorem linear (x y a : SignedWord n) : B (x ⋆ y) a = (B x a ^^ B y a) := by
  simp only [B,SignedWord.mul,dot_left,dot_right]
  exact (show ∀ p q r s : Bool, (p ^^ q ^^ (r ^^ s)) = (p ^^ r ^^ (q ^^ s))
    by decide) _ _ _ _

theorem invariant (a x y : SignedWord n) : B (R a x) (R a y) = B x y := by
  have right (u : SignedWord n) : B u (y ⋆ a) = (B u y ^^ B u a) := by
    rw [sym,linear,sym y u,sym a u]
  unfold R
  cases p : B x a <;> cases q : B y a <;>
    simp [linear,right,self,p,q,sym a y]

private def phase (p q : Fin 4) (b : Bool) : Fin 4 :=
  ⟨(p.val + q.val + (if b then 2 else 0)) % 4,Nat.mod_lt _ (by decide)⟩

private theorem assoc (x y a : SignedWord n) : x ⋆ y ⋆ a = x ⋆ (y ⋆ a) := by
  simp only [SignedWord.mul,dot_left,dot_right,SignedWord.mk.injEq]
  refine ⟨funext fun _ => Bool.xor_assoc _ _ _,funext fun _ => Bool.xor_assoc _ _ _,?_⟩
  exact (show ∀ p q r : Fin 4, ∀ d e f : Bool,
    phase (phase p q d) r (e ^^ f) = phase p (phase q r f) (d ^^ e)
    by decide +kernel) x.phase y.phase a.phase (dotBits x.z y.x) (dotBits x.z a.x) (dotBits y.z a.x)

theorem shift_sign (b : Bool) (x : SignedWord n) : signBit (shift b x) = (signBit x ^^ b) := by
  cases b
  · exact (Bool.xor_false _).symm
  exact (show ∀ p : Fin 4, decide (2 ≤ (p.val + 2) % 4) = (decide (2 ≤ p.val) ^^ true)
    by decide) x.phase

theorem swap (x y : SignedWord n) : x ⋆ y = shift (B x y) (y ⋆ x) := by
  have bit : ∀ p q : Fin 4, ∀ d e : Bool, phase p q d =
      if d ^^ e then phase (phase q p e) 0 true else phase q p e := by decide +kernel
  have h := bit x.phase y.phase (dotBits x.z y.x) (dotBits y.z x.x)
  unfold shift B
  split <;> rename_i hh <;> simp only [hh,↓reduceIte] at h <;>
    exact (SignedWord.mk.injEq ..).mpr
      ⟨funext fun _ => Bool.xor_comm _ _,funext fun _ => Bool.xor_comm _ _,h⟩

theorem sign_reversal (x y : SignedWord n) : (signBit (x ⋆ y) ^^ signBit (y ⋆ x)) = B x y := by
  rw [swap x y,shift_sign]
  exact (show ∀ p q : Bool, (p ^^ q ^^ p) = q by decide) _ _

private theorem shifted (x y : SignedWord n) (b : Bool) :
    x ⋆ shift b y = shift b (x ⋆ y) := by
  cases b
  · rfl
  exact (SignedWord.mk.injEq ..).mpr ⟨rfl,rfl,
    (show ∀ p q : Fin 4, ∀ d : Bool, phase p (phase q 0 true) d = phase (phase p q d) 0 true
      by decide) x.phase y.phase (dotBits x.z y.x)⟩

private theorem double (x : SignedWord n) (b : Bool) :
    shift true (shift b x) = shift (!b) x := by
  cases b
  · rfl
  cases x with
  | mk u v p =>
    exact (SignedWord.mk.injEq ..).mpr ⟨rfl,rfl,
      (show ∀ p : Fin 4, phase (phase p 0 true) 0 true = p by decide) p⟩

theorem square (x a : SignedWord n) : x ⋆ a ⋆ a = shift (squareBit a) x := by
  have e : ∀ p q : Fin 4, ∀ d e : Bool, phase (phase p q d) q (d ^^ e) =
      if decide (2 ≤ (phase q q e).val) then phase p 0 true else p := by decide +kernel
  have h := e x.phase a.phase (dotBits x.z a.x) (dotBits a.z a.x)
  have bits : ∀ u v : Fin n → Bool, (fun i => u i ^^ v i ^^ v i) = u := by
    intro u v
    funext i
    simp
  change x ⋆ a ⋆ a = shift (decide (2 ≤ (phase a.phase a.phase (dotBits a.z a.x)).val)) x
  cases x with
  | mk u v p =>
    unfold shift
    split <;> rename_i hh <;> simp only [hh,↓reduceIte] at h <;>
      simp only [SignedWord.mul,dot_left,bits,SignedWord.mk.injEq] <;>
      exact ⟨True.intro,True.intro,h⟩

/-- The only nontrivial case of the ordered product comparison. -/
theorem joint (a x y : SignedWord n) (hy : B y a = true) :
    (x ⋆ a) ⋆ (y ⋆ a) = shift (!squareBit a) (x ⋆ y) := by
  rw [assoc x a,← assoc a y a,swap a y,sym a y,hy]
  have h : shift true (y ⋆ a) ⋆ a = shift true (y ⋆ a ⋆ a) := by
    exact (SignedWord.mk.injEq ..).mpr ⟨rfl,rfl,
      (show ∀ p q : Fin 4, ∀ d : Bool, phase (phase p 0 true) q d = phase (phase p q d) 0 true
        by decide) (y ⋆ a).phase a.phase (dotBits (y ⋆ a).z a.x)⟩
  rw [h,square,double,shifted]

theorem crossed (a x y : SignedWord n) : rhs a x y = shift (defect a x y) (lhs a x y) := by
  unfold rhs lhs defect
  rw [R,invariant]
  cases h : B x y with
  | false => simp [R,h,shift]
  | true =>
    simp only [R,h,linear,↓reduceIte,Bool.true_and]
    cases p : B x a <;> cases q : B y a <;> simp
    · rfl
    · exact (assoc x y a).symm
    · rw [assoc,swap a y,sym a y,q,assoc x y a]
      rfl
    · exact joint a x y q

/-- The defect is measured by the dictionary sign alone. -/
theorem readout (a x y : SignedWord n) :
    (signBit (lhs a x y) ^^ signBit (rhs a x y)) = defect a x y := by
  rw [crossed,shift_sign]
  exact (show ∀ p q : Bool, (p ^^ (p ^^ q)) = q by decide) _ _

theorem agrees (a x y : SignedWord n) : lhs a x y = rhs a x y ↔ defect a x y = false := by
  constructor
  · intro h
    rw [← readout,h,Bool.xor_self]
  · intro h
    rw [crossed,h]
    rfl

theorem square_formula (a : SignedWord n) :
    squareBit a = ((a.phase.val % 2 == 1) ^^ dotBits a.z a.x) := by
  exact (show ∀ p : Fin 4, ∀ d : Bool,
    decide (2 ≤ (phase p p d).val) = ((p.val % 2 == 1) ^^ d)
    by decide) a.phase (dotBits a.z a.x)

theorem square_word (a : SignedWord n) : a ⋆ a = shift (squareBit a) (one n) := by
  have e : ∀ p : Fin 4, ∀ d : Bool, phase p p d =
      if decide (2 ≤ (phase p p d).val) then 2 else 0 := by decide
  have h := e a.phase (dotBits a.z a.x)
  change a ⋆ a = shift (decide (2 ≤ (phase a.phase a.phase (dotBits a.z a.x)).val)) (one n)
  unfold shift
  split <;> rename_i hh <;> simp only [hh,↓reduceIte] at h <;>
    exact (SignedWord.mk.injEq ..).mpr ⟨funext fun _ => Bool.xor_self _,
      funext fun _ => Bool.xor_self _,h⟩

/-- The witness uses only an active comparison and its own ordered product. -/
theorem witness (a x : SignedWord n) (active : B x a = true) :
    defect a x (x ⋆ a) = !squareBit a := by
  rw [defect,sym x (x ⋆ a),linear,linear,self,self,sym a x,active]
  rfl

def Carries (a : SignedWord n) := ∀ x y, lhs a x y = rhs a x y

theorem carries_iff (a : SignedWord n) :
    Carries a ↔ (∀ x, B x a = false) ∨ squareBit a = true := by
  constructor
  · intro h
    cases p : squareBit a with
    | true => exact .inr rfl
    | false =>
      left
      intro x
      cases e : B x a with
      | false => rfl
      | true =>
        have q := (agrees _ _ _).mp (h x (x ⋆ a))
        rw [witness a x e,p] at q
        contradiction
  · rintro (h | h) x y <;> rw [agrees] <;> simp [defect,h]

/-- Every word length, including zero, and every one of the four phases. -/
theorem criterion (a : SignedWord n) :
    Carries a ↔ (∀ x, x ⋆ a = a ⋆ x) ∨ a ⋆ a = shift true (one n) := by
  have commute (x : SignedWord n) : B x a = false ↔ x ⋆ a = a ⋆ x := by
    constructor
    · intro h
      rw [swap x a,h]
      rfl
    · intro h
      rw [← sign_reversal,h,Bool.xor_self]
  have negative : squareBit a = true ↔ a ⋆ a = shift true (one n) := by
    constructor
    · intro h
      rw [square_word,h]
    · intro h
      rw [squareBit,h]
      rfl
  simp only [carries_iff,commute,negative]

/-- The one-cell actor X fails at Z and ZX. The actor J = XZ carries. -/
theorem cell :
    let x := ofTokens (fun (_ : Fin 1) => WordToken.X)
    let z := ofTokens (fun (_ : Fin 1) => WordToken.Z)
    let j := ofTokens (fun (_ : Fin 1) => WordToken.J)
    (signBit (lhs x z (z ⋆ x)) ^^ signBit (rhs x z (z ⋆ x))) = true ∧
      ¬ Carries x ∧ Carries j := by
  intro x z j
  refine ⟨(readout x z (z ⋆ x)).trans rfl,?_,(carries_iff j).mpr (.inr rfl)⟩
  intro h
  exact (show true ≠ false by decide) ((agrees _ _ _).mp (h z (z ⋆ x)))

#print axioms invariant
#print axioms sign_reversal
#print axioms square
#print axioms crossed
#print axioms readout
#print axioms agrees
#print axioms square_formula
#print axioms square_word
#print axioms witness
#print axioms carries_iff
#print axioms criterion
#print axioms cell
end GroupCross
