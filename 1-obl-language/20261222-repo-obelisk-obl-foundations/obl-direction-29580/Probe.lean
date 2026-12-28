import Obelisk
import ForceDictionary
set_option autoImplicit false
namespace Passage
open ObeliskFundamental
variable {U : Type} {D : U → U → Bool} {a x : Term U}
def W (d : U → U → Bool) (u v z : Term U) := turn d u (turn d v z)
def Effect (d : U → U → Bool) (a x u v : Term U) :=
  ∀ z, Same d (W d a x z) (W d u v z)
def delta (p q b i j : Bool) := (q && j) ^^ ((p ^^ (q && b)) && i)
theorem expansion (s : Sym D) (u v z t : Term U) :
    pair D (W D u v z) t = (pair D z t ^^
    delta (pair D u z) (pair D v z) (pair D u v) (pair D u t) (pair D v t)) := by
  unfold W delta
  rw [pair_turn,pair_turn,pair_sym s u (turn D v z),pair_turn,pair_sym s z u,pair_sym s v u]
  exact Bool.xor_assoc _ _ _

theorem order (s : Sym D) (d : SilentDiag D) (h : pair D a x = true) :
    pair D (W D a x x) a = true ∧ pair D (W D x a x) a = false := by
  rw [expansion s, expansion s, pair_sym s x a, pair_diag s d x,pair_diag s d a,h]
  decide

-- p,q are the two new factors read against a. r,k are read against x.
theorem anchors : ∀ p q r k b : Bool,
    delta p q b p q = true → delta p q b r k = true →
    delta r k b p q = false → delta r k b r k = true →
    (p,q,r,k,b) = (false,true,true,false,true) ∨
    (p,q,r,k,b) = (true,false,true,true,true) ∨
    (p,q,r,k,b) = (true,true,false,true,true) := by decide

theorem liftBits : ∀ p q r k b i j m n : Bool,
    delta p q b i j = (m ^^ n) → delta r k b i j = m →
    ((p,q,r,k,b) = (false,true,true,false,true) → i = m ∧ j = n) ∧
    ((p,q,r,k,b) = (true,false,true,true,true) → i = (n ^^ m) ∧ j = m) ∧
    ((p,q,r,k,b) = (true,true,false,true,true) → i = n ∧ j = (n ^^ m)) := by
  intro p q r k b i j m n e f
  constructor
  · intro h
    simp at h
    obtain ⟨rfl,rfl,rfl,rfl,rfl⟩ := h
    cases i <;> cases j <;> cases m <;> cases n <;> first | exact absurd e (by decide) | exact absurd f (by decide) | decide
  constructor <;> intro h <;> simp at h <;> obtain ⟨rfl,rfl,rfl,rfl,rfl⟩ := h
  all_goals cases i <;> cases j <;> cases m <;> cases n <;> first | exact absurd e (by decide) | exact absurd f (by decide) | decide

theorem only_three (s : Sym D) (d : SilentDiag D) (h : pair D a x = true)
    (u v : Term U) (e : Effect D a x u v) :
    (Same D u a ∧ Same D v x) ∨ (Same D u (.other x a) ∧ Same D v a) ∨
    (Same D u x ∧ Same D v (.other x a)) := by
  have law (z t : Term U) := (same_iff_all _ _ _).mp (e z) t
  have da (t : Term U) : delta (pair D u a) (pair D v a) (pair D u v)
      (pair D u t) (pair D v t) = (pair D a t ^^ pair D x t) := by
    have E := law a t
    rw [expansion s,expansion s,pair_diag s d a,pair_sym s x a,h] at E
    simp [delta,Bool.xor_comm] at E ⊢
    grind
  have dx (t : Term U) : delta (pair D u x) (pair D v x) (pair D u v)
      (pair D u t) (pair D v t) = pair D a t := by
    have E := law x t
    rw [expansion s,expansion s,pair_diag s d x,h] at E
    simp [delta] at E ⊢
    grind
  have aa := da a
  have ax := da x
  have xa := dx a
  have xx := dx x
  rw [pair_diag s d a,pair_sym s x a,h] at aa
  rw [pair_diag s d x,h] at ax
  rw [pair_diag s d a] at xa
  rw [h] at xx
  have l (t : U) := liftBits _ _ _ _ _ _ _ _ _ (da (.atom t)) (dx (.atom t))
  rcases anchors _ _ _ _ _ aa ax xa xx with c|c|c
  · exact .inl ⟨fun t => ((l t).1 c).1,fun t => ((l t).1 c).2⟩
  · exact .inr (.inl ⟨fun t => (((l t).2.1 c).1).trans (pair_left _ _ _ _).symm,fun t => ((l t).2.1 c).2⟩)
  · exact .inr (.inr ⟨fun t => ((l t).2.2 c).1,fun t => (((l t).2.2 c).2).trans (pair_left _ _ _ _).symm⟩)

