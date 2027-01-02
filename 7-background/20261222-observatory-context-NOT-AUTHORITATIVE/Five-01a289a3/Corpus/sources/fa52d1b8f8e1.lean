import Incidence
set_option autoImplicit false
noncomputable section
namespace TrCoherence
open Twisted Otherness.Return PxKernel Module Incidence
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

def Over (p : V → E) := ∀ x, ∃ i : F, p x = point D x i

theorem overPair {p : V → E} (hp : Over D p) (x y : V) :
    D.Ω (p x) (p y) = D.B x y := by
  obtain ⟨i,h⟩ := hp x
  obtain ⟨j,k⟩ := hp y
  rw [h,k]
  simp [point,LinearMap.add_apply,LinearMap.smul_apply,D.sec_pair,D.sec_r,
    symm D.altE D.r (D.sec y),D.altE.self_eq_zero]

theorem overInside {p : V → E} (hp : Over D p) (x : V) : p x ∈ perp D := by
  obtain ⟨i,h⟩ := hp x
  rw [h]
  exact (perp D).add_mem (D.sec_r x) ((perp D).smul_mem i
    (show D.r ∈ perp D from D.altE.self_eq_zero _))

def gate (p : V → E) (x : V) := T D.altE (p x)

theorem conjugation {p : V → E} (hp : Over D p) (x y : V) (q : D.B x y = 1) :
    gate D p x * gate D p y * gate D p x = T D.altE (p x + p y) := by
  have k : T D.altE (p x) (p y) = p x + p y := by
    rw [T_apply,overPair D hp,symm D.alt y x,q,one_smul,add_comm]
  unfold gate
  rw [intertwine D.altE _ (T_iso D.altE (p x)),k,mul_assoc,T_sq,mul_one]

theorem coherentIff {p : V → E} (hp : Over D p) (x y : V) (q : D.B x y = 1) :
    (∀ a ∈ perp D, (gate D p x * gate D p y * gate D p x) a = gate D p (x+y) a) ↔
    p (x+y) = p x + p y := by
  rw [conjugation D hp x y q]
  constructor
  · intro h
    have k := h (p x) (overInside D hp x)
    rw [gate,T_apply,T_apply,map_add,D.altE.self_eq_zero,overPair D hp,
      overPair D hp,map_add,D.alt.self_eq_zero,q,zero_add,one_smul] at k
    simpa using (add_left_cancel k).symm
  intro e a _
  rw [gate,e]

def moved (w : V) (x : V) := shear D w (D.sec x)

theorem movedOver (w : V) : Over D (moved D w) :=
  fun x => ⟨D.B x w,secShear D w x⟩

theorem movedSum (w x y : V) (q : D.B x y = 1) :
    moved D w (x+y) = moved D w x + moved D w y := by
  unfold moved
  rw [← (positive D x y q).2,shearAdd]

theorem intertwines (w x : V) (a : E) (h : a ∈ perp D) :
    gate D (moved D w) x (shear D w a) = shear D w (D.L x a) := by
  have ar : D.Ω a D.r = 0 := h
  rw [gate,moved,T_apply,pair D w h (D.sec_r x),Px.lin,ar,zero_smul,add_zero,shearAdd]
  rcases binary (D.Ω a (D.sec x)) with k|k
  · rw [k,zero_smul,zero_smul,(fixes D w).1]
  rw [k,one_smul,one_smul]

theorem wordInside (l : List V) (a : E) (h : a ∈ perp D) :
    (l.map D.L).prod a ∈ perp D := by
  induction l with
  | nil => exact h
  | cons x l ih =>
    change D.Ω (D.L x ((l.map D.L).prod a)) D.r = 0
    rw [← (D.LCover x).fix,(D.LCover x).iso]
    exact ih

theorem wordTransport (w : V) (l : List V) (a : E) (h : a ∈ perp D) :
    (l.map (gate D (moved D w))).prod (shear D w a) =
    shear D w ((l.map D.L).prod a) := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    rw [List.map_cons,List.prod_cons,mul_apply_eq_comp,ih,
      intertwines D w x _ (wordInside D l a h)]
    rfl

theorem sameRelations [FiniteDimensional F V] [FiniteDimensional F E]
    (w : V) (l m : List V) (e : (l.map D.τ).prod = (m.map D.τ).prod)
    (a : E) (h : a ∈ perp D) :
    (l.map (gate D (moved D w))).prod a = (m.map (gate D (moved D w))).prod a := by
  have k := Incidence.inside D w a h
  rw [← undo D w a,wordTransport D w l _ k,wordTransport D w m _ k,
    Px.underlying,Px.underlying,e]

theorem reference (x : V) : moved D 0 x = D.sec x := by
  rw [moved,secShear,map_zero,zero_smul,add_zero]


def Triangles (p : V → E) := ∀ x y, D.B x y = 1 → p (x+y) = p x + p y

