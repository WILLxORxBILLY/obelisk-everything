import Std

/-!
Invisible differences after identifying the individual signs.
The total phase lives in ℤ/4, the low bits in (ℤ/2)^n. A difference
is admissible when the parity of its bits agrees with its total phase.
Only transpositions are needed below.
-/
set_option autoImplicit false
namespace WitnessSector

abbrev Bits (n : Nat) := Fin n → Bool
variable {n : Nat}

def off : Bits n := fun _ => false
def onBits : Bits n := fun _ => true
def plus (u v : Bits n) : Bits n := fun k => u k ^^ v k
def unitBit (i : Fin n) : Bits n := fun k => decide (k = i)
def pair (i j : Fin n) : Bits n := plus (unitBit i) (unitBit j)
def transpose (i j : Fin n) (w : Bits n) : Bits n :=
  fun k => if k = i then w j else if k = j then w i else w k

def parityOn (w : Bits n) : List (Fin n) → Bool
  | [] => false
  | i :: rest => w i ^^ parityOn w rest

def parity (w : Bits n) := parityOn w (List.finRange n)
def valid (p : Fin 4) (w : Bits n) := parity w = decide (p.val % 2 = 1)

/-- The kernel contains zero, is closed under addition and relabelling,
and keeps simultaneous reversal J=(2,0) visible. -/
structure Kernel (H : Fin 4 → Bits n → Prop) : Prop where
  zero : H 0 off
  add : ∀ {p q u v}, H p u → H q v → H (p + q) (plus u v)
  admissible : ∀ {p w}, H p w → valid p w
  swap : ∀ {p w}, H p w → ∀ i j, H p (transpose i j w)
  sign : ¬ H 2 off

theorem plus_self (w : Bits n) : plus w w = off := by
  funext i
  exact Bool.xor_self _

variable {H : Fin 4 → Bits n → Prop} {p q : Fin 4} {w : Bits n}

namespace Kernel
variable (K : Kernel H)
include K

/-- Doubling any odd phase would erase J. -/
theorem even_phase (h : H p w) : p = 0 ∨ p = 2 := by
  have twice := K.add h h
  rw [plus_self] at twice
  have small : ∀ r : Fin 4, r + r ≠ 2 → r = 0 ∨ r = 2 := by decide
  exact small p fun e => K.sign (e ▸ twice)

theorem even_bits (h : H p w) : parity w = false := by
  have v := K.admissible h
  rcases K.even_phase h with rfl | rfl <;> exact v

/-- There is at most one invisible phase above any given bit pattern. -/
theorem unique_phase (hp : H p w) (hq : H q w) : p = q := by
  have both := K.add hp hq
  rw [plus_self] at both
  rcases K.even_phase hp with rfl | rfl <;> rcases K.even_phase hq with rfl | rfl <;>
    first | rfl | exact False.elim (K.sign both)

/-- Adding a difference to its transpose cancels the total phase
and every unchanged bit. -/
theorem transposition (h : H p w) {i j : Fin n} (ne : w i ≠ w j) :
    H 0 (pair i j) := by
  have hs := K.add h (K.swap h i j)
  have twice : p + p = 0 := by rcases K.even_phase h with rfl | rfl <;> rfl
  have bits : plus w (transpose i j w) = pair i j := by
    have ij : i ≠ j := fun e => ne (congrArg w e)
    have diff : (w i ^^ w j) = true := by
      cases a : w i <;> cases b : w j <;> first | rfl | exact (ne (a.trans b.symm)).elim
    funext k
    by_cases ki : k = i
    · subst k
      simp [plus,transpose,pair,unitBit,ij,diff]
    by_cases kj : k = j
    · subst k
      simp [plus,transpose,pair,unitBit,ki,Bool.xor_comm (w j) (w i),diff]
    · simp [plus,transpose,pair,unitBit,ki,kj]
  rw [twice,bits] at hs
  exact hs

