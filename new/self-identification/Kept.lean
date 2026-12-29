import SelfRecord
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility
namespace OwnState
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {A G H S : P n → Prop} {x y a z : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)
variable {w : List (Label A G)} {i : Label A G}

def actor : Label A G → P n
  | .turn a _ => a
  | .prod a _ => a

def Hits (x : P n) : List (Label A G) → Prop
  | [] => True
  | i::w => B (actor i) x = true ∧ Hits (step D x i) w

def Keeps (H : P n → Prop) (x : P n) : List (Label A G) → Prop
  | [] => True
  | i::w => EqFuture D A G H x (step D x i) ∧ Keeps H (step D x i) w

def Acquired (H : P n → Prop) (w : List (Label A G)) (a : P n) :=
  H a ∨ ∃ i ∈ w, actor i = a

theorem hit_step (m : B (actor i) x = true) :
    step D x i = x +ₒ actor i := by
  cases i with
  | turn a h => simp only [actor] at m; simp [step,turnProfile,m,actor]
  | prod a h =>
    simp only [actor] at m
    simp only [actor,step,produceProfile,m,ite_true]
    exact Activity.comm _ _

theorem shift_step (l : B (actor i) x = true) (r : B (actor i) (x +ₒ z) = true) :
    step D (x +ₒ z) i = step D x i +ₒ z := by
  rw [hit_step D r,hit_step D l]
  funext t
  exact Bool.xor_right_comm _ _ _

theorem matching (h : Hits D x w) :
    Hits D (x +ₒ z) w ↔ ∀ i ∈ w, B (actor i) z = false := by
  induction w generalizing x with
  | nil => simp [Hits]
  | cons i w ih =>
    rw [Hits] at h ⊢
    rw [List.forall_mem_cons]
    constructor
    · rintro ⟨r,s⟩
      rw [shift_step D h.1 r] at s
      rw [Routing.addR,h.1] at r
      exact ⟨by revert r; cases B (actor i) z <;> decide, (ih h.2).mp s⟩
    · rintro ⟨r,s⟩
      have e : B (actor i) (x +ₒ z) = true := by rw [Routing.addR,r,Bool.xor_false,h.1]
      exact ⟨e,by rw [shift_step D h.1 e]; exact (ih h.2).mpr s⟩

theorem difference_kept (h : Hits D x w) (g : Hits D (x +ₒ z) w) :
    runMix D (x +ₒ z) w = runMix D x w +ₒ z := by
  induction w generalizing x with
  | nil => rfl
  | cons i w ih =>
    rw [Hits] at h g
    have k := g.2
    rw [shift_step D h.1 g.1] at k
    rw [runMix,runMix,shift_step D h.1 g.1]
    exact ih h.2 k

theorem acquired :
    QuietOn D (Acquired H w) z ↔ QuietOn D H z ∧ ∀ i ∈ w, B (actor i) z = false := by
  constructor
  · intro p
    exact ⟨fun a m => p a (.inl m),fun i m => p _ (.inr ⟨i,m,rfl⟩)⟩
  · rintro ⟨l,r⟩ a (m|⟨i,m,rfl⟩)
    · exact l a m
    · exact r i m

include sym diag
theorem history (h : Hits D x w) :
    Internal D (Acquired H w) x y ↔ Agree D H x y ∧ Hits D y w := by
  rw [internal_iff D sym diag,difference D,acquired,difference D,
      ← matching D h,Activity.cancel]

theorem one (v : Seen D A G H x) (p : B (actor i) x = true) :
    EqFuture D A G H x (step D x i) ↔ QuietOn D (Mark D A G H) (actor i) := by
  rw [hit_step D p,← agree_shift (x:=x)]
  exact ⟨fun h => necessary D sym diag h v,enough D⟩

theorem path (v : Seen D A G H x) (h : Hits D x w) :
    Keeps D H x w ↔ ∀ i ∈ w, QuietOn D (Mark D A G H) (actor i) := by
  induction w generalizing x with
  | nil => simp [Keeps]
  | cons i w ih =>
    rw [Hits] at h
    rw [Keeps,List.forall_mem_cons]
    constructor
    · rintro ⟨p,q⟩
      exact ⟨(one D sym diag v h.1).mp p,(ih (present D p v) h.2).mp q⟩
    · rintro ⟨p,q⟩
      have e := (one D sym diag v h.1).mpr p
      exact ⟨e,(ih (present D e v) h.2).mpr q⟩

omit sym diag in
theorem persists (v : Seen D A G H x) (k : Keeps D H x w) :
    Seen D A G H (runMix D x w) := by
  induction w generalizing x with
  | nil => exact v
  | cons i w ih => exact ih (present D k.1 v) k.2

-- Shift z can hide from every positive identity-preserving history.
theorem hidden (v : Seen D A G H x) (h : Hits D x w) (k : Keeps D H x w)
    (ph : QuietOn D H z)
    (dual : ∀ a, QuietOn D (Mark D A G H) a → B a z = false) :
    QuietOn D (Acquired H w) z :=
  (acquired D).mpr ⟨ph,fun i m => dual _ ((path D sym diag v h).mp k i m)⟩

theorem obstruction (v : Seen D A G H x) (h : Hits D x w) (k : Keeps D H x w)
    (ph : QuietOn D H z)
    (dual : ∀ a, QuietOn D (Mark D A G H) a → B a z = false)
    (neq : ¬ QuietOn D (Mark D A G H) z) :
    ¬ Identifies D A G H (Acquired H w) (runMix D x w) := by
  intro e
  have cur := persists D v k
  exact neq ((identification D sym diag ((live_iff D).mp cur)).mp e z (hidden D sym diag v h k ph dual))

theorem twin (v : Seen D A G H x) (h : Hits D x w) (k : Keeps D H x w)
    (ph : QuietOn D H z) (m : Mark D A G H z)
    (neq : ¬ QuietOn D (Mark D A G H) z) :
    Hits D (x +ₒ z) w ∧ Internal D (Acquired H w) x (x +ₒ z) ∧
    ¬ EqFuture D A G H (runMix D x w) (runMix D (x +ₒ z) w) := by
  have p := hidden D sym diag v h k ph (fun a e => by rw [pairD_symm D sym a z]; exact e z m)
  have hit := (matching D h).mpr ((acquired D).mp p).2
  refine ⟨hit,(internal_iff D sym diag).mpr ((agree_shift D).mpr p),?_⟩
  rw [difference_kept D h hit]
  intro e
  exact neq ((agree_shift D).mp (necessary D sym diag e (persists D v k)))

end OwnState
#print axioms OwnState.hit_step
#print axioms OwnState.shift_step
#print axioms OwnState.matching
#print axioms OwnState.difference_kept
#print axioms OwnState.acquired
#print axioms OwnState.history
#print axioms OwnState.one
#print axioms OwnState.path
#print axioms OwnState.persists
#print axioms OwnState.hidden
#print axioms OwnState.obstruction
#print axioms OwnState.twin
