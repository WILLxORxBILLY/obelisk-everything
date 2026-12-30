import Join
import Separate
import Cover

/- A fixed finite panel, repeated on every ordered tuple of fixed length.
   A panel may read all encodings in a tuple jointly. -/
namespace Passage.Promise.Packet
open Wrap Cap
set_option autoImplicit false

abbrev Class := ∀ (r : Nat) (R : Type), (Batch r → R) → Prop
variable {m r k n : Nat} {R : Type} {A : Family} {B : Class}

def take (x : Batch m) (f : Fin (r+1) → Fin (m+1)) : Batch r := ⟨x.1,x.2 ∘ f⟩

def observe (P : Batch r → R) (x : Batch m) (f : Fin (r+1) → Fin (m+1)) :=
  P (take x f)

def collect (r : Nat) (Q : Domain k → R) (x : Batch r) :=
  bundle r Q (pack x)

def Many (P : Batch r → R) (m n : Nat) : Prop :=
  ∃ v : Fin n ↪ Alphabet m, ∃ d, ∀ j, ∃ x : Batch m, observe P x = d ∧ bits x = v j

def ProjectClosed (A : Family) (B : Class) := ∀ m r (R : Type) [Fintype R]
  (P : Batch r → R), B r R P → A m _ ((observe P) ∘ (split (m:=m)))

def PackClosed (A : Family) (B : Class) := ∀ r k (R : Type) [Fintype R]
  (Q : Domain k → R), A k R Q → B r _ (collect r Q)

theorem lower [Fintype R] (closed : ProjectClosed A B)
    (hid : Hidden A m n) (P : Batch r → R) (ok : B r R P) : Many P m n := by
  obtain ⟨v,d,g⟩ := hid _ _ (closed m r R P ok)
  refine ⟨v,d,fun j => ?_⟩
  obtain ⟨x,e,u⟩ := g j
  exact ⟨split x,e,(split_bits x).trans u⟩

/-- One record with r+2 vectors yields r+2 distinct answers on a single
    (r+1)-tuple, simultaneously for all the bundled changes of alphabet. -/
theorem concentrate (Q : Domain k → R) (h : Many (collect r Q) m (r+2)) :
    Big (bundle r Q) (r+2) := by
  obtain ⟨v,d,g⟩ := h
  obtain ⟨f,inj⟩ := project v
  refine ⟨⟨_,inj⟩,d f,fun j => ?_⟩
  obtain ⟨x,e,u⟩ := g j
  exact ⟨pack (take x f),congrFun e f,
    (pack_bits _).trans (congrArg (fun w : Alphabet m => w ∘ f) u)⟩

theorem upper (Q : Domain k → R) (limit : ¬Big Q (r+2))
    (room : r+2 ≤ 2^(k+1)) (m : Nat) : ¬Many (collect r Q) m (r+2) := by
  obtain ⟨w⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card (Fin (r+2)) ≤ Fintype.card (Alphabet k) by
      rw [Fintype.card_fin,fits]; exact room)
  exact fun h => limit ⟨w,Cap.transfer Q (concentrate Q h) w⟩

theorem monotone {P : Batch r → R} {t : Nat} (h : Many P m n) (le : t ≤ n) :
    Many P m t := by
  obtain ⟨v,d,g⟩ := h
  let u : Fin t ↪ Fin n := ⟨Fin.castLE le,Fin.castLE_injective le⟩
  exact ⟨u.trans v,d,fun j => g (u j)⟩

/-- If a cube fails, one fixed panel on c entries attains the exact
    worst-record optimum at every length, including lengths below c. -/
theorem simultaneous (closed : Closed A) (base : Constant A)
    (pr : ProjectClosed A B) (pk : PackClosed A B) (fail : ¬CubeAt A k) :
    ∃ r, r+1 < 2^(k+1) ∧ ∃ (S : Type) (_ : Fintype S) (P : Batch r → S),
      B r S P ∧ ∀ m n, (Many P m n ↔ Hidden A m n) ∧
                          (Hidden A m n ↔ n ≤ 2^(m+1) ∧ n ≤ r+1) := by
  classical
  obtain ⟨c,lt,cut⟩ := top closed fail
  have pos : 1 ≤ c := by
    apply (cut 1).mp
    refine ⟨0,?_⟩
    intro R _ Q _
    let x : Domain 0 := ⟨0,sample (w:=0) (m:=0)
      (fun _ => false) (fun _ => false) (fun _ => false)⟩
    exact ⟨⟨fun _ => Y x,fun _ _ _ => Subsingleton.elim ..⟩, Q x,fun _ => ⟨x,rfl,rfl⟩⟩
  cases c with
  | zero => omega
  | succ r =>
    have no : ¬Hidden A k (r+2) := fun h =>
      (show ¬r+2 ≤ r+1 by omega) ((cut _).mp ⟨k,h⟩)
    unfold Hidden at no
    push Not at no
    obtain ⟨R,inst,Q,ok,limit⟩ := no
    have p := pk r k R Q ok
    refine ⟨r,lt,_,inferInstance,_,p,fun m n => ?_⟩
    have form : Hidden A m n ↔ n ≤ 2^(m+1) ∧ n ≤ r+1 := by
      rw [profile closed base,cut]
    refine ⟨⟨fun h => form.mpr ⟨?_,?_⟩,fun h => lower pr h _ p⟩,form⟩
    · obtain ⟨v,_⟩ := h
      have le := Fintype.card_le_of_injective _ v.injective
      rwa [Fintype.card_fin,fits] at le
    · by_contra! le
      exact upper Q limit lt m (monotone h le)

def Grows (B : Class) := ∀ r (R : Type) [Fintype R] (P : Batch r → R),
  B r R P → ∀ n, ∃ m, Many P m n

theorem lists_iff (closed : Closed A) (base : Constant A)
    (pr : ProjectClosed A B) (pk : PackClosed A B) :
    (∀ k, CubeAt A k) ↔ Grows B := by
  constructor
  · intro all r R _ P ok n
    obtain ⟨m,hid⟩ := (unbounded_iff closed).mpr all n
    exact ⟨m,lower pr hid P ok⟩
  · intro grows k
    by_contra fail
    obtain ⟨r,_,S,inst,P,ok,h⟩ := simultaneous closed base pr pk fail
    obtain ⟨m,g⟩ := grows r S P ok (r+2)
    have e := ((h m _).2.mp ((h m _).1.mp g)).2
    omega

#print axioms lower
#print axioms concentrate
#print axioms upper
#print axioms simultaneous
#print axioms lists_iff
end Passage.Promise.Packet
