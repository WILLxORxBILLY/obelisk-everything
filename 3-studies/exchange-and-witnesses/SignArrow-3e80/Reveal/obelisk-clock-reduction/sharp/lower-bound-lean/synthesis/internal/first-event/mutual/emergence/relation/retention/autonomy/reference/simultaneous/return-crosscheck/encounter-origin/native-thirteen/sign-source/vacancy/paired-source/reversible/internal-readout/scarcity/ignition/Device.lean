import Coherence
namespace Device
open CommonOnly
set_option autoImplicit false
set_option maxHeartbeats 3000000
abbrev Q := Fin 8
def table (i : Q) : Q × Q :=
  match i.val with
  | 0 => (1,2) | 1 => (4,3) | 2 => (7,4) | 3 => (2,5)
  | 4 => (5,6) | 5 => (0,7) | 6 => (3,0) | _ => (6,1)
def turn (b : Bool) (i : Q) := if b then (table i).2 else (table i).1
def oddSlot (b : Bool) : Q := if b then 4 else 7
def evenSlot (b : Bool) : Q := if b then 7 else 4
abbrev X := (Q ⊕ Bool) × ℕ
def atQ (i : Q) (n : ℕ) : X := (.inl i,n)
def spare (c : Bool) (n : ℕ) : X := (.inr c,n)
def c : X → Bool
 | (.inl i,_) => decide (i=2)
 | (.inr j,_) => j
def prev : X → Bool
 | (.inl i,n) => decide ((i=4 ∨ i=7) ∧ n%2=1)
 | (.inr j,_) => j
def land (b : Bool) (i : Q) (n : ℕ) :=
 if i=oddSlot b then atQ i (2*n+1)
 else if i=evenSlot b then atQ i (2*n) else atQ i n
def move (b : Bool) : X → X
 | (.inl i,n) => land b (turn b i) n
 | (.inr j,n) => if n%2=1 then spare j (n/2)
    else if j then atQ (evenSlot b) (2*(n/2)+1) else atQ (oddSlot b) (2*(n/2))
def back (b : Bool) (i : Q) := turn b (turn b (turn b i))
def undo (b : Bool) : X → X
 | (.inl i,n) =>
    if i=oddSlot b then
      if n%2=1 then atQ (back b i) (n/2) else spare false (2*(n/2))
    else if i=evenSlot b then
      if n%2=1 then spare true (2*(n/2)) else atQ (back b i) (n/2)
    else atQ (back b i) n
 | (.inr j,n) => spare j (2*n+1)
theorem left (b : Bool) (x : X) : undo b (move b x)=x := by
  have l : ∀ a i, back a (turn a i)=i := by decide +kernel
  have ne : evenSlot b≠oddSlot b := (by decide : ∀ a, evenSlot a≠oddSlot a) b
  rcases x with ⟨i|j,n⟩
  · simp only [move,land]
    split_ifs <;> simp only [atQ,undo,l] <;> split_ifs <;> simp [spare] <;> omega
  · cases j <;> by_cases h : n%2=1 <;>
      simp [move,h,spare,atQ,undo,ne] <;> omega
theorem right (b : Bool) (x : X) : move b (undo b x)=x := by
  have l : ∀ a i, turn a (back a i)=i := by decide +kernel
  rcases x with ⟨i|j,n⟩
  · simp only [undo]
    have nh (m : ℕ) : ¬2*m%2=1 := by omega
    split_ifs <;> simp only [atQ,spare,move,land,l,nh,ite_false,ite_true,Bool.false_eq_true]
    all_goals try split_ifs
    all_goals simp
    all_goals first | omega | constructor <;> first | exact Eq.symm (by assumption) | omega
  · simp [undo,move,spare];omega
theorem sync (b : Bool) (x : X) : prev (move b x)=c x := by
  rcases x with ⟨i|j,n⟩
  · fin_cases i <;> cases b <;> simp [move,land,atQ,turn,table,oddSlot,evenSlot,prev,c]
  · cases j <;> cases b <;> by_cases h : n%2=1 <;>
      simp [move,h,spare,atQ,prev,c,oddSlot,evenSlot]