/-- Opposite bits give a pair directly. Equal bits use a third position
with the opposite value, which cancels in the sum. -/
theorem all_pairs (h : H p w) {i j : Fin n} (ne : w i ≠ w j) (a b : Fin n) :
    H 0 (pair a b) := by
  by_cases eq : w a = w b
  · obtain ⟨c,hc⟩ : ∃ c, w a ≠ w c := by
      by_cases e : w a = w i
      · exact ⟨j,fun z => ne (e.symm.trans z)⟩
      · exact ⟨i,e⟩
    have sum := K.add (K.transposition h hc) (K.transposition h (show w c ≠ w b from
      fun z => hc (eq.trans z.symm)))
    have cancel : plus (pair a c) (pair c b) = pair a b := by
      funext k
      simp only [pair,plus]
      cases unitBit a k <;> cases unitBit c k <;> cases unitBit b k <;> rfl
    rw [cancel] at sum
    exact sum
  · exact K.transposition h eq

/-- Sum one pair (i,r) for every set bit i in the list.
The pivot r records its parity, so an even list of set bits leaves no residue. -/
private theorem accumulate (pairs : ∀ i j, H 0 (pair i j)) (r : Fin n) (v : Bits n)
    (l : List (Fin n)) (nd : l.Nodup) :
    H 0 (fun k => (if k ∈ l then v k else false) ^^ (parityOn v l && unitBit r k)) := by
  induction l with
  | nil => exact K.zero
  | cons i l ih =>
    have ⟨fresh,rest⟩ := List.nodup_cons.mp nd
    have take : H 0 (fun k => v i && pair i r k) := by
      cases vi : v i
      · exact K.zero
      · exact pairs i r
    have sum := K.add take (ih rest)
    have update : plus (fun k => v i && pair i r k)
          (fun k => (if k ∈ l then v k else false) ^^ (parityOn v l && unitBit r k)) =
        (fun k => (if k ∈ i :: l then v k else false) ^^ (parityOn v (i :: l) && unitBit r k)) := by
      funext k
      by_cases e : k = i
      · subst k
        simp only [plus,pair,parityOn,List.mem_cons,ite_eq_right fresh,true_or,
          ite_true,show unitBit i i = true from by simp [unitBit]]
        cases v i <;> cases unitBit r i <;> cases parityOn v l <;> rfl
      · simp only [plus,pair,parityOn,List.mem_cons,e,false_or,
          show unitBit i k = false from by simp [unitBit,e]]
        generalize (if k ∈ l then v k else false) = u
        cases u <;> cases v i <;> cases unitBit r k <;> cases parityOn v l <;> rfl
    rw [update] at sum
    exact sum

theorem generate_even (pairs : ∀ i j, H 0 (pair i j)) (r : Fin n)
    (v : Bits n) (even : parity v = false) : H 0 v := by
  have h := K.accumulate pairs r v (List.finRange n) (List.nodup_finRange n)
  unfold parity at even
  simpa only [List.mem_finRange,ite_true,even,Bool.false_and,Bool.xor_false] using h

/-- A single nonconstant invisible difference forces precisely the
kernel of total phase, including all and only the even bit patterns. -/
theorem saturated (h : H p w) {i j : Fin n} (ne : w i ≠ w j) (q : Fin 4) (v : Bits n) :
    H q v ↔ q = 0 ∧ parity v = false := by
  have all := K.generate_even (K.all_pairs h ne) i v
  constructor
  · intro hv
    have even := K.even_bits hv
    exact ⟨K.unique_phase hv (all even),even⟩
  · rintro ⟨rfl,even⟩
    exact all even

end Kernel

def Discrete (H : Fin 4 → Bits n → Prop) :=
  ∀ p w, H p w ↔ p = 0 ∧ w = off

def TotalPhase (H : Fin 4 → Bits n → Prop) :=
  ∀ p w, H p w ↔ p = 0 ∧ parity w = false

def Diagonal (H : Fin 4 → Bits n → Prop) (q : Fin 4) :=
  ∀ p w, H p w ↔ (p = 0 ∧ w = off) ∨ (p = q ∧ w = onBits)

theorem parity_ones (n : Nat) :
    parity (onBits : Bits n) = decide (n % 2 = 1) := by
  have count (l : List (Fin n)) : parityOn onBits l = decide (l.length % 2 = 1) := by
    induction l with
    | nil => rfl
    | cons i l ih =>
      rw [parityOn,ih,List.length_cons]
      by_cases odd : l.length % 2 = 1
      · rw [decide_eq_true odd,decide_eq_false (show ¬(l.length+1) % 2 = 1 by omega)]
        rfl
      · rw [decide_eq_false odd,decide_eq_true (show (l.length+1) % 2 = 1 by omega)]
        rfl
  rw [parity,count,List.length_finRange]