theorem acts {p : V → E} (hp : Over D p) (t : Triangles D p) (x y : V) (i : F) :
    gate D p x (p y + i • D.r) = p (D.base x y) + i • D.r := by
  have a : D.Ω D.r (p x) = 0 := (symm D.altE _ _).trans (overInside D hp x)
  rw [gate,T_apply,Model.base,T_apply,map_add,LinearMap.add_apply,map_smul,
    LinearMap.smul_apply,a,smul_zero,add_zero,overPair D hp]
  rcases binary (D.B y x) with e|e
  · rw [e,zero_smul,zero_smul,add_zero,add_zero]
  rw [e,one_smul,one_smul,t y x e,add_right_comm]

theorem actsWord {p : V → E} (hp : Over D p) (t : Triangles D p)
    (l : List V) (y : V) (i : F) :
    (l.map (gate D p)).prod (p y + i • D.r) = p ((l.map D.base).prod y) + i • D.r := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    rw [List.map_cons,List.prod_cons,mul_apply_eq_comp,ih,acts D hp t]
    rfl

def Respects (p : V → E) := ∀ (l m : List V), (l.map D.base).prod = (m.map D.base).prod →
    ∀ a ∈ perp D, (l.map (gate D p)).prod a = (m.map (gate D p)).prod a

theorem allIff {p : V → E} (hp : Over D p) : Respects D p ↔ Triangles D p := by
  constructor
  · intro all x y q
    apply (coherentIff D hp x y q).mp
    have b : D.base x * D.base y * D.base x = D.base (x+y) := by
      have k : T D.alt x y = x+y := by
        rw [T_apply,symm D.alt y x,q,one_smul,add_comm]
      unfold Model.base
      rw [intertwine D.alt _ (T_iso D.alt x),k,mul_assoc,T_sq,mul_one]
    have a := all [x,y,x] [x+y] (by simp [← mul_assoc,b])
    simpa only [List.map_cons,List.map_nil,List.prod_cons,List.prod_nil,mul_one,← mul_assoc] using a
  intro t l m e a h
  obtain ⟨y,i,rfl⟩ := decompose D a h
  obtain ⟨j,q⟩ := hp y
  let k := 1 + D.Q (D.j y) + j
  have u : p y = D.j y + k • D.r := by
    rw [q,point,Model.sec,add_assoc,← add_smul]
  have v : D.j y + i • D.r = p y + (k+i) • D.r := by
    rw [u,add_smul k i,add_assoc (D.j y),← add_assoc (k • D.r),double,zero_add]
  rw [v,actsWord D hp t,actsWord D hp t,e]


def action (w : V) (x : {x : V // x ≠ 0}) (a : perp D) := gate D (moved D w) x.val a.val

theorem actionUnique : Function.Injective (action D) := by
  intro w v e
  apply sum_zero.mp
  apply D.nd
  intro x
  by_cases nx : x = 0
  · rw [nx,map_zero]
  obtain ⟨y,q⟩ := D.partner x nx
  have k (u : V) : action D u ⟨x,nx⟩ ⟨D.sec y,D.sec_r y⟩ = D.sec y + moved D u x := by
    change T D.altE (moved D u x) (D.sec y) = _
    have h : D.Ω (D.sec y) (moved D u x) = 1 := by
      rw [moved,secShear,map_add,map_smul,D.sec_r,smul_zero,add_zero,D.sec_pair,symm D.alt y x,q]
    rw [T_apply,h,one_smul]
  have z := k w
  rw [e,k v] at z
  have h := add_left_cancel z
  rw [moved,moved,secShear,secShear] at h
  have b := congrArg (D.Ω D.e) (add_left_cancel h)
  simp only [map_smul,D.er,smul_eq_mul,mul_one] at b
  rw [symm D.alt,map_add,b,double]

theorem repair {R : Type} (read : V → R) :
    Residual.Rec read (action D) ↔ Function.Injective read := by
  rw [Residual.Rec,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => actionUnique D (h _ _ e),fun h _ _ e => congrArg (action D) (h e)⟩

theorem bits [FiniteDimensional F V] :
    (∃ g : V → Fin (finrank F V) → F, Residual.Rec g (action D)) ∧
    ∀ k : ℕ, ∀ g : V → Fin k → F, Residual.Rec g (action D) → finrank F V ≤ k := by
  obtain ⟨⟨g,h⟩,b⟩ := globalBits D
  exact ⟨⟨g,(repair D g).mpr ((globalRepair D g).mp h)⟩,fun k f q =>
    b k f ((globalRepair D f).mpr ((repair D f).mp q))⟩

end TrCoherence
end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms TrCoherence.overPair
#print axioms TrCoherence.overInside
#print axioms TrCoherence.conjugation
#print axioms TrCoherence.coherentIff
#print axioms TrCoherence.movedOver
#print axioms TrCoherence.movedSum
#print axioms TrCoherence.intertwines
#print axioms TrCoherence.wordInside
#print axioms TrCoherence.wordTransport
#print axioms TrCoherence.sameRelations
#print axioms TrCoherence.reference
#print axioms TrCoherence.acts
#print axioms TrCoherence.actsWord
#print axioms TrCoherence.allIff
#print axioms TrCoherence.actionUnique
#print axioms TrCoherence.repair
#print axioms TrCoherence.bits