def U (b : Bool) : X ≃ X := ⟨move b,undo b,left b,right b⟩
theorem mixed (f : Bool → Bool) :
    Function.Bijective (Router.act U (fun x => f (c x))) := by
  apply (Router.transport _ _).mpr
  intro y
  have e (b : Bool) : c ((U b).symm y)=prev y := by
    have k := sync b (undo b y)
    rw [right] at k
    exact k.symm
  exact congrArg f ((e false).trans (e true).symm)
def follow (x : X) := move (c x) x
def other (x : X) := move (!c x) x
def plain (x : X) := follow (follow (follow (follow x)))
def detour (x : X) := follow (other (follow (follow x)))
theorem returnRules (n : ℕ) :
    plain (atQ 4 n)=atQ 4 (2*n) ∧ detour (atQ 4 n)=atQ 4 (2*n+1) := by
  constructor <;> rfl
theorem circle (n : ℕ) : plain^[n] (atQ 4 0)=atQ 4 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply',ih];rfl
theorem active : follow (atQ 4 0)≠atQ 4 0 ∧
    c (move false (atQ 0 0)) ≠ c (move true (atQ 0 0)) ∧
    follow (follow (atQ 0 0))=atQ 4 0 := by decide +kernel
end Device
#print axioms Device.left
#print axioms Device.right
#print axioms Device.sync
#print axioms Device.mixed
#print axioms Device.returnRules
#print axioms Device.circle
#print axioms Device.active
namespace Device
def write (n : ℕ) (b : Bool) := 2*n + b.toNat
def policy (f : ℕ → Bool) (n : ℕ) := write n (f n)
theorem edge (f : ℕ → Bool) (n : ℕ) :
    (policy f n=0 ↔ n=0 ∧ f n=false) ∧ policy f n / 2=n := by
  unfold policy write
  cases f n <;> simp; omega
theorem origin (f : ℕ → Bool) :
    (∃ k : ℕ, (policy f)^[k] 0≠0) ↔ f 0=true := by
  constructor
  · rintro ⟨k,h⟩
    by_contra a
    have t : policy f 0=0 := (edge f 0).1.mpr ⟨rfl,Bool.eq_false_iff.mpr a⟩
    exact h (Function.iterate_fixed t k)
  · intro e
    refine ⟨1,?_⟩
    change policy f 0≠0
    intro z
    exact (by decide : true ≠ false) (e.symm.trans ((edge f 0).1.mp z).2)
theorem persist (f : ℕ → Bool) (n k : ℕ) :
    2^k*n ≤ (policy f)^[k] n := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply',pow_succ',mul_assoc]
    unfold policy write at *
    omega
theorem recovery : EncounterOrigin.Reads (fun p : ℕ × Bool => write p.1 p.2) id := by
  rw [EncounterOrigin.Reads,Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨n,a⟩ ⟨m,b⟩ e
  cases a <;> cases b <;> simp [write] at * <;> omega
end Device
#print axioms Device.edge
#print axioms Device.origin
#print axioms Device.persist
#print axioms Device.recovery
namespace Device
open CommonOnly
def qrow (i : I) : Q := match i.val with
 | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | 4 => 7 | 5 => 2 | 6 => 1
 | 7 => 4 | 8 => 4 | 9 => 0 | 10 => 1 | 11 => 2 | 12 => 7 | 13 => 4
 | 14 => 5 | 15 => 6 | _ => 3
def state (w : W) := w.foldl (fun x b => move b x) (atQ 0 0)
theorem actual (w : W) : ∃ n, state w=atQ (qrow (idx w)) n := by
  have tableOk : ∀ i b, qrow (step i b)=turn b (qrow i) := by decide +kernel
  induction w using List.reverseRecOn with
  | nil => exact ⟨0,rfl⟩
  | append_singleton w b ih =>
    obtain ⟨n,h⟩ := ih
    have e : state (w++[b]) = move b (state w) := by simp [state,List.foldl_append]
    rw [e,h,splits]
    change ∃ m, land b (turn b (qrow (idx w))) n=atQ (qrow (step (idx w) b)) m
    rw [tableOk]
    unfold land
    split_ifs <;> exact ⟨_,rfl⟩
theorem law : D (fun w => c (state w)) := by
  have eq : (fun w => c (state w))=Boundary.model (fun i => decide (qrow i=2)) := by
    funext w
    obtain ⟨_,h⟩ := actual w
    rw [h];rfl
  rw [eq]
  exact Boundary.consistent _
end Device
#print axioms Device.actual
#print axioms Device.law