/-- At a fixed size, constant invisible vectors allow one extra
identification only for even n. The alternatives can coincide for n ≤ 2. -/
theorem Kernel.classification (K : Kernel H) :
    TotalPhase H ∨ Discrete H ∨
      (n % 2 = 0 ∧ ∃ q : Fin 4, (q = 0 ∨ q = 2) ∧ Diagonal H q) := by
  by_cases varying : ∃ p w, H p w ∧ ∃ i j, w i ≠ w j
  · obtain ⟨_,_,h,i,j,ne⟩ := varying
    exact .inl (K.saturated h ne)
  have constant {p w} (h : H p w) : (p = 0 ∧ w = off) ∨ w = onBits := by
    by_cases dark : ∃ i, w i = false
    · obtain ⟨i,hi⟩ := dark
      have z : w = off := by
        funext j
        cases hj : w j
        · rfl
        · exact False.elim (varying ⟨p,w,h,i,j,by rw [hi,hj]; decide⟩)
      rw [z] at h
      exact .inl ⟨K.unique_phase h K.zero,z⟩
    · right
      funext i
      cases e : w i
      · exact (dark ⟨i,e⟩).elim
      · rfl
  right
  by_cases diagonal : ∃ q, H q onBits
  · obtain ⟨q,hq⟩ := diagonal
    have even := K.even_bits hq
    rw [parity_ones] at even
    have : ¬ n % 2 = 1 := of_decide_eq_false even
    refine .inr ⟨by omega,q,K.even_phase hq,?_⟩
    intro p w
    constructor
    · intro h
      rcases constant h with z | rfl
      · exact .inl z
      · exact .inr ⟨K.unique_phase h hq,rfl⟩
    · rintro (⟨rfl,rfl⟩ | ⟨rfl,rfl⟩)
      · exact K.zero
      · exact hq
  · left
    intro p w
    constructor
    · intro h
      exact (constant h).resolve_right (fun e => diagonal ⟨p,e ▸ h⟩)
    · rintro ⟨rfl,rfl⟩
      exact K.zero

/-- Insert an unchanged slot at the front. -/
def pad (w : Bits n) : Bits (n+1) := Fin.cases false w

theorem pad_parity (w : Bits n) : parity (pad w) = parity w := by
  have same (l : List (Fin n)) : parityOn (pad w) (l.map Fin.succ) = parityOn w l := by
    induction l with
    | nil => rfl
    | cons i l ih => rw [List.map_cons,parityOn,ih,parityOn]; rfl
  rw [parity,List.finRange_succ,parityOn,same]
  exact Bool.false_xor _

/-- Any nonzero invisible difference kept on adding an unchanged slot
has phase zero and forces the entire next kernel. -/
theorem Kernel.spectator {G : Fin 4 → Bits (n+1) → Prop} (K : Kernel G)
    (h : G p (pad w)) {i : Fin n} (lit : w i = true) :
    p = 0 ∧ TotalPhase G := by
  have diff : pad w i.succ ≠ pad w 0 := by simp [pad,lit]
  have full := K.saturated h diff
  exact ⟨((full p _).mp h).1,full⟩

variable (F : (m : Nat) → Fin 4 → Bits m → Prop)
  (kernels : ∀ m, 0 < m → Kernel (F m))
include kernels

/-- With insertion alone, one invisible difference with a set bit
forces the total-phase kernel at every strictly larger size. -/
theorem all_larger (insert : ∀ m, 0 < m → ∀ q v, F m q v → F (m+1) q (pad v))
    (positive : 0 < n) (h : F n p w) {i : Fin n} (lit : w i = true) :
    p = 0 ∧ ∀ m, n < m → TotalPhase (F m) := by
  have carry (k : Nat) : ∃ u, F (n+k) p u ∧ ∃ j, u j = true := by
    induction k with
    | zero => exact ⟨w,h,i,lit⟩
    | succ k ih =>
      obtain ⟨u,hu,j,hj⟩ := ih
      exact ⟨pad u,insert (n+k) (by omega) p u hu,j.succ,hj⟩
  have next (k : Nat) : p = 0 ∧ TotalPhase (F (n+k+1)) := by
    obtain ⟨u,hu,j,hj⟩ := carry k
    exact (kernels _ (by omega)).spectator (insert _ (by omega) p u hu) hj
  refine ⟨(next 0).1,?_⟩
  intro m bigger
  have eq : m = n + (m - n - 1) + 1 := by omega
  rw [eq]
  exact (next _).2

