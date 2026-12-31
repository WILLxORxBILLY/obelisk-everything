import Init

namespace Blueprint19
set_option autoImplicit false
abbrev W := BitVec
abbrev Pairing (r : Nat) := W r → W r → Bool

def turn {r} (B : Pairing r) (a x : W r) : W r :=
  if B a x then x ^^^ a else x

def run {r} (B : Pairing r) (actors : List (W r)) (x : W r) : W r :=
  actors.foldl (fun y a => turn B a y) x

structure Form {r} (B : Pairing r) : Prop where
  alt : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  linear : ∀ x y z, B x (y ^^^ z) = (B x y ^^ B x z)

variable {r n : Nat} {B : Pairing r}

theorem Form.left (F : Form B) (x y z : W r) :
    B (x ^^^ y) z = (B x z ^^ B y z) := by
  rw [F.sym _ z, F.linear, F.sym z x, F.sym z y]

theorem Form.single (F : Form B) (a x : W r) :
    turn B a (turn B a x) = x := by
  cases h : B a x <;> simp [turn,h,F.linear,F.alt,BitVec.xor_assoc]

theorem Form.undo (F : Form B) (w : List (W r)) (x : W r) :
    run B w.reverse (run B w x) = x := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    rw [List.reverse_cons]
    unfold run at *
    simp only [List.foldl_append,List.foldl_cons,List.foldl_nil,ih,F.single]

theorem Form.isometry (F : Form B) (w : List (W r)) (x y : W r) :
    B (run B w x) (run B w y) = B x y := by
  induction w generalizing x y with
  | nil => rfl
  | cons a w ih =>
    change B (run B w (turn B a x)) (run B w (turn B a y)) = _
    rw [ih]
    cases h : B a x <;> cases k : B a y <;>
      simp [turn,h,k,F.left,F.linear,F.sym x a,F.alt]

/-- All changes for a fixed word belong to the XOR sums of its actors.
    Repeated sums are harmless. The actor list cannot depend on x. -/
def changes : List (W r) → List (W r)
  | [] => [0]
  | a::t => changes t ++ (changes t).map (fun v => a ^^^ v)

theorem capacity (w : List (W r)) : (changes w).length = 2 ^ w.length := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [changes,ih,Nat.pow_succ,Nat.mul_two]

theorem displacement (B : Pairing r) (w : List (W r)) (x : W r) :
    x ^^^ run B w x ∈ changes w := by
  induction w generalizing x with
  | nil => simp [run,changes]
  | cons a w ih =>
    change x ^^^ run B w (turn B a x) ∈ changes (a::w)
    rw [changes]
    cases h : B a x with
    | false => simp only [turn,h,ite_false,Bool.false_eq_true]
               exact List.mem_append_left _ (ih x)
    | true =>
      apply List.mem_append_right
      apply List.mem_map.mpr
      refine ⟨_,ih (x ^^^ a),?_⟩
      simp only [turn,h,ite_true]
      rw [← BitVec.xor_assoc,BitVec.xor_comm a,BitVec.xor_assoc x a a,BitVec.xor_self,BitVec.xor_zero]

/-- A list covering the injective image of an m-bit test family has ≥2^m entries. -/
theorem coverage {α : Type} {m : Nat} (f : W m → α)
    (inject : ∀ x y, f x = f y → x = y) (pool : List α)
    (included : ∀ x, f x ∈ pool) : 2 ^ m ≤ pool.length := by
  let l := List.range (2^m)
  let g := fun i => f (BitVec.ofNat m i)
  have nodup : (l.map g).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ (show l.Nodup from List.nodup_range)
    intro i j hi hj neq eq
    have he := congrArg BitVec.toNat (inject _ _ eq)
    rw [BitVec.toNat_ofNat,BitVec.toNat_ofNat,
        Nat.mod_eq_of_lt (List.mem_range.mp hi),Nat.mod_eq_of_lt (List.mem_range.mp hj)] at he
    exact neq he
  have bound := nodup.length_le_of_subset (l₂ := pool) (by
    intro a ha
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp ha
    exact included _)
  simpa [l] using bound

theorem lengthBound {m : Nat} (B : Pairing r) (w : List (W r))
    (start : W m → W r) (observe : W r → W n) (f : W m → W n)
    (seen : ∀ i, observe (start i ^^^ run B w (start i)) = f i)
    (inject : ∀ x y, f x = f y → x = y) : m ≤ w.length := by
  have h := coverage f inject ((changes w).map observe) (by
    intro i
    exact List.mem_map.mpr ⟨_, displacement B w (start i), seen i⟩)
  rw [List.length_map,capacity] at h
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp h

#print axioms Form.undo
#print axioms Form.isometry
#print axioms displacement
#print axioms coverage
#print axioms lengthBound
end Blueprint19
