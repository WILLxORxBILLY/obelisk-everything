import JointControls

/-! Work directly with the rational shifts and phases of EndTable.
An experiment specifies only three allowed transports. No relation
between their labels and those of the returns is an input. -/
namespace TwistStudy.Memory.Joint
open Return
abbrev Entry := Bool × T
abbrev Kit := Key → Entry
def Legal (A : Dec) (c : Kit) := ∀ i, Allowed A (c i).1 (c i).2
def path (c : Kit) : Path → Entry
  | [] => (false,fun _ _ => 0)
  | i::w => ((c i).1 ^^ (path c w).1,composeT (c i).1 (c i).2 (path c w).2)
def Equivalent (c : Kit) (u v : Path) :=
  (path c u).1 = (path c v).1 ∧ Gauge (path c u).2 (path c v).2
def Sensitive (c : Kit) := ∃ u v, ¬ Equivalent c (u++v) (v++u)

-- One binary function of experiments can be read on either side.
def CommonBit (m : Machine) (x : X) (c : Kit) := ∃ b : Path → Bool,
  Reads (actual m x) b ∧ (∀ u v, Equivalent c u v → b u = b v) ∧
  ∃ u v, b (u++v) ≠ b (v++u)

-- Just an encoding of experiments. No decoder law for multiplication.
def Capacity (m : Machine) (x : X) (c : Kit) (n : Nat) :=
  ∃ r : Path → Fin n, ∀ u v, r u = r v →
    actual m x u = actual m x v ∧ Equivalent c u v

-- For all words, the transport class is exactly the return quotient.
def SameLaw (c : Kit) := ∃ k, ∀ u v, Equivalent c u v ↔
  project k (home u) = project k (home v)

def Models (c : Kit) (t : Bool) (send : Send) :=
  ∀ u v, Equivalent c u v ↔ away t send u = away t send v

variable {A : Dec} {c : Kit} {t : Bool} {send : Send}
theorem realizations (table : Table A (prod t)) :
    (∀ c, Legal A c → ∃ send, Models c t send) ∧
    (∀ send, ∃ c, Legal A c ∧ Models c t send) := by
  obtain ⟨lab,onL,eqL,joinL⟩ := table
  let label := fun (c : Kit) i => lab (c i).1 (c i).2
  have zero : Allowed A false (fun _ _ => 0) := by
    intro s g h
    refine ⟨0,?_⟩
    unfold delta; rw [Bool.xor_false]; grind
  have unit : lab false (fun _ _ => 0) = 0 := by
    have e := (joinL _ _ _ _ zero zero).2
    have z : composeT false (fun _ _ => 0) (fun _ _ => 0) = (fun _ _ => 0) := by
      funext s g; unfold composeT; grind
    rw [Bool.xor_self,z] at e
    exact (by decide : ∀ t a, a = prod t a a → a = 0) _ _ e
  have ev (c : Kit) (p : Legal A c) (w) : Allowed A (path c w).1 (path c w).2 ∧
      lab (path c w).1 (path c w).2 = away t (label c) w := by
    induction w with
    | nil => exact ⟨zero,unit⟩
    | cons i w ih =>
      have k := joinL _ _ _ _ (p i) ih.1
      rw [ih.2] at k
      exact k
  have good (c : Kit) (p : Legal A c) : Models c t (label c) := by
    intro u v
    rw [← (ev c p u).2,← (ev c p v).2]
    exact (eqL _ _ _ _ (ev c p u).1 (ev c p v).1).symm
  refine ⟨fun c p => ⟨_,good c p⟩,fun send => ?_⟩
  let e := fun i => Classical.choose (onL (send i))
  let u := fun i => Classical.choose (Classical.choose_spec (onL (send i)))
  let c : Kit := fun i => (e i,u i)
  have spec (i) : Allowed A (c i).1 (c i).2 ∧ label c i = send i :=
    Classical.choose_spec (Classical.choose_spec (onL (send i)))
  have ok : Legal A c := fun i => (spec i).1
  exact ⟨c,ok,(show label c = send from funext fun i => (spec i).2) ▸ good c ok⟩

theorem sensitive (p : Models c t send) : Sensitive c ↔ Active t send := by
  unfold Models at p
  simp only [Sensitive,Active,p,Ne]

theorem common (p : Models c t send) (m : Machine) (x : X) :
    CommonBit m x c ↔ Signal m x t send := by
  constructor
  · rintro ⟨b,r,s,u,v,n⟩
    have k : Reads (away t send) b := (fibres _ _).mpr fun a d e => s a d ((p _ _).mpr e)
    obtain ⟨dec,hd⟩ := k
    classical
    let test := fun z => if h : ∃ w, away t send w = z then dec ⟨z,h⟩ else false
    have eq : (fun w => test (away t send w)) = b := by
      funext w
      simp only [test,dite_eq_left (show ∃ u, away t send u = away t send w from ⟨w,rfl⟩)]
      exact hd w
    refine ⟨test,eq.symm ▸ r,u,v,?_⟩
    exact fun e => n ((congrFun eq _).symm.trans (e.trans (congrFun eq _)))
  · rintro ⟨b,r,n⟩
    exact ⟨_,r,fun u v e => congrArg b ((p _ _).mp e),n⟩

theorem capacity (p : Models c t send) {m : Machine} (ok : m.Test) (x : X) (n : Nat) :
    Capacity m x c n ↔ Fits (paired t send) n := by
  classical
  constructor
  · rintro ⟨r,h⟩
    let rep := fun i => if e : ∃ w, r w = i then Classical.choose e else []
    have eq (w) : r (rep (r w)) = r w := by
      have e : ∃ u, r u = r w := ⟨w,rfl⟩
      simp only [rep,dite_eq_left e]; exact Classical.choose_spec e
    refine ⟨fun i => home (rep i),fun i => away t send (rep i),?_⟩
    rintro _ _ ⟨w,rfl,rfl⟩
    obtain ⟨a,b⟩ := h _ _ (eq w)
    exact ⟨r w,(same m ok x _ _).mp a,(p _ _).mp b⟩
  · rintro ⟨f,g,h⟩
    have got (w) := h _ _ ⟨w,rfl,rfl⟩
    let r := fun w => Classical.choose (got w)
    have e (w) : f (r w) = home w ∧ g (r w) = away t send w := Classical.choose_spec (got w)
    refine ⟨r,fun u v d => ?_⟩
    have a := e u
    rw [d] at a
    exact ⟨(same m ok x _ _).mpr (a.1.symm.trans (e v).1),(p _ _).mpr (a.2.symm.trans (e v).2)⟩

#print axioms realizations
#print axioms sensitive
#print axioms common
#print axioms capacity
end TwistStudy.Memory.Joint