/-- If insertion also reflects equality, the family makes a single
choice across every positive size. No finite cutoff is assumed. -/
theorem coherent_families
    (stable : ∀ m, 0 < m → ∀ q v, F (m+1) q (pad v) ↔ F m q v) :
    (∀ m, 0 < m → Discrete (F m)) ∨ (∀ m, 0 < m → TotalPhase (F m)) := by
  by_cases some : ∃ m, 0 < m ∧ ∃ q u, F m q u ∧ ∃ j, u j = true
  · obtain ⟨r,pr,q,u,hu,j,hj⟩ := some
    have later := (all_larger F kernels
      (fun m pos a v => (stable m pos a v).mpr) pr hu hj).2
    right
    intro m pos
    have descend (k : Nat) : TotalPhase (F (m+k)) → TotalPhase (F m) := by
      induction k with
      | zero => exact fun x => x
      | succ k ih =>
        intro full
        change TotalPhase (F (m+k+1)) at full
        apply ih
        intro a v
        rw [← stable (m+k) (by omega),full a (pad v),pad_parity]
    exact descend r (later (m+r) (by omega))
  · left
    intro m pos q u
    constructor
    · intro hu
      have z : u = off := by
        funext i
        cases bit : u i
        · rfl
        · exact (some ⟨m,pos,q,u,hu,i,bit⟩).elim
      rw [z] at hu
      exact ⟨(kernels m pos).unique_phase hu (kernels m pos).zero,z⟩
    · rintro ⟨rfl,rfl⟩
      exact (kernels m pos).zero

end WitnessSector

#print axioms WitnessSector.Kernel.even_phase
#print axioms WitnessSector.Kernel.unique_phase
#print axioms WitnessSector.Kernel.transposition
#print axioms WitnessSector.Kernel.all_pairs
#print axioms WitnessSector.Kernel.generate_even
#print axioms WitnessSector.Kernel.saturated
#print axioms WitnessSector.Kernel.classification
#print axioms WitnessSector.Kernel.spectator
#print axioms WitnessSector.all_larger
#print axioms WitnessSector.coherent_families

namespace WitnessSector
variable {n : Nat}

/-- Agreement on valid phase records, written on raw coordinates.
The only translation assumed is a simultaneous local turn at one slot.
It suffices to assume reflexivity at the origin. -/
structure TurnTest (R : Fin 4 → Bits n → Fin 4 → Bits n → Prop) : Prop where
  origin : R 0 off 0 off
  domain : ∀ {a x b y}, R a x b y → valid a x ∧ valid b y
  trans : ∀ {a x b y c z}, R a x b y → R b y c z → R a x c z
  turn : ∀ {a x b y}, R a x b y → ∀ i,
    R (a + 1) (plus x (unitBit i)) (b + 1) (plus y (unitBit i))
  swap : ∀ {a x b y}, R a x b y → ∀ i j, R a (transpose i j x) b (transpose i j y)
  sign : ¬R 0 off 2 off

private theorem plus_cancel (x y : Bits n) : plus (plus x y) y = x := by
  funext i
  simp only [plus,Bool.xor_assoc,Bool.xor_self,Bool.xor_false]

private theorem plus_left_cancel (x y : Bits n) : plus x (plus x y) = y := by
  funext i
  simp only [plus,← Bool.xor_assoc,Bool.xor_self,Bool.false_xor]

private theorem plus_comm (x y : Bits n) : plus x y = plus y x := by
  funext i
  exact Bool.xor_comm _ _

private theorem plus_off (x : Bits n) : plus x off = x := by
  funext i
  exact Bool.xor_false _

namespace TurnTest
variable {R : Fin 4 → Bits n → Fin 4 → Bits n → Prop}
  (T : TurnTest R) {a b p : Fin 4} {x y w : Bits n}
include T

