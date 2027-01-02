import ForceDictionary
import Std
open ObeliskDictionary
namespace Integration32

theorem tokens : allDictWords.length = 32 := dict_exact_32_unique_tokens.1
def seen (_ : Fin 2) := false
def target (i : Fin 2) := i.val == 1
theorem twin : evalForce seen false target = .free 0 1 := by decide

-- The tag (i0,i1;i2,i3) contributes exactly the same square and polar
-- correction as the shear of the old label. All parameters are bits.
def cross (x y : BitVec 4) := ((x &&& (y >>> 2)) ^^^ (y &&& (x >>> 2))) &&& 3
def correction (x : BitVec 4) := (x &&& (x >>> 2)) &&& 3
theorem polarization (x y : BitVec 4) :
  correction (x ^^^ y) ^^^ correction x ^^^ correction y = cross x y := by
  revert x y
  decide +kernel

-- The total product label separates the tuple iff difference tests separate.
theorem join (a b c d e f : BitVec 14)
    (ab : a ^^^ b = d ^^^ e → a = d ∧ b = e)
    (third : c ≠ f → (a ^^^ d) ^^^ (b ^^^ e) ≠ c ^^^ f)
    (eq : a ^^^ b ^^^ c = d ^^^ e ^^^ f) : a = d ∧ b = e ∧ c = f := by
  have cf : c = f := by
    apply Classical.byContradiction
    intro bad
    apply third bad
    calc
      _ = ((a ^^^ b) ^^^ c) ^^^ ((d ^^^ e) ^^^ c) := by
        rw [BitVec.xor_assoc (a ^^^ b) c, BitVec.xor_comm c ((d ^^^ e) ^^^ c),
            BitVec.xor_assoc (d ^^^ e), BitVec.xor_self, BitVec.xor_zero,
            BitVec.xor_assoc a, BitVec.xor_assoc a, ← BitVec.xor_assoc d b,
            BitVec.xor_comm d b, BitVec.xor_assoc b]
      _ = c ^^^ f := by
        rw [eq, BitVec.xor_comm (d ^^^ e) f, BitVec.xor_assoc,
            ← BitVec.xor_assoc (d ^^^ e), BitVec.xor_self, BitVec.zero_xor, BitVec.xor_comm]
  rw [cf] at eq
  have h := congrArg (fun v => v ^^^ f) eq
  simp only [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero] at h
  exact ⟨(ab h).1,(ab h).2,cf⟩

-- No odd relation of response forms can be assigned constant one.
theorem parity (a b c d e : Bool) (u : a = true) (v : b = true)
    (w : c = true) (x : d = true) (y : e = true)
    (z : a ^^ b ^^ c ^^ d ^^ e = false) : False := by
  simp [u,v,w,x,y] at z
theorem qubits (h : Nat) : (128*4^h)^2 = 4 * 16^(3+h) := by
  rw [Nat.mul_pow, ← Nat.pow_mul, Nat.mul_comm h 2, Nat.pow_mul, Nat.pow_add,
      ← Nat.mul_assoc]
theorem linearBound (sent rotations kept : Nat)
    (h : 16 ≤ kept + 2*sent + rotations) (p : kept ≤ 4)
    (s : sent ≤ 5) : rotations ≥ 2 := by omega
theorem bias (sing pair triple four miss : Int)
    (a : sing ≤ 4*512) (b : 0 ≤ pair) (c : triple ≤ 4*2048)
    (d : -32768 ≤ four)
    (e : 65536-sing+pair-triple+four ≤ 16*miss) : 1408 ≤ miss := by omega
theorem ordered (n : Nat) (p : 88 ≤ n) (q : n%16=0) : 96 ≤ n := by omega
theorem witness : (0:BitVec 14) ^^^ 0 ^^^ 0 = (1:BitVec 14) ^^^ 0 ^^^ 1 := by decide
theorem count : 16^3 = 4096 := by decide
theorem extension : 128*4 = 512 := by decide
theorem width : 2^6 = 64 := by decide
theorem k17 : (17*16*2)%256 = 32 := by decide
theorem k18 : (48960:Nat)%256 = 64 := by decide
theorem k65 : (8320:Nat)%256 = 128 := by decide
theorem points : 135*35 = 4725 := by decide
theorem gap : 4^4*11/32 = 88 := by decide
#print axioms polarization
#print axioms join
#print axioms parity
#print axioms qubits
#print axioms bias
end Integration32
