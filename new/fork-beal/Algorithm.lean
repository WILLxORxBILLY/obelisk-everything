import Protected

namespace ForkBeal.Algorithm

-- Begin Chain.lean extract (algorithm.py)
namespace ObeliskChain
section Pairing
variable {U : Type} (D : U → U → Bool)
def xs (l : List U) (f : U → Bool) : Bool := l.foldr (fun b acc => xor (f b) acc) false
end Pairing
/-! ## 38. The width-w panel cost J_w (`encode`), with the dictionary's Build recursion
    (1-obl-language/.../fundamental-9d56c052/DICTIONARY.md, section 3.4). `other` is free; each `change` a ∧ b costs 1. -/
section PanelCost
open Classical
/-- An affine combination of wires: a constant plus the sum of the listed wires. -/
def affv {X : Type} (c : Bool) (U : List (X → Bool)) (x : X) : Bool := xor c (xs U (fun v => v x))
def Aff {X : Type} (V : List (X → Bool)) (t : X → Bool) : Prop := ∃ c U, (∀ v ∈ U, v ∈ V) ∧ ∀ x, t x = affv c U x
/-- Build(0, V, T) iff T ⊆ Aff(V); Build(k + 1, V, T) iff some a, b ∈ Aff(V) give Build(k, V ∪ {a ∧ b}, T). -/
def Build {X : Type} : Nat → List (X → Bool) → List (X → Bool) → Prop
  | 0, V, T => ∀ t ∈ T, Aff V t
  | k + 1, V, T => ∃ a b, Aff V a ∧ Aff V b ∧ Build k (V ++ [fun x => a x && b x]) T
/-- Covers(Q, f): equal panel readings force equal answers; the decoder is free. -/
def PCovers {X : Type} (Q : List (X → Bool)) (f : X → Bool) : Prop :=
  ∀ x y, Q.map (fun q => q x) = Q.map (fun q => q y) → f x = f y
theorem xs_append {U : Type} (f : U → Bool) : ∀ A B : List U, xs (A ++ B) f = xor (xs A f) (xs B f)
  | [], B => by simp [xs]
  | a :: A, B => by
    show xor (f a) (xs (A ++ B) f) = xor (xor (f a) (xs A f)) (xs B f)
    rw [xs_append f A B, Bool.xor_assoc]
end PanelCost
section PanelCost5
open Classical
/-- J_w(f) = J: some panel of width at most w built with J products covers f, and none with fewer. -/
def JwIs {X : Type} (V : List (X → Bool)) (w : Nat) (f : X → Bool) (J : Nat) : Prop :=
  (∃ Q, Q.length ≤ w ∧ Build J V Q ∧ PCovers Q f) ∧ ∀ k < J, ¬ ∃ Q, Q.length ≤ w ∧ Build k V Q ∧ PCovers Q f
end PanelCost5
end ObeliskChain
-- End Chain.lean extract

-- New proofs. Read lists extensionally for inputs and by their positions for outputs.
open ObeliskChain
set_option autoImplicit false
variable {X Z I : Type}

def bank (V : List (Wire X)) : Bank X := fun v => v ∈ V

private theorem swapXor (i j u v : Bool) :
    ((i ^^ j) ^^ (u ^^ v)) = ((i ^^ u) ^^ (j ^^ v)) := by decide +kernel +revert

theorem aff_iff (V : List (Wire X)) (t : Wire X) : Aff V t ↔ Free (bank V) t := by
  constructor
  · rintro ⟨c,U,h,e⟩
    rw [show t = affv c U from funext e]
    clear e
    have a : Free (bank V) (fun x => xs U (fun v => v x)) := by
      induction U with
      | nil => exact .bit false
      | cons v l ih =>
        exact Free.other (.raw (h _ List.mem_cons_self))
          (ih fun w hw => h _ (List.mem_cons_of_mem _ hw))
    exact Free.other (.bit c) a
  · intro p
    induction p with
    | @raw v h => exact ⟨false,[v],by simpa [bank] using h,by simp [affv,xs]⟩
    | bit b => exact ⟨b,[],by simp,by simp [affv,xs]⟩
    | other _ _ a b =>
      obtain ⟨c,U,h,e⟩ := a
      obtain ⟨d,W,k,g⟩ := b
      refine ⟨c ^^ d,U ++ W,?_,?_⟩
      · intro v hv
        exact (List.mem_append.mp hv).elim (h _) (k _)
      · intro x
        simp only [e x,g x,affv,xs_append]
        exact swapXor _ _ _ _

