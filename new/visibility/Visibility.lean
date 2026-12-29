import AccessibleFutures
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Visibility
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {A G H : P n → Prop} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

-- A fixed collection of the two existing unary dictionary transformations.
-- A profile may be offered under either or both labels.
inductive Label (A G : P n → Prop) where
  | turn (a : P n) (h : A a)
  | prod (a : P n) (h : G a)

def step (x : P n) : Label A G → P n
  | .turn a _ => T a x
  | .prod a _ => F a x

def runMix (x : P n) : List (Label A G) → P n
  | [] => x
  | i::w => runMix (step D x i) w

def EqFuture (A G H : P n → Prop) (x y : P n) :=
  ∀ (w : List (Label A G)) r, H r → B r (runMix D x w) = B r (runMix D y w)

def Seen (A G H : P n → Prop) (x : P n) :=
  ∃ (w : List (Label A G)), ∃ r, H r ∧ B r (runMix D x w) = true

-- Start at a probe in R. Extend only by offered actors.
inductive Reach (A G R : P n → Prop) : P n → Prop
  | root {r} : R r → Reach A G R r
  | next {r s} : Reach A G R r → (A s ∨ G s) → B r s = true → Reach A G R s

def Lit (A G H : P n → Prop) := Reach D A G H
def Mark (A G H : P n → Prop) := Reach D A G (fun i => H i ∨ G i)
def Live (A G H : P n → Prop) (x : P n) := ∃ r, Lit D A G H r ∧ B r x = true
def Agree (K : P n → Prop) (x y : P n) := ∀ r, K r → B r x = B r y

theorem right (e : EqFuture D A G H x y) (i : Label A G) :
    EqFuture D A G H (step D x i) (step D y i) :=
  fun w r h => e (i::w) r h

theorem origin (e : EqFuture D A G H x y) (r) (h : H r) : B r x = B r y := e [] r h

theorem present (e : EqFuture D A G H x y) (h : Seen D A G H x) : Seen D A G H y := by
  obtain ⟨w,r,m,p⟩ := h
  exact ⟨w,r,m,(e w r m).symm.trans p⟩

theorem zero (w : List (Label A G)) : runMix D Z w = Z := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    cases i <;> simp [runMix,step,turnProfile,produceProfile,zero_read,ih]

-- Walk a comparison path only when its earlier end is still silent.
theorem toward (p : Live D A G H x) : Seen D A G H x := by
  obtain ⟨r,h,k⟩ := p
  unfold Lit at h
  induction h generalizing x with
  | root m => exact ⟨[],_,m,k⟩
  | @next r a _ m edge ih =>
    cases e : B r x with
    | true => exact ih e
    | false =>
      have s : B r (otherProfile x a) = true := by rw [Routing.addR,e,edge];rfl
      obtain ⟨w,v,g,b⟩ := ih s
      rcases m with t|t
      · exact ⟨.turn a t::w,v,g,by rw [runMix,step,turnProfile,ite_eq_left k];exact b⟩
      · exact ⟨.prod a t::w,v,g,by rw [runMix,step,produceProfile,ite_eq_left k,Activity.comm a x];exact b⟩

theorem add_back (a : P n) (m : A a ∨ G a) (hit : B a x = true) (p : Live D A G H (otherProfile x a)) :
    Live D A G H x := by
  obtain ⟨r,h,k⟩ := p
  rw [Routing.addR] at k
  cases e : B r x with
  | true => exact ⟨r,h,e⟩
  | false =>
    rw [e,Bool.false_xor] at k
    exact ⟨a,.next h m k,by assumption⟩

theorem live_iff : Seen D A G H x ↔ Live D A G H x := by
  refine ⟨?_,toward D⟩
  rintro ⟨w,r,m,k⟩
  induction w generalizing x with
  | nil => exact ⟨r,.root m,k⟩
  | cons i w ih =>
    rw [runMix] at k
    cases i with
    | turn a h =>
      rw [step,turnProfile] at k
      split at k
      · exact add_back D a (.inl h) (by assumption) (ih k)
      · exact ih k
    | prod a h =>
      rw [step,produceProfile] at k
      split at k
      · rw [Activity.comm a x] at k
        exact add_back D a (.inr h) (by assumption) (ih k)
      · rw [zero,zero_read] at k;contradiction

