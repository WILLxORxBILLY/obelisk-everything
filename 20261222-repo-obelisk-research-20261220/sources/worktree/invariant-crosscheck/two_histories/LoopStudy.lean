import Obelisk.Recovery
import ObeliskV6.Analysis.Port.Derive
import Mathlib.Logic.Equiv.Basic
import Mathlib.Logic.Function.Iterate

namespace LoopStudy
open Obelisk.One
noncomputable section
variable {P V E X Y Z : Type}
def Rec (r : X → Y) (t : X → Z) :=
  ∃ d : {v // ∃ x, r x = v} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

def Comm (F G : P → P) := ∀ x, F (G x) = G (F x)
def Ad (T : P ≃ P) (C : P → P) (z : P) := T (C (T.symm z))
def link (T : P ≃ P) (A B : P → P) := ∀ z, T (A z) = B (T z)
def back (F G D : P ≃ P) (z : P) := G.symm (D (F z))

theorem route (T : P ≃ P) (A B : P → P) : link T A B ↔ B = Ad T A := by
  constructor
  · intro h
    funext x
    unfold Ad
    rw [h,T.apply_symm_apply]
  · rintro rfl z
    simp [Ad]

theorem edge (F G D : P ≃ P) (C : P → P) :
    link D (Ad F C) (Ad G C) ↔ Comm (back F G D) C := by
  constructor
  · intro h x
    have k := congrArg G.symm (h (F x))
    simpa only [Ad,back,F.symm_apply_apply,G.symm_apply_apply] using k
  · intro h x
    have k := congrArg G (h (F.symm x))
    simpa only [Ad,back,F.apply_symm_apply,G.apply_symm_apply] using k

-- A rooted path into each frame, extra overlap edges, and any prescribed
-- local constraints. The path equations are consequences of the tree edges.
theorem simultaneous (F : V → P ≃ P) (src dst : E → V) (D : E → P ≃ P)
    (allowed : V → (P → P) → Prop) (C : P → P) :
    (∃ L : V → P → P, (∀ v, link (F v) C (L v)) ∧
      (∀ v, allowed v (L v)) ∧ (∀ e, link (D e) (L (src e)) (L (dst e)))) ↔
    (∀ v, allowed v (Ad (F v) C)) ∧
      (∀ e, Comm (back (F (src e)) (F (dst e)) (D e)) C) := by
  constructor
  · rintro ⟨L,roots,yes,edges⟩
    have eq : L = fun v => Ad (F v) C := funext fun v => (route _ _ _).mp (roots v)
    subst L
    exact ⟨yes,fun e => (edge _ _ _ _).mp (edges e)⟩
  · rintro ⟨yes,edges⟩
    exact ⟨_,fun v => (route _ _ _).mpr rfl,yes,fun e => (edge _ _ _ _).mpr (edges e)⟩

-- A path-dependent instruction is a different target from one common map.
theorem history (read : X → Y) (T : X → P ≃ P) (C : P → P) :
    Rec read (fun x => Ad (T x) C) ↔ ∀ x y, read x = read y →
      Comm (fun z => (T y).symm (T x z)) C := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y eq z
    have k := congrArg (T y).symm (congrFun (h x y eq) (T x z))
    simpa only [Ad,Equiv.symm_apply_apply] using k
  · intro h x y eq
    funext z
    have k := congrArg (T y) (h x y eq ((T x).symm z))
    simpa only [Ad,Equiv.apply_symm_apply] using k

def Carries (H : Op P) (F : P → P) :=
  ∀ x y z, F (s H x y z) = s H (F x) (F y) (F z)

def Pair (F : P → P) (a b : P) :=
  (F a = a ∧ F b = b) ∨ (F a = b ∧ F b = a)

variable {H : Op P} {a b c u v : P}

theorem preserves (h : Axiom H) (many : Room P) (ab : a ≠ b)
    (F : P → P) (inj : Function.Injective F) (comm : Comm F (s H a b)) :
    Pair F a b := by
  have L := (axiom_iff H).mp h
  have k := L.fixed many a b ab
  have fa := (k (F a)).mp ((comm a).symm.trans (congrArg F ((k a).mpr (.inl rfl))))
  have fb := (k (F b)).mp ((comm b).symm.trans (congrArg F ((k b).mpr (.inr rfl))))
  have diff := inj.ne ab
  rcases fa with ha|ha <;> rcases fb with hb|hb
  · exact False.elim (diff (ha.trans hb.symm))
  · exact .inl ⟨ha,hb⟩
  · exact .inr ⟨ha,hb⟩
  · exact False.elim (diff (ha.trans hb.symm))

theorem pair_iff (h : Axiom H) (many : Room P) (ab : a ≠ b)
    (F : P → P) (inj : Function.Injective F) (car : Carries H F) :
    Comm F (s H a b) ↔ Pair F a b := by
  refine ⟨preserves h many ab F inj,?_⟩
  intro hp x
  rw [car]
  rcases hp with ⟨r,t⟩|⟨r,t⟩
  · rw [r,t]
  · rw [r,t,((axiom_iff H).mp h).sym]

theorem pin (F : P → P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (p : Pair F a b) (q : Pair F a c) : F a = a ∧ F b = b ∧ F c = c := by
  rcases p with ⟨r,s⟩|⟨r,s⟩ <;> rcases q with ⟨t,w⟩|⟨t,w⟩
  · exact ⟨r,s,w⟩
  · exact False.elim (ac (r.symm.trans t))
  · exact False.elim (ab (t.symm.trans r))
  · exact False.elim (bc (r.symm.trans t))

inductive Built (H : Op P) (a b c : P) : P → Prop
  | first : Built H a b c a
  | second : Built H a b c b
  | third : Built H a b c c
  | step {i j k : P} : Built H a b c i → Built H a b c j → Built H a b c k →
      Built H a b c (s H i j k)

theorem extend (F : P → P) (car : Carries H F) (fix : F a = a ∧ F b = b ∧ F c = c)
    (z : P) (built : Built H a b c z) : F z = z := by
  induction built with
  | first => exact fix.1
  | second => exact fix.2.1
  | third => exact fix.2.2
  | step _ _ _ p q r => rw [car,p,q,r]

theorem rigid (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (F : P → P) (inj : Function.Injective F) (car : Carries H F)
    (A : Comm F (s H a b)) (B : Comm F (s H a c)) :
    ∀ z, Built H a b c z → F z = z := by
  have m := of_triple ab ac bc
  exact extend F car (pin F ab ac bc (preserves h m ab _ inj A) (preserves h m ac _ inj B))

def loop (H : Op P) (a b c z : P) := s H a c (s H a b z)

theorem injGate (h : Axiom H) (a b : P) : Function.Injective (s H a b) :=
  Function.LeftInverse.injective (((axiom_iff H).mp h).twice a b)

theorem square_fixed (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (z : P) :
    loop H a b c (loop H a b c z) = z ↔ z = a := by
  have L := (axiom_iff H).mp h
  have m := of_triple ab ac bc
  have e := h.fourth a c b ac ab bc.symm
  unfold loop
  rw [L.carry a c a b,L.twice,L.anchor m _ _ ac]
  exact (L.contact e.1.symm ab (.inl rfl) (.inl rfl) z).trans
    (or_iff_right e.2.2.1)

theorem blocked (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (uv : u ≠ v) :
    ¬ Comm (loop H a b c) (s H u v) := by
  intro k
  have inj : Function.Injective (loop H a b c) :=
    (injGate h a c).comp (injGate h a b)
  have pair := preserves h (of_triple ab ac bc) uv _ inj k
  have both : loop H a b c (loop H a b c u) = u ∧
      loop H a b c (loop H a b c v) = v := by
    rcases pair with ⟨r,t⟩|⟨r,t⟩ <;> simp only [r,t,and_self]
  exact uv (((square_fixed h ab ac bc u).mp both.1).trans
    ((square_fixed h ab ac bc v).mp both.2).symm)

-- Keep one path A = S_ab, keep the endpoint c of the other, and require A
-- as the correction. Its only admissible new partner for c is A(c).
theorem forced_partner (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (uc : u ≠ c) : Comm (s H a b) (s H u c) ↔ u = s H a b c := by
  have L := (axiom_iff H).mp h
  have move := (h.fourth a b c ab ac bc).2.2.1
  rw [pair_iff h (of_triple ab ac bc) uc _ (injGate h _ _) (L.carry a b)]
  constructor
  · rintro (⟨_,k⟩|⟨_,k⟩)
    · exact False.elim (move k)
    · exact k.symm
  · rintro rfl
    exact .inr ⟨L.twice _ _ _,rfl⟩

theorem swap_loop (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let A := s H a b
    let B := s H c (A c)
    B (A a) = b ∧ B (A b) = a ∧ ∀ z, B (A (B (A z))) = z := by
  have L := (axiom_iff H).mp h
  have m := of_triple ab ac bc
  have e := h.fourth a b c ab ac bc
  have k := (forced_partner h ab ac bc e.2.2.1).mpr rfl
  refine ⟨?_,?_,?_⟩
  · rw [L.anchor m _ _ ab]
    exact e.2.2.2.2.1
  · rw [(L.fixed m a b ab b).mpr (.inr rfl)]
    exact e.2.2.2.2.2.1
  · intro z
    simp only [L.sym c (s H a b c)]
    rw [k,L.twice,L.twice]


theorem carries_loop (h : Axiom H) (a b c : P) : Carries H (loop H a b c) := by
  have L := (axiom_iff H).mp h
  intro x y z
  unfold loop
  rw [L.carry a b,L.carry a c]

theorem doubled (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (n : Nat) (x : P) :
    let F := loop H a b c
    F^[n] (F^[n] x) = s H a (F^[n] b) (s H a b x) := by
  let F := loop H a b c
  have L := (axiom_iff H).mp h
  have m := of_triple ab ac bc
  have fa : F a = a := by
    unfold F loop
    rw [L.anchor m a b ab,L.anchor m a c ac]
  have key (t : P) : F (s H a b (F t)) = s H a b t := by
    unfold F loop
    rw [L.twice a b,L.twice a c]
  change F^[n] (F^[n] x) = s H a (F^[n] b) (s H a b x)
  induction n generalizing x with
  | zero => exact (L.twice a b x).symm
  | succ n ih =>
    have car : Carries H F := carries_loop h a b c
    rw [Function.iterate_succ_apply' F n b,Function.iterate_succ_apply' F n,
      Function.iterate_succ_apply F n x,ih,car,fa,key]

theorem no_repeat (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (free : Function.Injective (fun i : Nat => (loop H a b c)^[i] b))
    (k : Nat) (pos : k ≠ 0) (uv : u ≠ v) :
    ¬ Comm ((loop H a b c)^[k]) (s H u v) := by
  let F := loop H a b c
  have L := (axiom_iff H).mp h
  have m := of_triple ab ac bc
  have fa : F a = a := by
    unfold F loop
    rw [L.anchor m _ _ ab,L.anchor m _ _ ac]
  have inj : Function.Injective F := (injGate h _ _).comp (injGate h _ _)
  have fk : F^[k] a = a := Function.iterate_fixed fa k
  have ad : a ≠ F^[k] b := fun e => ab ((inj.iterate k) (fk.trans e))
  have db : F^[k] b ≠ b := fun e => pos (@free k 0 e)
  have only (z : P) (eq : F^[k] (F^[k] z) = z) : z = a := by
    have eh : s H a (F^[k] b) (s H a b z) = z :=
      (doubled h ab ac bc k z).symm.trans eq
    exact ((L.contact ad ab (.inl rfl) (.inl rfl) z).mp eh).resolve_left db
  intro comm
  have pair := preserves h m uv (F^[k]) (inj.iterate k) comm
  have both : F^[k] (F^[k] u) = u ∧ F^[k] (F^[k] v) = v := by
    rcases pair with ⟨r,t⟩|⟨r,t⟩ <;> simp only [r,t,and_self]
  exact uv ((only u both.1).trans (only v both.2).symm)

def tour (F : P ≃ P) (n : Nat) : P ≃ P where
  toFun := (⇑F)^[n]
  invFun := (⇑F.symm)^[n]
  left_inv := Function.LeftInverse.iterate (Equiv.symm_apply_apply F) n
  right_inv := Function.LeftInverse.iterate (Equiv.apply_symm_apply F) n

theorem exact_memory (F : P ≃ P) (C : P → P)
    (never : ∀ k : Nat, k ≠ 0 → ¬ Comm ((⇑F)^[k]) C) (tag : Nat → Y) :
    Rec tag (fun n => Ad (tour F n) C) ↔ Function.Injective tag := by
  rw [history]
  constructor
  · intro h
    have le : ∀ i j : Nat, tag i = tag j → j ≤ i → i = j := by
      intro i j eq ji
      obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le ji
      by_cases pos : k = 0
      · rw [pos,Nat.add_zero]
      apply False.elim
      apply never k pos
      have rel (z : P) : (tour F j).symm ((tour F (j+k)) z) = (⇑F)^[k] z := by
        change (tour F j).symm ((⇑F)^[j+k] z) = _
        rw [Function.iterate_add_apply]
        exact (tour F j).symm_apply_apply _
      intro z
      simpa only [rel] using h (j+k) j eq z
    intro i j e
    rcases Nat.le_total j i with l|l
    · exact le i j e l
    · exact (le j i e.symm l).symm
  · intro inj i j eq z
    obtain rfl := inj eq
    simp

section Orbit
open Universal Forcing.Progression
variable {A : Type} [Zero A] {J : Op (Option A)}
-- The native free progression, with the shared pole named none.
theorem clock_free (h : Axiom J) (q : A) (hq : q ≠ 0) :
    Function.Injective (fun n : Nat => (loop J none (some 0) (some q))^[n] (some 0)) := by
  let E := ((axiom_iff J).mp h).exchange (Obelisk.One.room hq)
  have ne : E.R q 0 ≠ 0 := fun t => hq ((E.reflect_fixed q 0).mp t).symm
  have free : Free E.T (E.R q 0) := ((axiom_iff J).mp h).free _ ne
  have code := index_injective E.generated (E.R q 0) free
  have trans (t : A) : loop J none (some 0) (some q) (some t) = some (E.T (E.R q 0) t) := by
    change E.s none (some q) (E.s none (some 0) (some t)) = _
    rw [E.point,E.point,Exchange.T,E.mid_eq (a := E.R q 0) (c := q) rfl]
  have lift (n : Nat) :
      (loop J none (some 0) (some q))^[n] (some 0) = some ((E.T (E.R q 0))^[n] 0) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply',ih,trans,Function.iterate_succ_apply']
  intro i j eq
  simp only [lift] at eq
  exact code (Option.some.inj eq)
end Orbit


def four (H : Op P) (a b c : P) := s H a (s H a c b) b
def seven (H : Op P) (a b c : P) :=
  loop H a b c (loop H a b c (loop H a b c c))

theorem map_four (F : P → P) (car : Carries H F) (a b c : P) :
    F (four H a b c) = four H (F a) (F b) (F c) := by
  unfold four
  rw [car,car]

theorem map_seven (F : P → P) (car : Carries H F) (a b c : P) :
    F (seven H a b c) = seven H (F a) (F b) (F c) := by
  unfold seven loop
  rw [car,car,car,car,car,car]

-- The assumptions below are finite readings, certified by the native graph.
-- They do not assert that every table supplies the same harmonic numbers.
theorem third_link (h : Axiom H) (many : Room P) (ab : a ≠ b) (cu : c ≠ u)
    (fourth : four H a b c = u) (large : four H a b u ≠ c)
    (small : four H b a c ≠ u) (moved : seven H b a u ≠ seven H a b c)
    (w : P) (diff : seven H a b c ≠ w)
    (F : P → P) (inj : Function.Injective F) (car : Carries H F)
    (nontriv : ∃ z, Built H a b c z ∧ F z ≠ z)
    (A : Comm F (s H a b)) (B : Comm F (s H c u)) :
    Comm F (s H (seven H a b c) w) → w = seven H b a u := by
  have first := preserves h many ab _ inj A
  have second := preserves h many cu _ inj B
  intro C
  have last := preserves h many diff _ inj C
  have calc4 := map_four F car a b c
  rw [fourth] at calc4
  rcases first with ⟨i,j⟩|⟨i,j⟩ <;> rcases second with ⟨p,q⟩|⟨p,q⟩
  · obtain ⟨z,built,ne⟩ := nontriv
    exact False.elim (ne (extend F car ⟨i,j,p⟩ z built))
  · rw [q,i,j,p] at calc4
    exact False.elim (large calc4.symm)
  · rw [q,i,j,p] at calc4
    exact False.elim (small calc4.symm)
  · have k := map_seven F car a b c
    rw [i,j,p] at k
    rcases last with ⟨e,_⟩|⟨e,_⟩
    · exact False.elim (moved (k.symm.trans e))
    · exact e.symm.trans k

theorem same_on_generated (F G : P → P) (f : Carries H F) (g : Carries H G)
    (eq : F a = G a ∧ F b = G b ∧ F c = G c) (z : P) (built : Built H a b c z) :
    F z = G z := by
  induction built with
  | first => exact eq.1
  | second => exact eq.2.1
  | third => exact eq.2.2
  | step _ _ _ p q r => rw [f,g,p,q,r]

theorem single_change {I : Type} (initial : I) (ok : I → Prop) (x : I)
    (must : ∀ y, ok y ↔ y = x) (bad : initial ≠ x) (read : I → Y) :
    (Rec read ok → read initial ≠ read x) ∧ (∃! y, ok y) := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h eq
    have g : ok initial := (h _ _ eq).symm ▸ ((must x).mpr rfl)
    exact bad ((must _).mp g)
  · exact ⟨x,(must x).mpr rfl,fun y o => (must y).mp o⟩

end
end LoopStudy
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms LoopStudy.route
#print axioms LoopStudy.edge
#print axioms LoopStudy.simultaneous
#print axioms LoopStudy.history
#print axioms LoopStudy.preserves
#print axioms LoopStudy.pair_iff
#print axioms LoopStudy.pin
#print axioms LoopStudy.extend
#print axioms LoopStudy.rigid
#print axioms LoopStudy.injGate
#print axioms LoopStudy.square_fixed
#print axioms LoopStudy.blocked
#print axioms LoopStudy.forced_partner
#print axioms LoopStudy.swap_loop
#print axioms LoopStudy.carries_loop
#print axioms LoopStudy.doubled
#print axioms LoopStudy.no_repeat
#print axioms LoopStudy.exact_memory
#print axioms LoopStudy.clock_free
#print axioms LoopStudy.map_four
#print axioms LoopStudy.map_seven
#print axioms LoopStudy.third_link
#print axioms LoopStudy.same_on_generated
#print axioms LoopStudy.single_change