theorem bank_adjoin (V : List (Wire X)) (w : Wire X) :
    bank (V ++ [w]) = adjoin (bank V) w := by
  funext q
  simp [bank,adjoin]

theorem build_iff_of_range {T : List (Wire X)} {O : I → Wire X}
    (coverage : ∀ t, t ∈ T ↔ ∃ i, O i = t) (V : List (Wire X)) (n : Nat) :
    Build n V T ↔ Can (bank V) n O := by
  induction n generalizing V with
  | zero =>
    rw [Build]
    constructor
    · intro h
      exact .done fun i => (aff_iff _ _).mp (h _ ((coverage _).mpr ⟨i,rfl⟩))
    · intro h t ht
      obtain ⟨i,rfl⟩ := (coverage _).mp ht
      cases h with
      | done k => exact (aff_iff _ _).mpr (k i)
  | succ n ih =>
    rw [Build]
    constructor
    · rintro ⟨a,b,l,r,p⟩
      refine Can.pay ((aff_iff _ _).mp l) ((aff_iff _ _).mp r) ?_
      rw [← bank_adjoin]
      exact (ih _).mp p
    · intro p
      cases p with
      | pay l r q =>
        refine ⟨_,_,(aff_iff _ _).mpr l,(aff_iff _ _).mpr r,(ih _).mpr ?_⟩
        rw [bank_adjoin]
        exact q

theorem build_iff (n : Nat) (V T : List (Wire X)) :
    Build n V T ↔ Can (bank V) n T.get :=
  build_iff_of_range (fun _ => List.mem_iff_get) V n

theorem covers_iff (Q : List (Wire X)) (f : Wire X) :
    PCovers Q f ↔ ∀ x y, (∀ i, Q.get i x = Q.get i y) → f x = f y := by
  constructor
  · intro h x y e
    apply h
    apply List.map_congr_left
    intro q hq
    obtain ⟨i,rfl⟩ := List.mem_iff_get.mp hq
    exact e i
  · intro h x y e
    exact h x y fun i => List.map_inj_left.mp e _ (Q.get_mem i)

def panel (V : List (Wire X)) (w : Nat) (f : Wire X) (n : Nat) : Prop :=
  ∃ d ≤ w, ∃ Q : Fin d → Wire X, Can (bank V) n Q ∧
    ∀ x y, (∀ i, Q i x = Q i y) → f x = f y

theorem panel_iff (V : List (Wire X)) (w : Nat) (f : Wire X) (n : Nat) :
    (∃ Q, Q.length ≤ w ∧ Build n V Q ∧ PCovers Q f) ↔ panel V w f n := by
  constructor
  · rintro ⟨Q,hw,p,h⟩
    exact ⟨_,hw,Q.get,(build_iff _ _ _).mp p,(covers_iff _ _).mp h⟩
  · rintro ⟨d,hw,Q,p,h⟩
    have mem (t : Wire X) : t ∈ List.ofFn Q ↔ ∃ i, Q i = t := by simp
    refine ⟨List.ofFn Q,by simpa using hw,(build_iff_of_range mem V n).mpr p,?_⟩
    intro x y e
    exact h x y (fun i => List.map_inj_left.mp e _ ((mem _).mpr ⟨i,rfl⟩))

theorem jw_iff (V : List (Wire X)) (w : Nat) (f : Wire X) (J : Nat) :
    JwIs V w f J ↔ panel V w f J ∧ ∀ k < J, ¬panel V w f k := by
  simp only [JwIs,panel_iff]

/-- Transfer the protected lower bound directly to the original list recursion.
    Only initial wires must belong to Mix. Paid products are unrestricted. -/