theorem attained (s : Sym D) (d : SilentDiag D) (h : pair D a x = true) :
    Effect D a x a x ∧ Effect D a x (.other x a) a ∧ Effect D a x x (.other x a) := by
  refine ⟨fun _ _ => rfl, ?_, ?_⟩
  · intro z
    have f := crossing_preserves s d a x z
    rw [show turn D a x = .other x a by simp [turn,h]] at f
    exact f
  · intro z t
    rw [expansion s,expansion s,pair_left,pair_left,pair_right,pair_diag s d x,pair_sym s x a,h]
    cases pair D x z <;> cases pair D a z <;> cases pair D x (.atom t) <;> cases pair D a (.atom t) <;> rfl
end Passage

namespace Flow
open ObeliskFundamental Obelisk.Games
-- F16 at one question, with nonempty domains. A share from A to B
-- needs a forced offering and a possible receipt of that same reply.
variable {K : Type}
def Knows (A : K → Bool → Prop) (k : K) (v : Bool) := A k v ∧ ¬ A k (!v)
def Can (A B : K → Bool → Prop) (k : K) := ∃ v, Knows A k v ∧ B k v
def Gains (A B : K → Bool → Prop) (k : K) := ∃ v, Knows A k v ∧ B k v ∧ B k (!v)
def Domain (A : K → Bool → Prop) (k : K) := ∃ v, Knows A k v
def Both (A B : K → Bool → Prop) (k : K) := ∃ v, Knows A k v ∧ Knows B k v
theorem fresh (A B : K → Bool → Prop) (k : K) (occ : ∃ v, B k v) :
    Gains A B k ↔ Domain A k ∧ ¬ Domain B k := by
  unfold Gains Domain Knows
  simp only [Bool.exists_bool, Bool.not_true, Bool.not_false] at *
  grind
theorem admitted (A B : K → Bool → Prop) (k : K) :
    Can A B k ↔ Gains A B k ∨ Both A B k := by
  unfold Can Gains Both Knows
  simp only [Bool.exists_bool, Bool.not_true, Bool.not_false]
  grind
theorem one (A B : K → Bool → Prop) (k : K) :
    Can A B k ∧ ¬ Can B A k ↔ Gains A B k := by
  unfold Can Gains Knows
  simp only [Bool.exists_bool, Bool.not_true, Bool.not_false]
  grind
theorem all_keys (A B : K → Bool → Prop) (oa : ∀ k, ∃ v, A k v) (ob : ∀ k, ∃ v, B k v) :
    (∃ k, Can A B k) ∧ ¬ (∃ k, Can B A k) ↔
    (∀ k, Domain B k → Domain A k) ∧ (∃ k, Domain A k ∧ ¬ Domain B k) ∧
    ¬ (∃ k, Both A B k) := by
  have sym (k : K) : Both B A k ↔ Both A B k := by unfold Both; simp [and_comm]
  simp only [admitted, fresh A B _ (ob _), fresh B A _ (oa _), sym]
  grind
-- Two distinct owners. Reversing each port list preserves its underlying agent.
theorem contact {P : Type} (A B : Agent P) (sh : A.ShareOne B) :
    (∃ v, (A.Has v ∧ B.Has v) ∧ ∀ w, (A.Has w ∧ B.Has w) → w = v) ∧ B.ShareOne A ∧ A.flip.Same A ∧ B.flip.Same B := by
  obtain ⟨⟨v,h⟩,n⟩ := sh
  exact ⟨⟨v,h,fun w hw => A.shareOne_unique B n w v hw h⟩,
    ⟨⟨v,h.2,h.1⟩, fun e => n (fun w => (e w).symm)⟩, A.flip_same,B.flip_same⟩
-- Bare ordered composition from dictionary.rs, for a pair with one shared port.
theorem wire {P : Type} (A B : Agent P) (sh : A.ShareOne B) (fits : A.q = B.p) :
    A.p ≠ B.q := by
  intro h
  exact sh.2 ((A.same_iff B).mpr (.inr ⟨h,fits⟩))

