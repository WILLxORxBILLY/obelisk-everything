import CrossingPeriod

/-! A normalized weak cyclic lift in the scalar two-site sector. Natural
indices with periodic data present the finite cyclic group. All structure
maps may vary and need only be periodic modulo a turn. The comparison
at i,j runs from the successive maps to the chosen map at i+j. -/
namespace Cross
open Junction
set_option maxHeartbeats 1500000

abbrev Family := Nat → Arrow
abbrev Cells := Nat → Nat → Cell K4

structure Action (F : Obj) (p : Arrow) (n : Nat) (L : Family) (c : Cells) : Prop where
  maps : ∀ i, Hom F (pull F (atRow i)) (L i)
  generator : L 1 = p
  unit : ∀ x y, Zero (L 0 x y)
  period : ∀ i x y, Zero (L (i+n) x y - L i x y)
  normalized : ∀ i x, Zero (c 0 i x) ∧ Zero (c i 0 x)
  stable : ∀ i j x, Zero (c i j (halfTurn x) - c i j x)
  left : ∀ i j x, Zero (c (i+n) j x - c i j x)
  right : ∀ i j x, Zero (c i (j+n) x - c i j x)
  fill : ∀ i j x y, Zero (c i j y - c i j x - L (i+j) x y +
    L i x y + L j (atRow i x) (atRow i y))
  assoc : ∀ i j k x, Zero (c i j x + c (i+j) k x - c j k (atRow i x) - c i (j+k) x)

def Cyclic (F : Obj) (p : Arrow) (n : Nat) :=
  0 < n ∧ n % 2 = 0 ∧ ∃ L c, Action F p n L c

theorem rowSucc (i : Nat) (x : K4) : atRow (i+1) x = turn (atRow i x) := by
  induction i generalizing x with
  | zero => rfl
  | succ i ih => exact ih (turn x)

theorem rightSum (p : Arrow) (i : Nat) (x y : K4) :
    repeats p (i+1) x y = repeats p i x y + p (atRow i x) (atRow i y) := by
  induction i generalizing x y with
  | zero => simp [repeats,plus,nil,rotL,restrictLine,atRow]
  | succ i ih =>
    change p x y + repeats p (i+1) (turn x) (turn y) = p x y +
      repeats p i (turn x) (turn y) + p (atRow i (turn x)) (atRow i (turn y))
    rw [ih]
    omega

def acc (c : Cells) : Nat → Cell K4
  | 0 => fun _ => 0
  | i+1 => fun x => acc c i x + c i 1 x

variable {F : Obj} {p : Arrow} {L : Family} {c : Cells} {n : Nat}

theorem telescope (a : Action F p n L c) (i : Nat) (x y : K4) :
    Zero (acc c i y - acc c i x - L i x y + repeats p i x y) := by
  induction i with
  | zero =>
    have h := a.unit x y
    simp only [acc,repeats,nil,Zero] at h ⊢
    omega
  | succ i ih =>
    have h := a.fill i 1 x y
    rw [a.generator] at h
    rw [rightSum]
    simp only [acc,Zero] at h ih ⊢
    omega

theorem slideSum (a : Action F p n L c) (i : Nat) (x : K4) :
    Zero (acc c i (turn x) - acc c i x + c 1 i x - c i 1 x) := by
  induction i with
  | zero =>
    have h := (a.normalized 1 x).2
    have l := (a.normalized 1 x).1
    simp only [Zero,acc] at h l ⊢
    omega
  | succ i ih =>
    have h := a.assoc 1 i 1 x
    rw [Nat.add_comm 1 i,show atRow 1 x = turn x by rfl] at h
    simp only [Zero,acc] at h ih ⊢
    omega

theorem necessary (a : Action F p n L c) : Slides p n := by
  refine ⟨acc c n,?_,?_⟩
  · intro x
    have u := slideSum a n x
    have v := (a.normalized 1 x).2
    have k := a.right 1 0 x
    have y := a.left 0 1 x
    have z := (a.normalized 1 x).1
    simp only [Zero,Nat.zero_add] at u v k y z ⊢
    omega
  · intro x y
    have u := telescope a n x y
    have v := a.unit x y
    have k := a.period 0 x y
    simp only [Zero,Nat.zero_add] at u v k ⊢
    omega

theorem rowHalf (i : Nat) (x : K4) :
    atRow i (halfTurn x) = halfTurn (atRow i x) := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [rowSucc,rowSucc,ih]
    exact (by decide : ∀ x, turn (halfTurn x) = halfTurn (turn x)) _

theorem powers (e : Exchanges F p) (i : Nat) :
    Hom F (pull F (atRow i)) (repeats p i) := by
  induction i with
  | zero => exact unit F
  | succ i ih =>
    have k : Hom F (rotF F) p := e
    exact chain k (rotate ih)

theorem splitSum (p : Arrow) (i j : Nat) (x y : K4) :
    repeats p (i+j) x y = repeats p i x y + repeats p j (atRow i x) (atRow i y) := by
  induction i generalizing x y with
  | zero => simp [atRow,repeats,nil]
  | succ i ih =>
    rw [Nat.succ_add]
    change p x y + repeats p (i+j) (turn x) (turn y) = p x y +
      repeats p i (turn x) (turn y) + repeats p j (atRow i (turn x)) (atRow i (turn y))
    rw [ih]
    omega

theorem trivialReturn (h : Slides p n) (x y : K4) : Zero (repeats p n x y) := by
  obtain ⟨u,a,b⟩ := h
  have uniform (v : K4) : Zero (u v - u 0) := by
    have i : Zero (u 1-u 0) := a 0
    have j : Zero (u 2-u 1) := a 1
    have k : Zero (u 3-u 2) := a 2
    have cases4 : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 :=
      (by decide : ∀ z : K4, z = 0 ∨ z = 1 ∨ z = 2 ∨ z = 3) _
    unfold Zero at *
    rcases cases4 with r|r|r|r <;> subst v <;> omega
  have m := uniform x
  have k := uniform y
  have v := b x y
  unfold Zero at m k v ⊢
  omega

theorem sufficient (e : Exchanges F p) (h : Slides p n) :
    Action F p n (repeats p) (fun _ _ _ => 0) := by
  refine ⟨powers e,?_,fun _ _ => rfl,?_,fun _ _ => ⟨rfl,rfl⟩,
    fun _ _ _ => rfl,fun _ _ _ => rfl,fun _ _ _ => rfl,?_,fun _ _ _ _ => rfl⟩
  · funext x y
    simp [repeats,nil,rotL,restrictLine,plus]
  · intro i x y
    rw [splitSum]
    have k := trivialReturn h (atRow i x) (atRow i y)
    unfold Zero at k ⊢
    omega
  · intro i j x y
    rw [splitSum]
    simp only [Zero]
    omega

theorem action_iff (f : invariant F halfTurn) (e : Exchanges F p)
    (m : Nat) (hm : 0 < m) :
    Cyclic F p (2*m) ↔ ((m:Int) * lag p) % 16 = 0 := by
  rw [← slide_iff f e m]
  exact ⟨fun ⟨_,_,_,_,a⟩ => necessary a,
    fun k => ⟨by omega,by omega,_,_,sufficient e k⟩⟩

end Cross
#print axioms Cross.rowSucc
#print axioms Cross.rightSum
#print axioms Cross.telescope
#print axioms Cross.slideSum
#print axioms Cross.necessary
#print axioms Cross.rowHalf
#print axioms Cross.powers
#print axioms Cross.splitSum
#print axioms Cross.trivialReturn
#print axioms Cross.sufficient
#print axioms Cross.action_iff