theorem protected_build {V F : List (Wire X)} {P : Pool Z} {G : Wire (X × Z)}
    {W : List (Wire (X × Z))} {r n p : Nat} {u : Int} (x : X)
    (lo : ∀ k, Build k V F → r ≤ k)
    (init : ∀ w ∈ W, Mix (bank V) P w)
    (exactMean : 2^p * bias P (fun z => G (x,z)) = P.size * (2*u+1))
    (prog : Build n W (G :: F.map (fun f t => f t.1))) : r + p ≤ n := by
  have cover (t : Wire (X × Z)) :
      t ∈ G :: F.map (fun f y => f y.1) ↔ ∃ i, pack F.get G i = t := by
    constructor
    · intro ht
      rcases List.mem_cons.mp ht with rfl | ht
      · exact ⟨none,rfl⟩
      obtain ⟨f,hf,rfl⟩ := List.mem_map.mp ht
      obtain ⟨i,rfl⟩ := List.mem_iff_get.mp hf
      exact ⟨some i,rfl⟩
    · rintro ⟨i,rfl⟩
      cases i with
      | none => exact List.mem_cons_self
      | some j => exact List.mem_cons_of_mem _ (List.mem_map.mpr ⟨_,F.get_mem j,rfl⟩)
  have lower : Lower (bank V) F.get r := fun k b => lo k ((build_iff k V F).mpr b)
  apply protectedCost x lower exactMean
  exact ((build_iff_of_range cover W n).mp prog).sub id id (fun w h => .raw (init w h))

/-- With both coordinates available, one exposed reading costs one change
    for their conjunction. Two readings cost zero. -/
theorem and_gap :
    let V : List (Wire (Bool × Bool)) := [Prod.fst,Prod.snd]
    let f : Wire (Bool × Bool) := fun x => x.1 && x.2
    JwIs V 1 f 1 ∧ JwIs V 2 f 0 := by
  intro V f
  have square {q : Wire (Bool × Bool)} (h : Free (bank V) q) :
      (q (false,false) ^^ q (false,true)) = (q (true,false) ^^ q (true,true)) := by
    induction h with
    | raw h =>
      simp only [bank,V,List.mem_cons,List.not_mem_nil,or_false] at h
      rcases h with rfl|rfl <;> rfl
    | bit => rfl
    | other _ _ hu hv =>
      rw [swapXor,hu,hv,swapXor]
  have raw (u : Wire (Bool × Bool)) (h : u ∈ V) : Aff V u := (aff_iff _ _).mpr (.raw h)
  refine ⟨⟨⟨[f],by decide,?_,fun x y e => by simpa using e⟩,?_⟩,
    ⟨⟨V,by decide,raw,?_⟩,by intro k hk; omega⟩⟩
  · rw [Build]
    refine ⟨Prod.fst,Prod.snd,raw _ List.mem_cons_self,raw _ (by simp [V]),?_⟩
    rw [Build]
    intro t ht
    obtain rfl := List.mem_singleton.mp ht
    exact (aff_iff _ _).mpr (.raw (List.mem_append_right _ List.mem_cons_self))
  · rintro k hk ⟨Q,hl,p,c⟩
    have e : k = 0 := by omega
    subst k
    rw [Build] at p
    cases Q with
    | nil => exact Bool.false_ne_true (c (false,false) (true,true) rfl)
    | cons q l =>
      have nil : l = [] := List.length_eq_zero_iff.mp (by simpa using hl)
      subst l
      have diff (x) (e : f x = false) : q x ≠ q (true,true) := by
        intro eq
        exact Bool.false_ne_true (e.symm.trans (c x (true,true) (by simp [eq])))
      have absurdSquare (a b c d : Bool) :
          (a ^^ b) = (c ^^ d) → a ≠ d → b ≠ d → c ≠ d → False := by decide +kernel +revert
      exact absurdSquare _ _ _ _ (square ((aff_iff _ _).mp (p q List.mem_cons_self)))
        (diff (false,false) rfl) (diff (false,true) rfl) (diff (true,false) rfl)
  · intro x y e
    simp [V] at e
    exact congrArg f (Prod.ext e.1 e.2)

#print axioms aff_iff
#print axioms build_iff_of_range
#print axioms build_iff
#print axioms covers_iff
#print axioms panel_iff
#print axioms jw_iff
#print axioms protected_build
#print axioms and_gap

end ForkBeal.Algorithm