-- Full present data, including a complete answer for every finite future request list.
-- A case is an actual enabled action. No duplicated hidden selector.
variable {S Act O : Type}
def optionsAt (m : Machine S Act) (s : S) := {a : Act // m.enabled s a = true}
def before (m : Machine S Act) (s : S) (obs : S → O) (_ : optionsAt m s) :=
  (s,m,obs,fun t : List Act => obs (m.run s t))
theorem complete (m : Machine S Act) (s : S) (obs : S → O)
    (dir : Act → Bool) (a : optionsAt m s) :
    Reads (before m s obs) (fun b => dir b.val) ↔
       ∀ b : optionsAt m s, dir a.val = dir b.val := by
  rw [fibre_iff]
  exact ⟨fun f b => f a b rfl,fun h b c _ => (h b).symm.trans (h c)⟩
theorem minimum {R : Type} (m : Machine S Act) (s : S) (obs : S → O)
    (dir : Act → Bool) (r : optionsAt m s → R) :
    Reads (fun b => (before m s obs b,r b)) (fun b => dir b.val) ↔
    ∀ a b : optionsAt m s, dir a.val ≠ dir b.val → r a ≠ r b := by
  rw [fibre_iff]
  exact ⟨fun f a b d e => d (f a b (congrArg (fun x => (before m s obs a,x)) e)),
    fun f a b h => Classical.byContradiction fun n => f a b n (congrArg Prod.snd h)⟩
end Flow

namespace Bare
open ObeliskFundamental ObeliskDictionary
def swap : TwoItem → TwoItem
  | .a => .b
  | .b => .a
def rename : Term TwoItem → Term TwoItem
  | .atom i => .atom (swap i)
  | .other s t => .other (rename s) (rename t)
theorem transport (t u : Term TwoItem) :
    pair twoD (rename t) (rename u) = pair twoD t u := by
  induction t with
  | atom i =>
    induction u with
    | atom j => cases i <;> cases j <;> rfl
    | other v w hv hw => simp only [rename,pair_right] at *; rw [hv,hw]
  | other v w hv hw => simp only [rename,pair_left,hv,hw]
theorem every {n : Nat} (t u : Fin n → Term TwoItem) (q : Formula n) :
    q.eval (fun i => pair twoD (rename (t i)) (rename (u i))) =
    q.eval (fun i => pair twoD (t i) (u i)) := by simp only [transport]
-- A bit saying 'this proposed ordering is the one' cannot take opposite
-- values on the two orderings when every probe is built in that same way.
theorem neither_order {n : Nat} (t u : Fin n → Term TwoItem) (q : Formula n) :
    ¬ (q.eval (fun i => pair twoD (rename (t i)) (rename (u i))) =
       !(q.eval (fun i => pair twoD (t i) (u i)))) := by
  rw [every]
  cases q.eval (fun i => pair twoD (t i) (u i)) <;> decide
end Bare

namespace Flow
variable {K : Type}
def Occupied (B : K → Bool → Prop) := ∀ k, ∃ v, B k v
-- Exact equality of replies against every occupied partner for a single transfer.
theorem minimal_new (A C : K → Bool → Prop) :
    (∀ B, Occupied B → ∀ k, (Gains A B k ↔ Gains C B k)) ↔
    (∀ k, Domain A k ↔ Domain C k) := by
  constructor
  · intro eq k
    have h := eq (fun _ _ => True) (fun _ => ⟨false,trivial⟩) k
    simpa only [Gains, Domain, and_true] using h
  · intro same B ob k
    rw [fresh A B k (ob k),fresh C B k (ob k),same k]

theorem minimal_admission (A C : K → Bool → Prop) (oa : Occupied A) (oc : Occupied C) :
    (∀ B, Occupied B → ∀ k, (Can A B k ↔ Can C B k)) ↔
    (∀ k v, A k v ↔ C k v) := by
  constructor
  · intro eq k v
    have e := eq (fun _ z => z = !v) (fun _ => ⟨!v,rfl⟩) k
    have a := oa k
    have c := oc k
    unfold Can Knows at e
    cases v <;> simp only [Bool.exists_bool,Bool.not_true,Bool.not_false] at e a c <;> grind
  · intro eq B _ k
    unfold Can Knows
    simp only [eq]
end Flow
-- axiom reports
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Games.Agent.shareOne_unique
#print axioms ObeliskFundamental.crossing_preserves
#print axioms Passage.expansion
#print axioms Passage.order
#print axioms Passage.anchors
#print axioms Passage.liftBits
#print axioms Passage.only_three
#print axioms Passage.attained
#print axioms Flow.fresh
#print axioms Flow.admitted
#print axioms Flow.one
#print axioms Flow.all_keys
#print axioms Flow.contact
#print axioms Flow.wire
#print axioms Flow.complete
#print axioms Flow.minimum
#print axioms Bare.transport
#print axioms Bare.every
#print axioms Bare.neither_order
#print axioms Flow.minimal_new
#print axioms Flow.minimal_admission
