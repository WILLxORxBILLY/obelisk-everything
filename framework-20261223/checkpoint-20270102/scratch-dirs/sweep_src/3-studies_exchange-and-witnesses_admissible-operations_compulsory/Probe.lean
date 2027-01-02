import Obelisk
namespace Compulsory
set_option maxRecDepth 10000
set_option maxHeartbeats 2500000

-- B(a,b)=B(b,c)=1. B(a,c) controls whether b can still act on c after a acts on b.
theorem chainGuard (ac : Bool) : ((true != ac) = true) ↔ ac = false := by
  cases ac <;> decide

-- ab, bc, ac are the three positive tests. With ac initially false, the write
-- b→c opens a→c in both orders. Check the charge identities one coordinate at a time.
theorem bridgeBit (x y z : Bool) :
    ((z != (y != x)) != x) = (z != y) ∧
    ((z != y) != x) = (z != (y != x)) := by
  cases x <;> cases y <;> cases z <;> decide

-- If the endpoint E admits i→j backwards, l and t are E's contacts
-- with source s at i and j. In the predecessor those bits are l and t XOR l.
def toggle (l t i j : Bool) :=
  (true != (i && l && (t != l))) != (j && l && (t != l))
theorem keepDirected (l t i j : Bool) :
    toggle l t i j = true ↔ (Obelisk.BinarySign.crossing l (!t) = true → i = j) := by
  rw [Obelisk.BinarySign.crossing_eq_and]
  cases l <;> cases t <;> cases i <;> cases j <;> decide
theorem keepPair (l t i j : Bool) :
    (toggle l t i j = true ∧ toggle t l j i = true) ↔ (l ≠ t → i = j) := by
  cases l <;> cases t <;> cases i <;> cases j <;> decide

-- Every guarded attempted write is reversible, even with a silent branch.
theorem attemptTwice {S : Type} (p : S → Bool) (f : S → S)
    (stable : ∀ s, p (f s) = p s) (twice : ∀ s, f (f s) = s) (s : S) :
    (let step := fun x => if p x then f x else x
     step (step s)) = s := by
  cases h : p s <;> simp [h,stable,twice]
theorem injectiveWord {S I : Type} (move : I → S → S)
    (inv : ∀ i s, move i (move i s) = s) (w : List I) (x y : S)
    (h : w.foldl (fun s i => move i s) x = w.foldl (fun s i => move i s) y) : x = y := by
  induction w generalizing x y with
  | nil => exact h
  | cons i w ih =>
    have e := ih (move i x) (move i y) h
    exact (inv i x).symm.trans ((congrArg (move i) e).trans (inv i y))

abbrev Frame := List Nat
abbrev Edge := Nat × Nat
def A : Frame := [1,2,4,10,16,32,68,128]
def E : Frame := [1,2,4,10,16,32,70,128]
def r : Edge := (1,6)
def u : Edge := (6,2)
def v : Edge := (6,7)
def c : Edge := (1,2)
def positive (a b : Nat) : Bool :=
  let rows := [102,121,193,130,34,211,167,108]
  let v := (List.range 8).foldl (fun m i =>
    if a.testBit i then m ^^^ rows.getD i 0 else m) 0
  (List.range 8).foldl (fun c i => c != (v.testBit i && b.testBit i)) false

def change (v : List Nat) (e : Edge) :=
  v.set e.2 ((v.getD e.1 0) ^^^ (v.getD e.2 0))
def contact (v : List Nat) (e : Edge) :=
  positive (v.getD e.1 0) (v.getD e.2 0)

def step (x : Frame) (e : Edge) := if contact x e then change x e else x
def run (x : Frame) (w : List Edge) := w.foldl step x
def legal : Frame → List Edge → Bool
  | _, [] => true
  | x, e::w => contact x e && legal (change x e) w
def early := run A [u,r]
def late := run A [r,u]
def now (b : Bool) := if b then early else late

theorem fork :
    legal A [r,u] = true ∧ legal A [u,r] = true ∧ step A r = E ∧
    early = [1,2,64,10,16,32,70,128] ∧ late = [1,2,66,10,16,32,70,128] ∧
    early ≠ late ∧ contact A c = false ∧ contact E c = false ∧
    contact (step A u) c = true ∧ contact early c = true ∧ contact late c = true ∧
    step early c = late ∧ step late c = early := by decide +kernel
