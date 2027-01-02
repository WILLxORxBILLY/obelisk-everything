import Std

namespace Obelisk.Cone
abbrev W := BitVec 6
def pf (x : W) : Bool :=
  (x[0] && x[5]) ^^ (x[1] && x[4]) ^^ (x[2] && x[3])
def simple (a b : BitVec 4) : W :=
  let f (i j : Nat) := (a.getLsbD i && b.getLsbD j) ^^ (a.getLsbD j && b.getLsbD i)
  BitVec.ofBool (f 2 3) ++ BitVec.ofBool (f 1 3) ++ BitVec.ofBool (f 0 3) ++
    BitVec.ofBool (f 1 2) ++ BitVec.ofBool (f 0 2) ++ BitVec.ofBool (f 0 1)
theorem decomposable (a b : BitVec 4) : pf (simple a b) = false := by
  decide +revert

local instance : Std.Commutative Bool.xor := ⟨Bool.xor_comm⟩
def term (x y a b : Bool) := (x ^^ a) && (y ^^ b)
theorem zero (x y a b c d e f : Bool) :
    ((x && y) ^^ term x y a b ^^ term x y c d ^^ term x y e f ^^
     term (x ^^ a) (y ^^ b) c d ^^ term (x ^^ a) (y ^^ b) e f ^^
     term (x ^^ c) (y ^^ d) e f ^^ term (x ^^ a ^^ c) (y ^^ b ^^ d) e f) = false := by
  decide +revert

theorem corner (z a b c : W) (h0 : pf z = false)
    (ha : pf (z ^^^ a) = false) (hb : pf (z ^^^ b) = false) (hc : pf (z ^^^ c) = false)
    (hab : pf (z ^^^ a ^^^ b) = false) (hac : pf (z ^^^ a ^^^ c) = false)
    (hbc : pf (z ^^^ b ^^^ c) = false) : pf (z ^^^ a ^^^ b ^^^ c) = false := by
  let F (i j : Nat) := fun (v : W) => v.getLsbD i && v.getLsbD j
  let S (p : W → Bool) := p z ^^ p (z ^^^ a) ^^ p (z ^^^ b) ^^ p (z ^^^ c) ^^
    p (z ^^^ a ^^^ b) ^^ p (z ^^^ a ^^^ c) ^^ p (z ^^^ b ^^^ c) ^^ p (z ^^^ a ^^^ b ^^^ c)
  have piece (i j : Nat) : S (F i j) = false := by
    simp only [S, F, BitVec.getLsbD_xor]
    exact zero _ _ _ _ _ _ _ _
  have eq : S pf = (S (F 0 5) ^^ S (F 1 4) ^^ S (F 2 3)) := by
    simp only [S, F, pf, BitVec.getLsbD_eq_getElem (by decide : 0 < 6),
      BitVec.getLsbD_eq_getElem (by decide : 1 < 6), BitVec.getLsbD_eq_getElem (by decide : 2 < 6),
      BitVec.getLsbD_eq_getElem (by decide : 3 < 6), BitVec.getLsbD_eq_getElem (by decide : 4 < 6),
      BitVec.getLsbD_eq_getElem (by decide : 5 < 6)]
    ac_rfl
  rw [piece, piece, piece] at eq
  simpa only [S, h0, ha, hb, hc, hab, hac, hbc, Bool.false_xor] using eq

def columns : List W := [32,33,34,36,40,48,35,37,41,49,38,42,50,44,52,56]
set_option maxRecDepth 4096
set_option maxHeartbeats 3000000

theorem two_bad (x : W) : (List.range 64).any (fun i =>
    pf (BitVec.ofNat 6 i) && pf (BitVec.ofNat 6 i ^^^ x)) = true := by
  decide +revert

theorem either (x : W) : (x ||| 32) = x ∨ (x ||| 32) = (x ^^^ 32) := by decide +revert

