import Reduction
import Mathlib.FieldTheory.Finiteness

/-! General formation step for the slot and actor maps.
The action is x minus the displacement, equal to plus in binary. -/
set_option autoImplicit false
noncomputable section
open Module LinearMap

namespace WordReduction
variable {k U V : Type} [Field k] [AddCommGroup U] [Module k U]
  [AddCommGroup V] [Module k V]

variable (A : U →ₗ[k] V) (L : U ≃ₗ[k] Dual k U) (B : V ≃ₗ[k] Dual k V)
  (a : V)

def actors : k × U →ₗ[k] V := (toSpanSingleton k V a).coprod A

theorem actors_eval (r : k) (u : U) :
    actors A a (r,u) = r • a + A u := rfl

/-- Add the leading unit diagonal entry and its upper row. -/
def block : k × U →ₗ[k] Dual k (k × U) :=
  let head := (fst k k U) +
    (Dual.eval k V a).comp (B.toLinearMap.comp (A.comp (snd k k U)))
  (head.smulRight (fst k k U)) +
    ((snd k k U).dualMap.comp (L.toLinearMap.comp (snd k k U)))

theorem block_eval (r s : k) (u v : U) :
    block A L B a (r,u) (s,v) = (r + B (A u) a) * s + L u v := rfl

theorem block_injective : Function.Injective (block A L B a) := by
  rw [← ker_eq_bot,ker_eq_bot']
  rintro ⟨r,u⟩ h
  have e (s : k) (v : U) := congrArg (fun f : Dual k (k × U) => f (s,v)) h
  have uz : u = 0 := by
    apply L.injective
    apply LinearMap.ext
    intro v
    have f := e 0 v
    simpa only [block_eval,mul_zero,zero_add,map_zero,LinearMap.zero_apply] using f
  subst u
  have f := e 1 0
  simp only [block_eval,mul_one,map_zero,LinearMap.zero_apply,add_zero] at f
  subst r
  rfl

variable [Module.Finite k U]

def prepend : (k × U) ≃ₗ[k] Dual k (k × U) :=
  LinearEquiv.ofInjectiveOfFinrankEq (block A L B a)
    (block_injective A L B a) Subspace.dual_finrank_eq.symm

theorem prepend_eval (r s : k) (u v : U) :
    prepend A L B a (r,u) (s,v) = (r + B (A u) a) * s + L u v := rfl

theorem prepend_compatible (H : compatible A L B) (alt : ∀ v, B v v = 0)
    (skew : ∀ u v, B u v = -B v u) :
    compatible (actors A a) (prepend A L B a) B := by
  rintro ⟨r,u⟩ ⟨s,v⟩
  rw [prepend_eval,prepend_eval,actors_eval,actors_eval]
  simp only [map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,smul_eq_mul,
    alt,mul_zero,zero_add]
  rw [← H,skew a (A v),add_mul,add_mul, mul_comm r s,
      mul_comm (B (A u) a),mul_comm (B (A v) a)]
  simp only [mul_neg,sub_eq_add_neg,neg_add_rev]
  simp only [add_assoc,add_left_comm,add_comm]
  rw [← add_assoc, add_neg_cancel, zero_add]

def output (x : V) := x - move A L B x

theorem prepend_fire (x : V) :
    fire (actors A a) (prepend A L B a) B x =
      (B (output A L B x) a,fire A L B x) := by
  apply (firing_iff _ _ _ _ _).mpr
  rintro ⟨s,v⟩
  rw [prepend_eval,actors_eval,evaluation,output,move,comp_apply,map_sub,
      LinearMap.sub_apply,sub_add_cancel,map_add,map_smul,smul_eq_mul,mul_comm]

theorem prepend_action (x : V) :
    output (actors A a) (prepend A L B a) B x =
      output A L B x - B (output A L B x) a • a := by
  unfold output move
  rw [comp_apply,prepend_fire,actors_eval,add_comm,← sub_sub]
  rfl

#print axioms block_injective
#print axioms prepend_compatible
#print axioms prepend_fire
#print axioms prepend_action

def act (w : List V) (x : V) : V := w.foldr (fun v y => y - B y v • v) x

def bits : List V → V → List k
  | [], _ => []
  | v::w, x => B (act B w x) v :: bits w x

/-- The slot presentation exists for every list and records both
the entire ordered bit pattern and its total action. -/
theorem all_words (alt : ∀ v, B v v = 0) (skew : ∀ u v, B u v = -B v u)
    (w : List V) :
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module k E) (_ : Module.Finite k E)
      (P : E →ₗ[k] V) (Q : E ≃ₗ[k] Dual k E) (s : E → List k),
      compatible P Q B ∧ finrank k E = w.length ∧ Function.Injective s ∧
      P.range = Submodule.span k {v | v ∈ w} ∧
      (∀ x, output P Q B x = act B w x) ∧
      (∀ x, s (fire P Q B x) = bits B w x) := by
  induction w with
  | nil =>
    let E := Fin 0 → k
    let Q : E ≃ₗ[k] Dual k E := LinearEquiv.ofInjectiveOfFinrankEq 0
      (fun _ _ _ => Subsingleton.elim _ _) Subspace.dual_finrank_eq.symm
    refine ⟨E,inferInstance,inferInstance,inferInstance,0,Q,fun _ => [],?_,?_,
      fun _ _ _ => Subsingleton.elim _ _,?_,?_,fun _ => rfl⟩
    · intro x y
      have f : ∀ x, Q x = 0 := fun x => by
        rw [show x = 0 from Subsingleton.elim _ _,map_zero]
      rw [f,f,LinearMap.zero_apply,LinearMap.zero_apply,sub_self,
        LinearMap.zero_apply,map_zero,LinearMap.zero_apply]
    · simp [E]
    · simp
    · simp [act,output,move]
  | cons v w ih =>
    obtain ⟨E,_,_,_,P,Q,s,h,dim,inj,ran,out,sig⟩ := ih
    refine ⟨k × E,inferInstance,inferInstance,inferInstance,actors P v,prepend P Q B v,
      fun p => p.1 :: s p.2,prepend_compatible P Q B v h alt skew,?_,?_,?_,?_,?_⟩
    · rw [Module.finrank_prod,Module.finrank_self,dim,List.length_cons,add_comm]
    · rintro ⟨r,u⟩ ⟨t,z⟩ e
      obtain ⟨a,b⟩ := List.cons.inj e
      exact Prod.ext a (inj b)
    · have e : {x | x ∈ v::w} = insert v {x | x ∈ w} := by ext; simp
      rw [actors,range_coprod,ran,e,Submodule.span_insert,range_toSpanSingleton]
    · intro x
      rw [prepend_action,out]
      rfl
    · intro x
      rw [prepend_fire,out,bits]
      exact congrArg (List.cons _) (sig x)