theorem silent :
    ([A,step A u,E,early,late].all fun x => !contact x v) = true ∧
    run A [u,v,r] = early ∧ run A [v,u,r] = early ∧ run A [u,r,v] = early ∧
    run A [v,r,u] = late ∧ run A [r,v,u] = late ∧ run A [r,u,v] = late := by
  decide +kernel
def pentagon := [r,u,c,r,u]
theorem closed :
    legal A pentagon = true ∧ legal A pentagon.reverse = true ∧
    run A pentagon = A ∧ run A pentagon.reverse = A ∧
    ((pentagon.scanl step A).take 5).Nodup := by decide +kernel

def Recover {S T U : Type} (read : S → T) (answer : S → U) : Prop :=
  ∃ d : {y // ∃ x, read x = y} → U, ∀ x, d ⟨read x,x,rfl⟩ = answer x

-- Same initial frame, same available events, two possible relative orders.
def initial (_ : Bool) := (A,[r,u,v])
theorem orderCost {T : Type} (m : Bool → T) :
    Recover (fun b => (initial b,m b)) id ↔ m true ≠ m false := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.noConfusion (h true false (Prod.ext rfl e))
  · intro h i j eq
    have t : m i = m j := congrArg Prod.snd eq
    cases i <;> cases j <;> simp_all
theorem orderWitness :
    (∀ b, contact (now b) (0,2) = b) ∧ Recover (fun b => contact (now b) (0,2)) id := by
  have h : ∀ b, contact (now b) (0,2) = b := by decide +kernel
  refine ⟨h,?_⟩
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro a b e
  exact (h a).symm.trans (e.trans (h b))
theorem lostAtReturn (w : List Edge) :
    ¬ Recover (fun b : Bool => w.scanl step (run A (if b then pentagon else pentagon.reverse))) id := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have k : run A pentagon = run A pentagon.reverse :=
    closed.2.2.1.trans closed.2.2.2.1.symm
  exact Bool.noConfusion (h true false (congrArg (w.scanl step) k))
theorem attainAtReturn {T : Type} (w : List Edge) (m : Bool → T) :
    Recover (fun b : Bool =>
      (w.scanl step (run A (if b then pentagon else pentagon.reverse)),m b)) id ↔
        m true ≠ m false := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have k : run A pentagon = run A pentagon.reverse :=
      closed.2.2.1.trans closed.2.2.2.1.symm
    exact Bool.noConfusion (h true false (Prod.ext (congrArg (w.scanl step) k) e))
  · intro h i j eq
    have t : m i = m j := congrArg Prod.snd eq
    cases i <;> cases j <;> simp_all

-- A proposed rule gives priority to every outgoing contact the incoming write
-- would destroy. The same proposal at each corner of a triangle has no first step.
theorem cyclePriority (i j k : Nat) (first : j < i) (second : k < j)
    (third : i < k) : False := by omega

-- Edge before/after at target b, with ax and bx the two contacts to another x.
theorem disabling (ax bx : Bool) :
    (bx = true ∧ (bx != ax) = false) ↔ ax = true ∧ bx = true := by
  cases ax <;> cases bx <;> decide

-- Call the old common-neighbor test ax && bx. Before a→b we may try b→x.
-- ax toggles iff this attempt fires. The two equations characterize the unique
-- active mask that keeps b's original neighbors and the resulting b-row.
def out (ax bx take : Bool) := bx != (ax != (take && bx))
theorem retain (ax bx take : Bool) :
    (bx = true → out ax bx take = true) ↔ (bx = true → take = ax) := by
  cases ax <;> cases bx <;> cases take <;> decide
theorem unionRow (ax bx : Bool) :
    out ax bx (Obelisk.BinarySign.crossing ax bx) = (ax || bx) := by
  rw [Obelisk.BinarySign.crossing_eq_and]
  cases ax <;> cases bx <;> decide
theorem residual (ax bx : Bool) :
    (ax != (Obelisk.BinarySign.crossing ax bx && bx)) = (ax && !bx) := by
  rw [Obelisk.BinarySign.crossing_eq_and]
  cases ax <;> cases bx <;> decide

-- Escaping the cycle by allowing only writes with no common neighbor.
-- Such a write can only add edges, and adds one whenever the actor has
-- any other neighbor. If not, the entire graph is unchanged.
theorem monotone (ax bx : Bool) (allowed : ¬(ax = true ∧ bx = true)) :
    (bx = true → (bx != ax) = true) ∧ ((bx != ax) ≠ bx ↔ ax = true) := by
  cases ax <;> cases bx <;> simp_all
theorem finiteGrowth (rank : Nat → Nat) (bound n : Nat)
    (bounded : ∀ k, rank k ≤ bound)
    (strict : ∀ k, k < n → rank k < rank (k+1)) : rank 0 + n ≤ bound := by
  have aux (i : Nat) (hi : i ≤ n) : rank 0 + i ≤ rank i := by
    induction i with
    | zero => simp
    | succ i ih =>
      have x := ih (by omega)
      have y := strict i (by omega)
      omega
  exact Nat.le_trans (aux n (Nat.le_refl n)) (bounded n)

def d : Edge := (6,3)
def f : Edge := (6,5)
def allThree := [[d,f,r],[f,d,r],[d,r,f],[f,r,d],[r,d,f],[r,f,d]]
def places := List.range 8
def common (x : Frame) (e : Edge) := places.filter fun k =>
    Obelisk.BinarySign.crossing (contact x (e.1,k)) (contact x (e.2,k))
def free (x : Frame) (e : Edge) := contact x e && (common x e).isEmpty
def eligible (x : Frame) := (places.flatMap fun i => places.map fun j => (i,j)).filter (free x)
theorem actual :
    common A r = [3,5] ∧ common (step A u) r = [2,3,5] ∧
    contact early u = false ∧ contact E u = true ∧ (allThree.filter (legal A)) = [[d,f,r],[f,d,r]] ∧
    run A [d,f,r] = run A [f,d,r] ∧ run A [d,f,r] = [1,2,4,78,16,100,70,128] ∧
    common (run A [d,f]) r = [] ∧
    contact E d = false ∧ contact E f = false ∧
    contact (run A [d,f,r]) d = true ∧ contact (run A [d,f,r]) f = true := by
  decide +kernel
theorem stalls :
    eligible A = [(0,2),(2,0),(2,6),(2,7),(6,2),(7,2)] ∧
    free A d = false ∧ free A f = false ∧ free A r = false := by decide +kernel

-- Any one of the old participant's competing histories and an arbitrary rival.
-- An observation of two comparisons suffices given the stated truth table.
theorem noRaw {T : Type} (read target : T → Bool) (x y : T)
    (eq : read x = read y) (ne : target x ≠ target y) : ¬ Recover read target := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => ne (h x y eq)
theorem twoRaw {T : Type} (p q target : T → Bool)
    (h : ∀ x, target x = (p x && !q x)) :
    Recover (fun x => (p x,q x)) target := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  rw [h x,h y,Prod.mk.inj e |>.1,Prod.mk.inj e |>.2]

theorem noneNext : ((eligible A).all fun e => (eligible (step A e)).isEmpty) = true := by
  decide +kernel

-- Apply this also to the two doubly traversed signed words, whose endpoints are
-- checked independently by the native signed replay.
theorem equalRecordCost {S T : Type} (record : Bool → S)
    (agree : record true = record false) (m : Bool → T) :
    Recover (fun b => (record b,m b)) id ↔ m true ≠ m false := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.noConfusion (h true false (Prod.ext agree e))
  · intro h i j eq
    have t : m i = m j := congrArg Prod.snd eq
    cases i <;> cases j <;> simp_all

-- No fixed common word can choose the early endpoint for both legal orders.
theorem noCommonWord {I : Type} (move : I → Frame → Frame)
    (inv : ∀ i s, move i (move i s) = s) (w : List I) :
    w.foldl (fun s i => move i s) early ≠ w.foldl (fun s i => move i s) late := by
  intro eq
  exact (by decide +kernel : early ≠ late) (injectiveWord move inv w _ _ eq)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms chainGuard
#print axioms bridgeBit
#print axioms keepDirected
#print axioms keepPair
#print axioms attemptTwice
#print axioms injectiveWord
#print axioms fork
#print axioms silent
#print axioms closed
#print axioms orderCost
#print axioms orderWitness
#print axioms lostAtReturn
#print axioms attainAtReturn
#print axioms cyclePriority
#print axioms disabling
#print axioms retain
#print axioms unionRow
#print axioms residual
#print axioms monotone
#print axioms finiteGrowth
#print axioms actual
#print axioms stalls
#print axioms noRaw
#print axioms twoRaw
#print axioms noneNext
#print axioms equalRecordCost
#print axioms noCommonWord
end Compulsory
