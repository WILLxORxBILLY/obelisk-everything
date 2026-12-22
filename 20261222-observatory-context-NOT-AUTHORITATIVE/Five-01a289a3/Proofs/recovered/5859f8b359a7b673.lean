import OrbitRigidity
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Nat.Log

/-! Auxiliary readings are arbitrary functions on states agreeing on a specified
pair graph. The budget is either the number of symbols or fixed-length bits. -/
open scoped Classical
noncomputable section
namespace Orbit.Repair
variable {X Z N : Type}

def Fits (target : X → Z) (Y : Type) : Prop :=
  ∃ aux : X → Y, ∃ decode : {y // ∃ x, aux x = y} → Z,
    ∀ x, decode ⟨aux x,x,rfl⟩ = target x

def count [Fintype Z] (target : X → Z) : ℕ :=
  Fintype.card {z // ∃ x, target x = z}

theorem sharp [Fintype Z] (target : X → Z) (Y : Type) [Fintype Y] :
    Fits target Y ↔ count target ≤ Fintype.card Y := by
  unfold Fits
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  let R := {z // ∃ x, target x = z}
  constructor
  · rintro ⟨aux,h⟩
    let rep (z : R) : X := z.property.choose
    refine Fintype.card_le_of_injective (fun z : R => aux (rep z)) ?_
    intro u v eq
    exact Subtype.ext (u.property.choose_spec.symm.trans ((h _ _ eq).trans v.property.choose_spec))
  · intro h
    obtain ⟨code⟩ := Function.Embedding.nonempty_of_card_le (α := R) (β := Y) h
    refine ⟨fun x => code ⟨target x,x,rfl⟩,fun _ _ eq => ?_⟩
    exact congrArg Subtype.val (code.injective eq)

theorem exactSymbols [Fintype Z] (target : X → Z) (n : ℕ) :
    Fits target (Fin n) ↔ count target ≤ n := by
  rw [sharp,Fintype.card_fin]

theorem exactBits [Fintype Z] (target : X → Z) (b : ℕ) :
    Fits target (Fin b → Bool) ↔ count target ≤ 2^b := by
  rw [sharp,Fintype.card_fun,Fintype.card_bool,Fintype.card_fin]

theorem sameCount {W : Type} [Fintype Z] (a : X → Z) (b : W → Z)
    (eq : ∀ t, (∃ x, a x = t) ↔ ∃ y, b y = t) : count a = count b :=
  Fintype.card_congr (show {t // ∃ x, a x = t} ≃ {t // ∃ y, b y = t} from
    ⟨fun x => ⟨x.val,(eq _).mp x.property⟩,fun y => ⟨y.val,(eq _).mpr y.property⟩,
      fun _ => rfl,fun _ => rfl⟩)

abbrev Aut (G : N → N → Prop) := {f : N ≃ N // ∀ x y, G x y ↔ G (f x) (f y)}
def pull (G : N → N → Prop) (T : N → N → N → Prop) (f : Aut G) :=
  fun x y z => T (f.val x) (f.val y) (f.val z)

variable (G : N → N → Prop) (T : N → N → N → Prop)

abbrev Stab := {f : Aut G // pull G T f = T}
abbrev Label := {t // ∃ f : Aut G, pull G T f = t}

def idAut : Aut G := ⟨Equiv.refl _,fun _ _ => Iff.rfl⟩

def representative (t : Label G T) : Aut G := t.property.choose

def toStab (f : Aut G) (t : Label G T) (h : pull G T f = t.val) : Stab G T := by
  let a := representative G T t
  have l (x y : N) : G x y ↔ G (a.val.symm x) (a.val.symm y) := by
    simpa using (a.property (a.val.symm x) (a.val.symm y)).symm
  refine ⟨⟨a.val.symm.trans f.val,fun x y => (l x y).trans (f.property _ _)⟩,?_⟩
  have k : pull G T f = pull G T a := h.trans t.property.choose_spec.symm
  funext x y z
  have v := congrFun (congrFun (congrFun k (a.val.symm x)) (a.val.symm y)) (a.val.symm z)
  simpa [pull] using v

def fromStab (t : Label G T) (s : Stab G T) : Aut G :=
  let a := representative G T t
  ⟨a.val.trans s.val.val,fun x y => (a.property x y).trans (s.val.property _ _)⟩

theorem fromStab_spec (t : Label G T) (s : Stab G T) : pull G T (fromStab G T t s) = t.val := by
  let a := representative G T t
  refine Eq.trans (b := pull G T a) ?_ t.property.choose_spec
  funext x y z
  exact congrFun (congrFun (congrFun s.property (a.val x)) (a.val y)) (a.val z)

def splitAut : Aut G ≃ Label G T × Stab G T where
  toFun f :=
    let t : Label G T := ⟨pull G T f,f,rfl⟩
    (t,toStab G T f t rfl)
  invFun p := fromStab G T p.1 p.2
  left_inv f := by
    apply Subtype.ext
    apply Equiv.ext
    intro x
    let t : Label G T := ⟨pull G T f,f,rfl⟩
    let a := (representative G T t).val
    change f.val (a.symm (a x)) = f.val x
    rw [a.symm_apply_apply]
  right_inv p := by
    obtain ⟨t,s⟩ := p
    let u : Label G T := ⟨pull G T (fromStab G T t s),fromStab G T t s,rfl⟩
    have eq : u = t := Subtype.ext (fromStab_spec G T t s)
    refine Prod.ext eq ?_
    apply Subtype.ext
    apply Subtype.ext
    apply Equiv.ext
    intro x
    change s.val.val ((representative G T t).val ((representative G T u).val.symm x)) = s.val.val x
    rw [eq,Equiv.apply_symm_apply]

theorem splitCount {S : Type} [Fintype X] [Fintype Z] [Fintype S] (target : X → Z)
    (e : X ≃ {z // ∃ x, target x = z} × S) :
    Fintype.card X = count target * Fintype.card S := by
  rw [Fintype.card_congr e,Fintype.card_prod]
  unfold count
  exact congrArg (fun f : Fintype {z // ∃ x, target x = z} => @Fintype.card _ f * Fintype.card S)
    (Subsingleton.elim _ _)

variable [Fintype N]
def index : ℕ := Fintype.card (Aut G) / Fintype.card (Stab G T)

theorem partition :
    Fintype.card (Aut G) = count (pull G T) * Fintype.card (Stab G T) := by
  exact splitCount (S := Stab G T) (pull G T) (splitAut G T)

theorem count_eq : count (pull G T) = index G T := by
  have pos : 0 < Fintype.card (Stab G T) :=
    Fintype.card_pos_iff.mpr ⟨⟨idAut G,rfl⟩⟩
  rw [index,partition,Nat.mul_div_cancel _ pos]

theorem namedCost (n : ℕ) : Fits (pull G T) (Fin n) ↔ index G T ≤ n := by
  rw [exactSymbols,count_eq]
theorem namedBits (b : ℕ) : Fits (pull G T) (Fin b → Bool) ↔ index G T ≤ 2^b := by
  rw [exactBits,count_eq]
theorem leastBits (b : ℕ) : Fits (pull G T) (Fin b → Bool) ↔ Nat.clog 2 (index G T) ≤ b := by
  rw [namedBits,Nat.clog_le_iff_le_pow (by decide : 1 < 2)]

theorem namedFibre (target : X → N → N → N → Prop)
    (range : ∀ t, (∃ x, target x = t) ↔ ∃ f : Aut G, pull G T f = t) (n : ℕ) :
    Fits target (Fin n) ↔ index G T ≤ n := by
  rw [exactSymbols,sameCount target (pull G T) range,count_eq]
theorem namedFibreBits (target : X → N → N → N → Prop)
    (range : ∀ t, (∃ x, target x = t) ↔ ∃ f : Aut G, pull G T f = t) (b : ℕ) :
    Fits target (Fin b → Bool) ↔ index G T ≤ 2^b := by
  rw [exactBits,sameCount target (pull G T) range,count_eq]

omit [Fintype N] in
theorem readProjection [Fintype Z] (f : (N → N → N → Prop) → Z) (n : ℕ) :
    Fits (fun a : Aut G => f (pull G T a)) (Fin n) ↔
      count (fun a : Aut G => f (pull G T a)) ≤ n :=
  exactSymbols _ _

theorem singleBits (x y : N) (b : ℕ) :
    Fits (fun f : Aut G => pull G T f x y) (Fin b → Bool) ↔
      count (fun f : Aut G => pull G T f x y) ≤ 2^b :=
  exactBits _ _


/-- A finite group-order certificate supplies only the two hypothesis equalities.
Its substitution into the exact general formula is arithmetic. -/
theorem firstCosts
    (h : (Fintype.card (Aut G) = 3221225472 ∧ Fintype.card (Stab G T) = 12288) ∨
       (Fintype.card (Aut G) = 25165824 ∧ Fintype.card (Stab G T) = 3072)) :
    (index G T = 2^18 ∧ ∀ b, Fits (pull G T) (Fin b → Bool) ↔ 18 ≤ b) ∨
    (index G T = 2^13 ∧ ∀ b, Fits (pull G T) (Fin b → Bool) ↔ 13 ≤ b) := by
  rcases h with ⟨u,v⟩ | ⟨u,v⟩
  · have h18 : index G T = 2^18 := by rw [index,u,v]; decide
    exact .inl ⟨h18,fun b => by rw [namedBits,h18,Nat.pow_le_pow_iff_right (by decide : 1 < 2)]⟩
  · have h13 : index G T = 2^13 := by rw [index,u,v]; decide
    exact .inr ⟨h13,fun b => by rw [namedBits,h13,Nat.pow_le_pow_iff_right (by decide : 1 < 2)]⟩

variable {R : Type}
/-- The auxiliary alphabet may be reused in different graph fibres. -/
def Joint (read : X → R) (target : X → Z) (Y : Type) : Prop :=
  ∃ aux : X → Y, ∃ decode : {r // ∃ x, (read x,aux x) = r} → Z,
    ∀ x, decode ⟨(read x,aux x),x,rfl⟩ = target x

theorem jointIff (read : X → R) (target : X → Z) (Y : Type) :
    Joint read target Y ↔ ∀ r, Fits (fun x : {x // read x = r} => target x.val) Y := by
  have h (aux : X → Y) :=
    Obelisk.recovery_iff_constant_on_fibres (fun x => (read x,aux x)) target
  constructor
  · rintro ⟨aux,u⟩ r
    refine ⟨fun x => aux x.val,?_⟩
    rw [Obelisk.recovery_iff_constant_on_fibres]
    exact fun x y eq => (h aux).mp u x.val y.val (Prod.ext (x.property.trans y.property.symm) eq)
  intro v
  unfold Fits at v
  choose aux d using v
  let a (x : X) := aux (read x) ⟨x,rfl⟩
  refine ⟨a,(h a).mpr ?_⟩
  intro x y p
  have r : read x = read y := congrArg Prod.fst p
  have s : a x = a y := congrArg Prod.snd p
  have t (u : X) (w : read u = read x) : a u = aux (read x) ⟨u,w⟩ := by
    have l (r : R) (v : read u = r) : a u = aux r ⟨u,v⟩ := by
      subst r
      rfl
    exact l _ _
  have d' := d (read x)
  rw [Obelisk.recovery_iff_constant_on_fibres] at d'
  exact d' ⟨x,rfl⟩ ⟨y,r.symm⟩ ((t x rfl).symm.trans (s.trans (t y r.symm)))

theorem allGraphs (read : X → N → N → Prop) (target : X → N → N → N → Prop)
    (range : ∀ x t, (∃ y, read y = read x ∧ target y = t) ↔
      ∃ f : Aut (read x), pull (read x) (target x) f = t)
    (Y : Type) [Fintype Y] :
    Joint read target Y ↔ ∀ x, index (read x) (target x) ≤ Fintype.card Y := by
  have row (x : X) :
      Fits (fun y : {y // read y = read x} => target y.val) Y ↔
      index (read x) (target x) ≤ Fintype.card Y := by
    rw [sharp,←count_eq]
    have c : ∀ t, (∃ y : {y // read y = read x}, target y.val = t) ↔
        ∃ f : Aut (read x), pull (read x) (target x) f = t := by
      intro t
      rw [←range x t]
      exact ⟨fun ⟨a,h⟩ => ⟨a.val,a.property,h⟩,fun ⟨a,b,h⟩ => ⟨⟨a,b⟩,h⟩⟩
    rw [sameCount _ _ c]
  rw [jointIff]
  refine ⟨fun v x => (row x).mp (v _),fun v r => ?_⟩
  by_cases h : ∃ x, read x = r
  · obtain ⟨x,rfl⟩ := h
    exact (row x).mpr (v x)
  refine ⟨fun x => (h ⟨x.val,x.property⟩).elim,?_⟩
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun x => (h ⟨x.val,x.property⟩).elim

end Orbit.Repair
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Orbit.Repair.sharp
#print axioms Orbit.Repair.exactSymbols
#print axioms Orbit.Repair.exactBits
#print axioms Orbit.Repair.sameCount
#print axioms Orbit.Repair.fromStab_spec
#print axioms Orbit.Repair.splitAut
#print axioms Orbit.Repair.partition
#print axioms Orbit.Repair.count_eq
#print axioms Orbit.Repair.namedCost
#print axioms Orbit.Repair.namedBits
#print axioms Orbit.Repair.leastBits
#print axioms Orbit.Repair.namedFibre
#print axioms Orbit.Repair.namedFibreBits
#print axioms Orbit.Repair.readProjection
#print axioms Orbit.Repair.singleBits
#print axioms Orbit.Repair.splitCount
#print axioms Orbit.Repair.firstCosts
#print axioms Orbit.Repair.jointIff
#print axioms Orbit.Repair.allGraphs