#print axioms all_words

def moved (w : List V) := Submodule.span k (Set.range (fun x => x - act B w x))

def fibre (w : List V) (x : V) : Set (List k) :=
  {p | ∃ y, y - act B w y = x - act B w x ∧ bits B w y = p}

/-- An exact operational bound and cardinality statement for arbitrary words.
The alphabet cardinality is informative when k is finite. -/
theorem word_law (alt : ∀ v, B v v = 0) (skew : ∀ u v, B u v = -B v u)
    (w : List V) :
    let m := finrank k (Submodule.span k {v | v ∈ w})
    let d := finrank k (moved B w)
    2 * m ≤ w.length + d ∧
      Nat.card (Set.range (bits B w)) = (Nat.card k)^m ∧
      ∀ x, Nat.card (fibre B w x) = (Nat.card k)^(m - d) := by
  obtain ⟨E,_,_,_,P,Q,s,_,dim,inj,ran,out,sig⟩ := all_words B alt skew w
  have dis (x : V) : x - act B w x = move P Q B x := by
    rw [← out,output,sub_sub_cancel]
  have md : moved B w = (move P Q B).range := by
    rw [moved,funext dis]
    exact Submodule.span_eq (move P Q B).range
  have mem := memory_balance P Q B
  dsimp only
  rw [← ran,md]
  refine ⟨?_,?_,?_⟩
  · have len := length_identity P Q B
    omega
  · let f := fun u : (fire P Q B).range => s u
    have ie : Function.Injective f := fun _ _ e => Subtype.ext (inj e)
    have eq : Set.range (bits B w) = Set.range f := by
      ext p
      constructor
      · rintro ⟨x,rfl⟩
        exact ⟨⟨_,mem_range_self _ x⟩,sig x⟩
      · rintro ⟨⟨_,x,rfl⟩,rfl⟩
        exact ⟨x,(sig x).symm⟩
    rw [eq,Nat.card_range_of_injective ie,Module.natCard_eq_pow_finrank (K := k),firing_rank]
  · intro x
    let f := fun u : hidden P Q B => s (fire P Q B x + u)
    have ie : Function.Injective f := fun _ _ e => Subtype.ext (add_left_cancel (inj e))
    have eq : fibre B w x = Set.range f := by
      ext p
      constructor
      · rintro ⟨y,h,rfl⟩
        rw [dis,dis] at h
        have z : fire P Q B y - fire P Q B x ∈ hidden P Q B := by
          refine ⟨Submodule.sub_mem _ (mem_range_self _ _) (mem_range_self _ _),?_⟩
          change P (_ - _) = 0
          rw [map_sub]
          exact sub_eq_zero.mpr h
        refine ⟨⟨_,z⟩,?_⟩
        change s (fire P Q B x + (fire P Q B y - fire P Q B x)) = _
        rw [add_comm,sub_add_cancel,sig]
      · rintro ⟨⟨_,⟨y,rfl⟩,h⟩,rfl⟩
        refine ⟨x + y,?_,?_⟩
        · rw [dis,dis,map_add,show move P Q B y = 0 from h,add_zero]
        · rw [← sig,map_add]
    rw [eq,Nat.card_range_of_injective ie,Module.natCard_eq_pow_finrank (K := k)]
    congr 1
    omega

#print axioms word_law
end WordReduction