/-- Turn just the slots where the requested mask has a set bit. -/
private theorem translate_bits (h : R a x b y) (v : Bits n) :
    ∃ r, R (a + r) (plus x v) (b + r) (plus y v) := by
  let mask (l : List (Fin n)) : Bits n := fun k => if k ∈ l then v k else false
  have go (l : List (Fin n)) (nd : l.Nodup) :
      ∃ r, R (a + r) (plus x (mask l)) (b + r) (plus y (mask l)) := by
    induction l with
    | nil =>
      have zero : ∀ m : Fin 4, m + 0 = m := by decide
      refine ⟨0,?_⟩
      change R (a + 0) (plus x off) (b + 0) (plus y off)
      rw [zero,zero,plus_off,plus_off]
      exact h
    | cons i l ih =>
      have ⟨fresh,rest⟩ := List.nodup_cons.mp nd
      obtain ⟨r,hr⟩ := ih rest
      cases vi : v i
      · have stay : mask (i :: l) = mask l := by
          funext k
          by_cases e : k = i
          · subst k
            simp [mask,fresh,vi]
          · simp [mask,e]
        rw [stay]
        exact ⟨r,hr⟩
      · have step (u : Bits n) :
            plus u (mask (i :: l)) = plus (plus u (mask l)) (unitBit i) := by
          funext k
          by_cases e : k = i
          · subst k
            simp [plus,mask,fresh,vi,unitBit]
          · simp [plus,mask,e,unitBit]
        have assoc : ∀ m k : Fin 4, m + (k + 1) = m + k + 1 := by decide
        refine ⟨r + 1,?_⟩
        rw [assoc,assoc,step,step]
        exact T.turn hr i
  simpa only [mask,List.mem_finRange,ite_true] using go (List.finRange n) (List.nodup_finRange n)

/-- Any valid first record can be reached. Two extra turns at the same
slot correct a remaining discrepancy of two in total phase. -/
theorem relocate (i : Fin n) (h : R a x b y) (ok : valid p w) :
    R p w (b + (p - a)) (plus y (plus x w)) := by
  obtain ⟨r,hr⟩ := T.translate_bits h (plus x w)
  rw [plus_left_cancel] at hr
  have matchLow := (T.domain hr).1.symm.trans ok
  have two : ∀ m q : Fin 4, decide (m.val % 2 = 1) = decide (q.val % 2 = 1) →
      q = m ∨ q = m + 1 + 1 := by decide
  rcases two (a + r) p matchLow with e | e
  · have fix : ∀ m q : Fin 4, m + q - m = q := by decide
    rw [e,fix]
    exact hr
  · have fix : ∀ m q k : Fin 4, k + (m + q + 1 + 1 - m) = k + q + 1 + 1 := by decide
    have twice := T.turn (T.turn hr i) i
    rw [plus_cancel,plus_cancel] at twice
    rw [e,fix]
    exact twice

/-- Agreement of two records is determined exactly by their difference. -/
theorem difference (i : Fin n) (ok : valid a x) :
    R a x b y ↔ R 0 off (b - a) (plus y x) := by
  constructor
  · intro h
    have move := T.relocate i h (T.domain T.origin).1
    have eq : ∀ m k : Fin 4, k + (0 - m) = k - m := by decide
    rw [eq,plus_off] at move
    exact move
  · intro h
    have move := T.relocate i h ok
    have eq : ∀ m k : Fin 4, k - m + (m - 0) = k := by decide
    rw [eq,plus_comm off,plus_off,plus_cancel] at move
    exact move

/-- The structural hypotheses for the classification follow from
local turns, label symmetry, transitivity and protection of the sign. -/
theorem kernel (i : Fin n) : Kernel (R 0 off) where
  zero := T.origin
  admissible h := (T.domain h).2
  sign := T.sign
  swap := by
    intro p v h j k
    have hs := T.swap h j k
    have e : transpose j k off = off := by
      funext l
      simp [transpose,off]
    rw [e] at hs
    exact hs
  add := by
    intro p q u v h g
    have moved := T.relocate i h (T.domain g).2
    have zero : ∀ m : Fin 4, m - 0 = m := by decide
    rw [zero,plus_comm off,plus_off] at moved
    exact T.trans g moved

end TurnTest
end WitnessSector
#print axioms WitnessSector.TurnTest.relocate
#print axioms WitnessSector.TurnTest.difference
#print axioms WitnessSector.TurnTest.kernel
