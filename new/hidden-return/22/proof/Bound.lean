import Std
set_option autoImplicit false
namespace Relay
abbrev Bits := List Bool
def cube : Nat → List Bits
| 0 => [[]]
| n+1 => (cube n).map (false :: ·) ++ (cube n).map (true :: ·)

theorem size (n : Nat) : (cube n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [cube, ih, Nat.pow_succ]; omega

theorem full (n : Nat) (w : Bits) : w ∈ cube n ↔ w.length = n := by
  induction n generalizing w with
  | zero => simp [cube]
  | succ n ih =>
    cases w with
    | nil => simp [cube]
    | cons b t => cases b <;> simp [cube,ih]

theorem distinct (n : Nat) : (cube n).Nodup := by
  induction n with
  | zero => simp [cube]
  | succ n ih =>
    rw [cube,List.nodup_append]
    have pre (b : Bool) : ((cube n).map (b :: ·)).Nodup := by
      apply List.pairwise_map.mpr
      exact List.Pairwise.imp (fun h q => h (List.cons.inj q).2) ih
    exact ⟨pre false,pre true, by simp⟩

theorem bound (l r : List Bits) (h : l.Nodup) (inc : ∀ x ∈ l, x ∈ r) :
    l.length ≤ r.length := by
  induction l generalizing r with
  | nil => simp
  | cons a t ih =>
    have ar := inc a (by simp)
    have nn := List.nodup_cons.mp h
    have le := ih (r.erase a) nn.2 (by
      intro x hx
      have ne : x ≠ a := by intro eq;subst x;exact nn.1 hx
      exact (List.mem_erase_of_ne ne).mpr (inc x (by simp [hx])))
    rw [List.length_erase_of_mem ar] at le
    have pos : 0 < r.length := by cases r with
                                 | nil => simp at ar
                                 | cons => simp
    simp only [List.length_cons]
    omega

def add (x y : Bits) := List.zipWith xor x y

theorem addLen (x y : Bits) : (add x y).length = min x.length y.length := by
  simp [add]
theorem selfAdd (x : Bits) : add x x = List.replicate x.length false := by
  induction x with
  | nil => rfl
  | cons a t ih => cases a <;> simp [add,List.replicate_succ] at ih ⊢ <;> exact ih
theorem cancel (x y : Bits) (h : x.length = y.length)
    (hz : add x y = List.replicate x.length false) : x = y := by
  induction x generalizing y with
  | nil => cases y <;> simp_all
  | cons a t ih =>
    cases y with
    | nil => simp at h
    | cons b r =>
      simp only [List.length_cons,Nat.succ.injEq] at h
      change (xor a b :: add t r) = _ at hz
      rw [List.length_cons,List.replicate_succ] at hz
      have z := List.cons.inj hz
      have ab : a = b := by cases a <;> cases b <;> simp_all
      rw [ab,ih r h z.2]

-- A later element enters at the left when its bit is true. Its contribution
-- to a previous rank changes by that bit. For an even rank its own bit
-- contributes once because the number of predecessors is odd.
def rankShift (b : Bool) (later : Bits) := xor b ((later.countP id) % 2 == 1)
theorem place (b : Bool) (prefixCount : Nat) (later : Bits)
    (odd : prefixCount % 2 = 1) :
    rankShift b later = false ↔
      ((if b then 0 else prefixCount) + later.countP id) % 2 = 1 := by
  cases b <;> simp [rankShift] <;> omega

-- Every even-rank equation is a sum of the indicated insertion bits.
def parity (v : Bits) := v.foldr xor false
theorem parityAdd (x y : Bits) (h : x.length = y.length) :
    parity (add x y) = xor (parity x) (parity y) := by
  induction x generalizing y with
  | nil => cases y <;> simp_all [parity,add]
  | cons a x ih =>
    cases y with
    | nil => simp at h
    | cons b y =>
      have e := ih y (by simpa using h)
      change xor (xor a b) (parity (add x y)) = xor (xor a (parity x)) (xor b (parity y))
      rw [e]
      cases a <;> cases b <;> cases parity x <;> cases parity y <;> rfl

-- Uniform lower bound after reducing legal histories to homogeneous parity tests.
theorem cost (d tests writes : Nat) (check : Bits → Bits)
    (len : ∀ x : Bits, x.length = d → (check x).length = tests)
    (linear : ∀ x y : Bits, x.length = d → y.length = d →
      check (add x y) = add (check x) (check y))
    (unique : ∀ x : Bits, x.length = d → check x = List.replicate tests false →
      x = List.replicate d false)
    (price : 2*tests ≤ writes) : 2*d ≤ writes := by
  have inj : ∀ x ∈ cube d, ∀ y ∈ cube d, check x = check y → x = y := by
    intro x hx y hy eq
    rw [full] at hx hy
    have z := unique (add x y) (by simp [addLen,hx,hy]) (by
      rw [linear x y hx hy,eq,selfAdd,len y hy])
    apply cancel x y (by omega)
    rw [hx,z]
  have nd : ((cube d).map check).Nodup := by
    have general (l : List Bits) (hl : l.Nodup) (sub : ∀ x ∈ l, x ∈ cube d) :
        (l.map check).Nodup := by
      induction l with
      | nil => simp
      | cons a t ih =>
        rw [List.map_cons,List.nodup_cons]
        have h := List.nodup_cons.mp hl
        refine ⟨?_,ih h.2 (fun x hx => sub x (by simp [hx]))⟩
        intro hm
        obtain ⟨y,hy,eq⟩ := List.mem_map.mp hm
        have e := inj y (sub y (by simp [hy])) a (sub a (by simp)) eq
        subst y
        exact h.1 hy
    exact general _ (distinct d) (fun _ h => h)
  have le := bound _ (cube tests) nd (by
    intro a ha
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
    exact (full tests _).mpr (len x ((full d x).mp hx)))
  rw [List.length_map,size,size] at le
  have dt := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp le
  omega
#print axioms size
#print axioms full
#print axioms distinct
#print axioms bound
#print axioms addLen
#print axioms selfAdd
#print axioms cancel
#print axioms place
#print axioms parityAdd
#print axioms cost
end Relay