/-- No invertible linear choice of coordinates puts all sixteen columns on the cone.
Surjectivity suffices, so we never assume a specific choice of the six labels. -/
theorem forbidden (f : W → W)
    (lin : ∀ a b, f (a ^^^ b) = f a ^^^ f b)
    (onto : ∀ y, ∃ x, f x = y)
    (init : ∀ x ∈ columns, pf (f x) = false) : False := by
  have step (z a b c : W) (h0 : pf (f z) = false)
      (ha : pf (f (z ^^^ a)) = false) (hb : pf (f (z ^^^ b)) = false)
      (hc : pf (f (z ^^^ c)) = false)
      (hab : pf (f (z ^^^ a ^^^ b)) = false) (hac : pf (f (z ^^^ a ^^^ c)) = false)
      (hbc : pf (f (z ^^^ b ^^^ c)) = false) :
      pf (f (z ^^^ a ^^^ b ^^^ c)) = false := by
    simp only [lin] at *
    exact corner _ _ _ _ h0 ha hb hc hab hac hbc
  have h32 : pf (f 32) = false := init 32 (by decide)
  have h33 : pf (f 33) = false := init 33 (by decide)
  have h34 : pf (f 34) = false := init 34 (by decide)
  have h36 : pf (f 36) = false := init 36 (by decide)
  have h40 : pf (f 40) = false := init 40 (by decide)
  have h48 : pf (f 48) = false := init 48 (by decide)
  have h35 : pf (f 35) = false := init 35 (by decide)
  have h37 : pf (f 37) = false := init 37 (by decide)
  have h38 : pf (f 38) = false := init 38 (by decide)
  have h41 : pf (f 41) = false := init 41 (by decide)
  have h42 : pf (f 42) = false := init 42 (by decide)
  have h44 : pf (f 44) = false := init 44 (by decide)
  have h49 : pf (f 49) = false := init 49 (by decide)
  have h50 : pf (f 50) = false := init 50 (by decide)
  have h52 : pf (f 52) = false := init 52 (by decide)
  have h56 : pf (f 56) = false := init 56 (by decide)
  have h39 : pf (f 39) = false := step 32 1 2 4 h32 h33 h34 h36 h35 h37 h38
  have h43 : pf (f 43) = false := step 32 1 2 8 h32 h33 h34 h40 h35 h41 h42
  have h45 : pf (f 45) = false := step 32 1 4 8 h32 h33 h36 h40 h37 h41 h44
  have h46 : pf (f 46) = false := step 32 2 4 8 h32 h34 h36 h40 h38 h42 h44
  have h51 : pf (f 51) = false := step 32 1 2 16 h32 h33 h34 h48 h35 h49 h50
  have h53 : pf (f 53) = false := step 32 1 4 16 h32 h33 h36 h48 h37 h49 h52
  have h54 : pf (f 54) = false := step 32 2 4 16 h32 h34 h36 h48 h38 h50 h52
  have h57 : pf (f 57) = false := step 32 1 8 16 h32 h33 h40 h48 h41 h49 h56
  have h58 : pf (f 58) = false := step 32 2 8 16 h32 h34 h40 h48 h42 h50 h56
  have h60 : pf (f 60) = false := step 32 4 8 16 h32 h36 h40 h48 h44 h52 h56
  have h47 : pf (f 47) = false := step 40 1 2 4 h40 h41 h42 h44 h43 h45 h46
  have h55 : pf (f 55) = false := step 48 1 2 4 h48 h49 h50 h52 h51 h53 h54
  have h59 : pf (f 59) = false := step 48 1 2 8 h48 h49 h50 h56 h51 h57 h58
  have h61 : pf (f 61) = false := step 48 1 4 8 h48 h49 h52 h56 h53 h57 h60
  have h62 : pf (f 62) = false := step 48 2 4 8 h48 h50 h52 h56 h54 h58 h60
  have h63 : pf (f 63) = false := step 56 1 2 4 h56 h57 h58 h60 h59 h61 h62
  have high (x : W) : pf (f (x ||| 32)) = false := by
    have cover : (x ||| 32) ∈ ([32, 33, 34, 36, 40, 48, 35, 37, 38, 41, 42, 44, 49, 50, 52, 56, 39, 43, 45, 46, 51, 53, 54, 57, 58, 60, 47, 55, 59, 61, 62, 63] : List W) := by decide +revert
    simp only [List.mem_cons, List.not_mem_nil, or_false] at cover
    rcases cover with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;> rw [h] <;> assumption
  obtain ⟨i, _, e⟩ := List.any_eq_true.mp (two_bad (f 32))
  obtain ⟨x, hx⟩ := onto (BitVec.ofNat 6 i)
  rw [← hx, ← lin] at e
  have pick := either x
  have hz := high x
  have p := Bool.and_eq_true _ _ |>.mp e
  rcases pick with h | h
  · rw [h] at hz
    exact Bool.noConfusion (hz.symm.trans p.1)
  · rw [h] at hz
    exact Bool.noConfusion (hz.symm.trans p.2)

#print axioms decomposable
#print axioms corner
#print axioms forbidden
end Obelisk.Cone
