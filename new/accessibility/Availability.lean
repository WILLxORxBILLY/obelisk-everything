import Balance
import TraceReading
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Availability
open Five Activity
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {M : P n → Prop} {r z : P n}
variable {w v : List (P n)} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile

-- Syntax of the finite trees being audited. Each positive join has
-- the value of the existing produce operation on its two inputs.
inductive Tree (n : Nat) where
  | leaf : P n → Tree n
  | join : Tree n → Tree n → Tree n

open Tree
def val : Tree n → P n
  | leaf a => a
  | join l s => val l +ₒ val s

def leaves : Tree n → List (P n)
  | leaf a => [a]
  | join l s => leaves l ++ leaves s

def Good (M : P n → Prop) : Tree n → Prop
  | leaf a => M a
  | join l s => Good M l ∧ Good M s ∧ B (val l) (val s) = true

def Built (M : P n → Prop) (z : P n) := ∃ t, Good D M t ∧ val t = z
def Implements (M : P n → Prop) (z : P n) :=
  ∃ w, Uses M w ∧ ∀ x, run D x w = T z x

theorem acts (w : List (P n)) (x : P n) :
    TraceReading.act otherProfile B w x = run D x w := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih => rw [TraceReading.act,ih];rfl

theorem source : Implements D M z ↔ TraceReading.Avail otherProfile B M z := by
  unfold TraceReading.Avail Implements Uses
  simp only [acts]
  rfl

theorem appendUses (h : Uses M w) (g : Uses M v) : Uses M (w ++ v) := by
  intro i m
  exact (List.mem_append.mp m).elim (h i) (g i)

theorem inputs {t : Tree n} (h : Good D M t) : Uses M (leaves t) := by
  induction t with
  | leaf a => simpa [Uses,leaves] using (show M a from h)
  | join l s i j => exact appendUses (i h.1) (j h.2.1)

theorem initial (m : M a) : Built D M a := ⟨leaf a,m,rfl⟩

theorem combine (u : Built D M a) (v : Built D M b) (h : B a b = true) :
    Built D M (a +ₒ b) := by
  obtain ⟨l,h1,rfl⟩ := u
  obtain ⟨s,h2,rfl⟩ := v
  exact ⟨join l s,⟨h1,h2,h⟩,rfl⟩

theorem byTurns (m : M a) (u : Uses M w) : Built D M (run D a w) := by
  have aux {t : P n} (k : Built D M t) (v : List (P n)) (g : Uses M v) :
      Built D M (run D t v) := by
    induction v generalizing t with
    | nil => exact k
    | cons b v ih =>
      rw [run]
      apply ih _ (fun i e => g i (List.mem_cons_of_mem _ e))
      rw [turnProfile]
      split
      · rw [Activity.comm]
        exact combine D (initial D (g _ List.mem_cons_self)) k (by assumption)
      · exact k
  exact aux (initial D m) w u

theorem located {t : Tree n} (h : Good D M t) (e : B (val t) x = true) :
    ∃ i, M i ∧ B i x = true := by
  induction t with
  | leaf a => exact ⟨a,h,e⟩
  | join l s i j =>
    rw [val,Routing.add] at e
    cases f : B (val l) x with
    | true => exact i h.1 f
    | false => rw [f,Bool.false_xor] at e; exact j h.2.1 e

include sym diag
theorem laws : TraceReading.Laws otherProfile (fun _ : Fin n => false) B := by
  refine ⟨?_,Activity.comm,?_,?_,fun x y z => Routing.addR D y z x,
    pairD_symm D sym,pairD_self D sym diag⟩
  · intro x y z; funext i; exact Bool.xor_assoc _ _ _
  · intro x; funext i; exact Bool.xor_self _
  · intro x; funext i; exact Bool.xor_false _

theorem read_every_xor (u : Uses M w) :
    ∃ h, Uses M h ∧ ∀ x, B x (run D x h) = TraceReading.query B w x := by
  obtain ⟨h,p,q⟩ := TraceReading.every_query_is_a_trace (laws D sym diag) M w u
  refine ⟨h,p,fun x => ?_⟩
  rw [← acts];exact q x

theorem uniform (h : Built D M z) : Implements D M z := by
  obtain ⟨t,g,rfl⟩ := h
  induction t with
  | leaf a => exact ⟨[a],by simpa [Uses] using (show M a from g),fun _ => rfl⟩
  | join l s i j =>
    obtain ⟨w,p,e⟩ := i g.1
    obtain ⟨v,q,f⟩ := j g.2.1
    refine ⟨w ++ v ++ w,appendUses (appendUses p q) p,fun y => ?_⟩
    rw [Activity.append,Activity.append,e,f,e,val]
    exact TraceReading.conj (laws D sym diag) _ _ g.2.2 y

theorem orbit : Built D M z ↔ ∃ a w, M a ∧ Uses M w ∧ run D a w = z := by
  constructor
  · rintro ⟨t,g,rfl⟩
    induction t with
    | leaf a => exact ⟨a,[],g,by simp [Uses],rfl⟩
    | join l s i _ =>
      obtain ⟨a,w,m,u,e⟩ := i g.1
      obtain ⟨v,q,f⟩ := uniform D sym diag (M:=M) (z:=val s) ⟨s,g.2.1,rfl⟩
      refine ⟨a,w ++ v,m,appendUses u q,?_⟩
      have h := (pairD_symm D sym (val s) (val l)).trans g.2.2
      rw [Activity.append,e,f,turnProfile,ite_eq_left h];rfl
  · rintro ⟨a,w,m,u,rfl⟩
    exact byTurns D m u

theorem exact_access :
    Built D M z ↔ M z ∨ (TraceReading.Avail otherProfile B M z ∧ ∃ a, M a ∧ B a z = true) := by
  constructor
  · intro h
    have impl := (source D).mp (uniform D sym diag h)
    obtain ⟨t,g,rfl⟩ := h
    cases t with
    | leaf a => exact .inl g
    | join l s =>
      right
      refine ⟨impl,located D g.1 ?_⟩
      rw [val,Routing.addR,pairD_self D sym diag,g.2.2];rfl
  · rintro (m|⟨u,a,m,h⟩)
    · exact initial D m
    obtain ⟨w,p,e⟩ := (source D).mpr u
    apply (orbit D sym diag).mpr
    refine ⟨a,w ++ [a],m,appendUses p (by simpa [Uses] using m),?_⟩
    rw [Activity.append,e]
    exact TraceReading.query_acts_once (laws D sym diag) z a ((pairD_symm D sym z a).trans h)

end Availability
#print axioms Availability.acts
#print axioms Availability.source
#print axioms Availability.appendUses
#print axioms Availability.inputs
#print axioms Availability.initial
#print axioms Availability.combine
#print axioms Availability.byTurns
#print axioms Availability.located
#print axioms Availability.laws
#print axioms Availability.read_every_xor
#print axioms Availability.uniform
#print axioms Availability.orbit
#print axioms Availability.exact_access