theorem invisible (d : ¬ Live D A G H x) (e : ¬ Live D A G H y) :
    EqFuture D A G H x y := by
  intro w r h
  cases l : B r (runMix D x w) <;> cases k : B r (runMix D y w)
  · rfl
  · exact (e ((live_iff D).mp ⟨w,r,h,k⟩)).elim
  · exact (d ((live_iff D).mp ⟨w,r,h,l⟩)).elim
  · rfl


theorem stable (u : Agree D (Mark D A G H) x y) (i : Label A G) :
    Agree D (Mark D A G H) (step D x i) (step D y i) := by
  intro r q
  cases i with
  | turn a m =>
    rw [step,step,shift,shift,u r q]
    cases h : B r a with
    | false => simp
    | true => rw [u a (.next q (.inl m) h)]
  | prod a m =>
    have e := u a (.root (.inr m))
    rw [step,step,produceProfile,produceProfile,e]
    split
    · rw [Routing.addR,Routing.addR,u r q]
    · rfl

theorem enough (u : Agree D (Mark D A G H) x y) : EqFuture D A G H x y := by
  intro w r q
  induction w generalizing x y with
  | nil => exact u r (.root (.inl q))
  | cons i w ih => exact ih (stable D u i)

include sym diag
theorem double (a x : P n) :
    F a (F a x) = if B a x then x else Z := by
  cases e : B a x with
  | false => simp [produceProfile,e,zero_read]
  | true =>
    have h : B a (otherProfile a x) = true := by
      rw [Routing.addR,pairD_self D sym diag,e];rfl
    simp [produceProfile,e,h,Activity.cancel]

theorem gate (m : G a) (x : P n) (w : List (Label A G)) (r : P n) :
    B r (runMix D x (.prod a m :: .prod a m :: w)) =
      (B a x && B r (runMix D x w)) := by
  rw [runMix,runMix,step,step,double D sym diag]
  cases e : B a x <;> simp [zero,zero_read]

theorem prod_read (e : EqFuture D A G H x y) (v : Seen D A G H x) (m : G a) :
    B a x = B a y := by
  obtain ⟨w,r,h,k⟩ := v
  have j := e (.prod a m :: .prod a m :: w) r h
  rw [gate D sym diag,gate D sym diag,← e w r h,k,Bool.and_true,Bool.and_true] at j
  exact j

theorem undo (m : A a) (v : Seen D A G H x) : Seen D A G H (T a x) := by
  obtain ⟨w,r,h,k⟩ := v
  have inv : T a (T a x) = x := Consequences.cancellation D sym diag a x
  exact ⟨.turn a m :: w,r,h,by rw [runMix,step,inv];exact k⟩

theorem necessary (e : EqFuture D A G H x y) (v : Seen D A G H x) :
    Agree D (Mark D A G H) x y := by
  intro b p
  unfold Mark at p
  induction p generalizing x y with
  | root q =>
    rcases q with q|q
    · exact origin D e _ q
    · exact prod_read D sym diag e v q
  | @next r a _ m link ih =>
    rcases m with m|m
    · have eq : B r (T a x) = B r (T a y) :=
        ih (right D e (.turn a m)) (undo D sym diag m v)
      rw [shift,shift,ih e v,link,Bool.and_true,Bool.and_true] at eq
      exact Bool.xor_right_inj.mp eq
    · exact prod_read D sym diag e v m

-- Mixed F22 equivalence is the two static tests below.
theorem reduction :
    EqFuture D A G H x y ↔
    (¬ Live D A G H x ∧ ¬ Live D A G H y) ∨ Agree D (Mark D A G H) x y := by
  constructor
  · intro e
    by_cases h : Live D A G H x
    · exact .inr (necessary D sym diag e (toward D h))
    · refine .inl ⟨h,fun z => h ((live_iff D).mp ?_)⟩
      exact present D (x:=y) (y:=x) (fun w r m => (e w r m).symm) (toward D z)
  · rintro (⟨h,k⟩|u)
    · exact invisible D h k
    · exact enough D u

end Visibility
#print axioms Visibility.right
#print axioms Visibility.origin
#print axioms Visibility.present
#print axioms Visibility.zero
#print axioms Visibility.toward
#print axioms Visibility.add_back
#print axioms Visibility.live_iff
#print axioms Visibility.invisible
#print axioms Visibility.stable
#print axioms Visibility.enough
#print axioms Visibility.double
#print axioms Visibility.gate
#print axioms Visibility.prod_read
#print axioms Visibility.undo
#print axioms Visibility.necessary
#print axioms Visibility.reduction
