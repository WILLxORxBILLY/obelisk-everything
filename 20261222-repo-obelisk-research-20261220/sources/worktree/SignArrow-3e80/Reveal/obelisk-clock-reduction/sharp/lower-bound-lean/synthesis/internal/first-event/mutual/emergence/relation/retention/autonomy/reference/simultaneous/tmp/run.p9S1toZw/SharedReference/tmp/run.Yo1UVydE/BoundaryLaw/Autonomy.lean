import Model
import MutualRetention
import ObeliskV6.Analysis.Port.Derive

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.One.Law.free
#print axioms Interleave.rival
#print axioms Gate.consequence

namespace Native
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P}

-- A comparison has no privileged names if simultaneous exchanges preserve it.
def blind {Y : Type} (H : Op P) (r : P → P → Y) :=
  ∀ u v a b, r (s H u v a) (s H u v b) = r a b

def support (H : Op P) (D : P → P → Prop) :=
  (∀ x, D x x) ∧ blind H D

theorem exchange (h : Axiom H) (m : Room P) {a b c : P} (ab : a ≠ b) (ac : a ≠ c) :
    ∃ t, s H a t a = a ∧ s H a t b = c := by
  let L := ((axiom_iff _).mp h).exchange m
  obtain ⟨t,⟨ne,k⟩,_⟩ := L.center (o:=a) (x:=b) (y:=c) ab.symm ac.symm
  exact ⟨t, (L.fixed _ _ ne.symm _).mpr (Or.inl rfl),k⟩

theorem transit (h : Axiom H) (m : Room P) (a b : P) : ∃ u v, s H u v a = b := by
  by_cases ab : a=b
  · exact ⟨a,a,by simp [ab]⟩
  obtain ⟨c,e,f⟩ := m a b ab
  obtain ⟨t,_,k⟩ := exchange h m e.symm f.symm
  exact ⟨c,t,k⟩

theorem diagonal {Y : Type} (h : Axiom H) (m : Room P)
    {r : P → P → Y} (e : blind H r) (a b c d : P) (k : a=b ↔ c=d) : r a b = r c d := by
  obtain ⟨u,v,f⟩ := transit h m a c
  rw [← e u v a b,f]
  by_cases t : a=b
  · rw [← t,f,← k.mp t]
  have j : c ≠ s H u v b := by
    rw [← f]
    exact (show Function.Involutive (s H u v) from ((axiom_iff _).mp h).twice u v).injective.ne t
  obtain ⟨w,l,g⟩ := exchange h m j (mt k.mpr t)
  rw [← e c w c (s H u v b),l,g]

theorem dichotomy (h : Axiom H) (m : Room P) {D : P → P → Prop} (d : support H D) :
    (∀ x y, D x y ↔ x=y) ∨ ∀ x y, D x y := by
  by_cases f : ∀ x y, D x y
  · exact Or.inr f
  push Not at f
  obtain ⟨a,b,k⟩ := f
  have ab : a ≠ b := fun z => k (z ▸ d.1 a)
  left;intro x y
  by_cases t : x=y
  · subst y;simp [d.1 x]
  rw [diagonal h m d.2 x y a b (iff_of_false t ab)]
  exact iff_of_false k t

def distinct (D : P → P → Prop) := ∃ x y, D x ≠ D y

theorem atom (h : Axiom H) (m : Room P) {D : P → P → Prop}
    (d : support H D) (a : distinct D) : ∀ x y, D x y ↔ x=y := by
  rcases dichotomy h m d with k|k
  · exact k
  obtain ⟨x,y,e⟩ := a
  apply False.elim;apply e;funext z
  exact propext (iff_of_true (k x z) (k y z))

def path (H : Op P) (D : P → P → Prop) :=
  ∀ x y, D x y → y=x ∨ ∃ a b, D x a ∧ D x b ∧ s H a b x = y
def exclusive (D : P → P → Prop) := ∀ x y, x ≠ y → ∀ z, D x z → ¬D y z

theorem reachable (h : Axiom H) (m : Room P) {D : P → P → Prop} (d : support H D) :
    path H D := by
  intro x y e
  rcases dichotomy h m d with a|a
  · exact Or.inl ((a x y).mp e).symm
  obtain ⟨u,v,k⟩ := transit h m x y
  exact Or.inr ⟨u,v,a x u,a x v,k⟩

theorem separate (h : Axiom H) (m : Room P) {D : P → P → Prop}
    (d : support H D) (a : distinct D) : exclusive D := by
  intro x y k z b c
  exact k (((atom h m d a x z).mp b).trans ((atom h m d a y z).mp c).symm)

theorem fullRival {H : Op P} {x y : P} (a : x ≠ y) :
    support H (fun _ _ => True) ∧ ¬exclusive (P:=P) (fun _ _ => True) :=
  ⟨⟨fun _ => trivial, fun _ _ _ _ => rfl⟩,fun g => g x y a x trivial trivial⟩
theorem minimalPort :
    Axiom (Seed.rule true) ∧ support (Seed.rule true) (fun _ _ => True) ∧
      ¬exclusive (P:=Bool) (fun _ _ => True) :=
  ⟨Seed.both true,fullRival (show false ≠ true by decide)⟩

-- A single lost distinction in an exchange-compatible code forces all of them to disappear.
def respects {Y : Type} (H : Op P) (r : P → Y) :=
  ∀ u v, Return.solve r (fun x => r (s H u v x))
theorem rigid {Y : Type} (h : Axiom H) (m : Room P) {r : P → Y} (e : respects H r) :
    Function.Injective r ∨ ∀ x y, r x = r y := by
  have d : support H (fun a b => r a = r b) := by
    refine ⟨fun _ => rfl,?_⟩
    intro u v a b;apply propext
    have k := e u v
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
    constructor
    · intro t
      have j := k _ _ t
      rwa [((axiom_iff _).mp h).twice,((axiom_iff _).mp h).twice] at j
    · exact k a b
  exact (dichotomy h m d).imp (fun k _ _ => (k _ _).mp) id

theorem fullMemory {H : Op P} : respects H id := by
  intro u v
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro a b e;exact congrArg (s H u v) e

theorem collisionMove {Y : Type} (h : Axiom H) (m : Room P)
    {r : P → Y} (e : ¬Function.Injective r) (d : ¬∀ x y, r x = r y) :
    ∃ u v x y, r x = r y ∧ r (s H u v x) ≠ r (s H u v y) := by
  by_contra! k
  have j : respects H r := by
    intro u v;rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    exact k u v
  exact (rigid h m j).elim e d

theorem cellBan (h : Axiom H) (m : Room P) {D : P → P → Prop} (d : support H D)
    {x y z : P} (a : x ≠ y) (i : D x y) (j : ¬D x z) : False :=
  (dichotomy h m d).elim (fun k => a ((k x y).mp i)) (fun k => j (k x z))

end
end Native
#print axioms Native.exchange
#print axioms Native.transit
#print axioms Native.diagonal
#print axioms Native.dichotomy
#print axioms Native.atom
#print axioms Native.reachable
#print axioms Native.separate
#print axioms Native.fullRival
#print axioms Native.minimalPort
#print axioms Native.rigid
#print axioms Native.fullMemory
#print axioms Native.collisionMove
#print axioms Native.cellBan

namespace Coordinates
open Obelisk.One Forcing.Progression
noncomputable section
-- Transfer and name adapted from the frozen forcing/axiom/Unbounded.lean.
variable {P Q : Type}

def transfer (E : Q ≃ P) (H : Op P) : Op Q :=
  fun a b x => E.symm (s H (E a) (E b) (E x))

theorem transfer_s (E : Q ≃ P) (H : Op P) (a b x) :
    E (s (transfer E H) a b x) = s H (E a) (E b) (E x) := by
  by_cases d : a = b
  · simp [d]
  rw [s,ite_eq_right d]
  exact E.apply_symm_apply _

def conjugated (E : Q ≃ P) (f : Q → Q) (u : P) := E (f (E.symm u))

@[simp] theorem at_image (E : Q ≃ P) (f : Q → Q) (u : Q) :
    conjugated E f (E u) = E (f u) := by simp [conjugated]

theorem transfer_law (E : Q ≃ P) {H : Op P} (h : Law H) : Law (transfer E H) := by
  have pair {a b : Q} {f} (k : atPair (transfer E H) a b f) :
      atPair H (E a) (E b) (conjugated E f) := by
    rcases k with rfl | rfl
    · left; funext x; simp [conjugated,transfer_s]
    · right; funext x; simp [conjugated,transfer_s]
  intro a b c ab ac f g hf hg p q hp hq x y z
  have read {w} (k : sample (transfer E H) a b f g w) :
      sample H (E a) (E b) (conjugated E f) (conjugated E g) (E w) := by
    rcases k with rfl | ⟨wa,t,ta,tb,rfl⟩
    · exact .inl rfl
    · exact .inr ⟨E.injective.ne wa,E t,E.injective.ne ta,E.injective.ne tb,
        by simp only [at_image,transfer_s]⟩
  have l : E (pull (transfer E H) a b p z) = pull H (E a) (E b) (E p) (E z) := by
    by_cases e : p = b <;> simp [pull,e,transfer_s]
  have r : E (push (transfer E H) a b q z) = push H (E a) (E b) (E q) (E z) := by
    by_cases e : q = b <;> simp [push,e,transfer_s]
  have v := h _ _ _ (E.injective.ne ab) (E.injective.ne ac) _ _
    (pair hf) (pair hg) _ _ (read hp) (read hq) (E x) (E y) (E z)
  rw [← l,← r,at_image,← transfer_s,at_image,at_image,at_image,← transfer_s] at v
  simpa only [E.injective.eq_iff] using v

/-- Name one arbitrary port by none. No enlargement of the carrier. -/
def name (a : P) : Option {x : P // x ≠ a} ≃ P := by
  classical
  refine ⟨fun x => match x with | none => a | some y => y.val,
    fun x => if h : x = a then none else some ⟨x,h⟩, ?_,?_⟩
  · rintro (_|⟨x,h⟩)
    · simp
    · simp [h]
  · intro x
    by_cases e : x = a <;> simp [e]

-- The increment is one finite word of the raw ternary exchange table.
def step (H : Op P) (a b c x : P) := s H a (s H b c a) (s H a b x)
def seq (H : Op P) (a b c : P) (n : ℕ) := (step H a b c)^[n] b
theorem covariant {H : Op P} (h : Axiom H) (u v a b c : P) (n : ℕ) :
    seq H (s H u v a) (s H u v b) (s H u v c) n = s H u v (seq H a b c n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold seq at ih ⊢
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih]
    simp only [step,((axiom_iff H).mp h).carry u v]

theorem transport (E : Q ≃ P) (H : Op P) (a b c : Q) (n : ℕ) :
    E (seq (transfer E H) a b c n) = seq H (E a) (E b) (E c) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold seq at ih ⊢
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
    simp only [step,transfer_s,ih]

theorem expand {A : Type} [Zero A] {J : Op (Option A)} (k : Law J) {e : A}
    (he : e ≠ 0) (n : ℕ) :
    seq J none (some 0) (some e) n = some (N (k.exchange (room he)).T n e) := by
  let L := k.exchange (room he)
  have center : s J (some 0) (some e) none = some (L.mid e) := by
    apply L.reciprocal (show none ≠ some (L.mid e) by simp)
      (show some (0:A) ≠ some e from fun q => he (Option.some.inj q.symm))
    rw [L.point,L.mid_spec]
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold seq at ih ⊢
    rw [Function.iterate_succ_apply',ih,step,center]
    change L.U e (some (N L.T n e)) = some (N L.T (n+1) e)
    rw [L.up,Forcing.Progression.succ (T:=L.T)]

variable {H : Op P} {a b c : P}
theorem infinite (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Function.Injective (seq H a b c) ∧ seq H a b c 1 = c ∧ ∀ n, seq H a b c n ≠ a := by
  let A := {x : P // x ≠ a}
  let _ : Zero A := ⟨⟨b,ab.symm⟩⟩
  let e : A := ⟨c,ac.symm⟩
  have ne : e ≠ 0 := fun j => bc (congrArg Subtype.val j.symm)
  let k := transfer_law (name a) ((axiom_iff H).mp h)
  let L := k.exchange (room ne)
  have f (n : ℕ) : seq H a b c n = (N L.T n e).val := by
    have r := transport (name a) H none (some (0:A)) (some e) n
    rw [expand k ne] at r
    exact r.symm
  refine ⟨fun i j t => ?_,?_,fun n => ?_⟩
  · rw [f,f] at t
    exact index_injective L.generated e (k.free e ne) (Subtype.ext t)
  · rw [f,Forcing.Progression.one L.generated]
  · rw [f];exact (N L.T n e).property

def far (H : Op P) (a b c : P) (n : ℕ) := seq H a b c (n+2)
def four (a b c d : P) := a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ a ≠ d ∧ b ≠ d ∧ c ≠ d
theorem disjoint (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (n : ℕ) :
    four a b c (far H a b c n) := by
  obtain ⟨j,u,v⟩ := infinite h ab ac bc
  refine ⟨ab,ac,bc,(v _).symm,?_,?_⟩
  · exact j.ne (show 0 ≠ n+2 by omega)
  · intro t;have q : 1=n+2 := j (u.trans t);omega

theorem farInjective (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Function.Injective (far H a b c) := by
  intro i j e
  have g : i+2 = j+2 := (infinite h ab ac bc).1 e
  omega

end
end Coordinates
#print axioms Coordinates.transfer_s
#print axioms Coordinates.transfer_law
#print axioms Coordinates.covariant
#print axioms Coordinates.transport
#print axioms Coordinates.expand
#print axioms Coordinates.infinite
#print axioms Coordinates.disjoint
#print axioms Coordinates.farInjective

namespace Correlation
open Native Coordinates Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}
-- The complete internal record of a pair up to simultaneous relabelling.
def profile (H : Op P) (a b : P) (r : {f : P → P → Prop // blind H f}) := r.val a b
theorem anonymous (H : Op P) : blind H (profile H) := by
  intro u v a b;funext r;exact r.property u v a b

def localPair (H : Op P) (a b c : P) (n : ℕ) :=
  (profile H a b,profile H c (far H a b c n))
def comparison (H : Op P) (a b c d : P) (n : ℕ) := far H a b c n = d
theorem invariant (h : Axiom H) (u v a b c d : P) :
    comparison H (s H u v a) (s H u v b) (s H u v c) (s H u v d) =
      comparison H a b c d := by
  funext n;apply propext
  unfold comparison far
  rw [covariant h]
  exact (show Function.Involutive (s H u v) from ((axiom_iff _).mp h).twice u v).injective.eq_iff
def globalPair (H : Op P) (a b c : P) (n : ℕ) := comparison H a b c (far H a b c n)

variable (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
include h ab ac bc
theorem indist (n m : ℕ) : localPair H a b c n = localPair H a b c m := by
  have l (i) : c ≠ far H a b c i := (disjoint h ab ac bc i).2.2.2.2.2
  exact Prod.ext rfl (diagonal h (of_triple ab ac bc) (anonymous H) _ _ _ _ (iff_of_false (l n) (l m)))

theorem spike (n m : ℕ) : globalPair H a b c n m ↔ m=n :=
  (farInjective h ab ac bc).eq_iff
theorem distinguishes : Function.Injective (globalPair H a b c) := by
  intro n m e
  have k : globalPair H a b c n n := rfl
  rw [e] at k
  exact (spike h ab ac bc m n).mp k
theorem genuine :
    ¬Return.solve (localPair H a b c) (globalPair H a b c) ∧
    ∀ n, four a b c (far H a b c n) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun g => (by decide : (0:ℕ) ≠ 1)
    (distinguishes h ab ac bc (g _ _ (indist h ab ac bc 0 1))),disjoint h ab ac bc⟩

theorem exactTag {I Y : Type} (f : I → ℕ) (j : Function.Injective f) (tag : I → Y) :
    Return.solve (fun i => (localPair H a b c (f i),tag i))
        (fun i => globalPair H a b c (f i)) ↔ Function.Injective tag := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨fun k i l e => j (distinguishes h ab ac bc
    (k i l (Prod.ext (indist h ab ac bc _ _) e))),?_⟩
  intro k i l e
  exact congrArg (fun t => globalPair H a b c (f t)) (k (Prod.mk.inj e).2)

theorem minimum {n : ℕ} {Y : Type} [Fintype Y] (tag : Fin n → Y)
    (k : Return.solve (fun i => (localPair H a b c i.val,tag i))
      (fun i => globalPair H a b c i.val)) : n ≤ Fintype.card Y := by
  simpa using Fintype.card_le_of_injective tag
    ((exactTag h ab ac bc Fin.val Fin.val_injective tag).mp k)

theorem attains (n : ℕ) :
    Return.solve (fun i : Fin n => (localPair H a b c i.val,i))
      (fun i => globalPair H a b c i.val) :=
  (exactTag h ab ac bc Fin.val Fin.val_injective id).mpr Function.injective_id

theorem unbounded {Y : Type} [Finite Y] (tag : ℕ → Y) :
    ¬Return.solve (fun i => (localPair H a b c i,tag i)) (globalPair H a b c) := by
  intro k
  have j : Function.Injective tag := (exactTag h ab ac bc id Function.injective_id tag).mp k
  have : Finite ℕ := Finite.of_injective tag j
  exact not_finite ℕ

theorem countable :
    Return.solve (fun i => (localPair H a b c i,i)) (globalPair H a b c) :=
  (exactTag h ab ac bc id Function.injective_id id).mpr Function.injective_id

-- Relaying further isolated invariant outputs cannot refine an equal pair of local profiles.
theorem noMessage {Y : Type} (read : ℕ → Y)
    (k : Return.solve (localPair H a b c) read) :
    ¬Return.solve read (globalPair H a b c) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
  intro j
  exact (by decide : (0:ℕ) ≠ 1)
    (distinguishes h ab ac bc (j _ _ (k _ _ (indist h ab ac bc 0 1))))

end
end Correlation
#print axioms Correlation.anonymous
#print axioms Correlation.invariant
#print axioms Correlation.indist
#print axioms Correlation.spike
#print axioms Correlation.distinguishes
#print axioms Correlation.genuine
#print axioms Correlation.exactTag
#print axioms Correlation.minimum
#print axioms Correlation.attains
#print axioms Correlation.unbounded
#print axioms Correlation.countable
#print axioms Correlation.noMessage

namespace OrbitLoss
open Native Coordinates Correlation Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}
abbrev Pairing (P : Type) := (P × P) × (P × P)
abbrev ReadOrder := Bool × Bool × Bool
def rev (i : Bool) (p : P × P) := if i then p.swap else p
def order (v : Pairing P) (t : ReadOrder) : Pairing P :=
  let x := rev t.1 v
  (rev t.2.1 x.1,rev t.2.2 x.2)
def valid (v : Pairing P) := four v.1.1 v.1.2 v.2.1 v.2.2
def hit (H : Op P) (v : Pairing P) := comparison H v.1.1 v.1.2 v.2.1 v.2.2
def spectrum (H : Op P) (v : Pairing P) (n : ℕ) := ∃ t, hit H (order v t) n
def fam (H : Op P) (a b c : P) (n : ℕ) : Pairing P := ((a,b),(c,far H a b c n))

theorem reorders (t : ReadOrder) :
    Function.Surjective (fun u : ReadOrder => (t.1 ^^ u.1,
      (if u.1 then t.2.2 else t.2.1) ^^ u.2.1,
      (if u.1 then t.2.1 else t.2.2) ^^ u.2.2)) := by
  rintro ⟨i,j,k⟩
  refine ⟨(t.1 ^^ i, (if t.1 ^^ i then t.2.2 else t.2.1) ^^ j,
    (if t.1 ^^ i then t.2.1 else t.2.2) ^^ k),?_⟩
  simp
theorem unsigned (H : Op P) (v : Pairing P) (t : ReadOrder) :
    spectrum H (order v t) = spectrum H v := by
  have law (u : ReadOrder) : order (order v t) u = order v (t.1 ^^ u.1,
      (if u.1 then t.2.2 else t.2.1) ^^ u.2.1,
      (if u.1 then t.2.1 else t.2.2) ^^ u.2.2) := by
    rcases t with ⟨i,j,k⟩;rcases u with ⟨l,m,n⟩
    cases i <;> cases j <;> cases k <;> cases l <;> cases m <;> cases n <;> rfl
  funext n;apply propext
  constructor
  · rintro ⟨u,e⟩;rw [law] at e;exact ⟨_,e⟩
  · rintro ⟨u,e⟩;obtain ⟨w,g⟩ := reorders t u
    dsimp only at g
    exact ⟨w,by rw [law,g];exact e⟩

def act (g : P → P) (v : Pairing P) : Pairing P :=
  ((g v.1.1,g v.1.2),(g v.2.1,g v.2.2))
theorem invariantJoint (h : Axiom H) (v : Pairing P) (u w : P) :
    spectrum H (act (s H u w) v) = spectrum H v := by
  have k (t : ReadOrder) : order (act (s H u w) v) t = act (s H u w) (order v t) := by
    rcases t with ⟨i,j,l⟩;cases i <;> cases j <;> cases l <;> rfl
  funext n;apply propext
  simp only [spectrum,k]
  simp only [hit,act,invariant h]
theorem permute {v : Pairing P} (f : valid v) (t : ReadOrder) : valid (order v t) := by
  rcases v with ⟨⟨i,j⟩,⟨l,m⟩⟩
  rcases t with ⟨x,y,z⟩
  cases x <;> cases y <;> cases z <;> simp [valid,order,rev,four] at f ⊢ <;> grind
theorem one (h : Axiom H) {v : Pairing P} (f : valid v) {i j}
    (a : hit H v i) (b : hit H v j) : i=j :=
  farInjective h f.1 f.2.1 f.2.2.1 (a.trans b.symm)
theorem contains (H : Op P) (a b c : P) (n : ℕ) : spectrum H (fam H a b c n) n :=
  ⟨(false,false,false),rfl⟩

variable (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
include h ab ac bc
-- Each distinct pooled response is compatible with at most eight members of the family.
theorem atMostEight {I : Type} (f : I → ℕ) (j : Function.Injective f) {z : ℕ}
    (k : ∀ i, spectrum H (fam H a b c (f i)) = spectrum H (fam H a b c z)) :
    ∃ r : I → ReadOrder, Function.Injective r := by
  have l (i : I) := contains H a b c (f i)
  have e (i : I) : spectrum H (fam H a b c z) (f i) := by rw [← k i];exact l i
  unfold spectrum at e
  choose r m using e
  refine ⟨r,fun x y t => j ?_⟩
  have q := m x;rw [t] at q
  have v : valid (fam H a b c z) := disjoint h ab ac bc z
  exact one h (permute v _) q (m y)
theorem lower {I Y : Type} [Fintype I] [Fintype Y] (f : I → ℕ) (j : Function.Injective f)
    (tag : I → Y) (k : Return.solve (fun i => (localPair H a b c (f i),tag i))
      (fun i => spectrum H (fam H a b c (f i)))) : Fintype.card I ≤ 8 * Fintype.card Y := by
  classical
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
  let S := Set.range tag
  have get (y : S) := Classical.choose_spec y.property
  let rep (y : S) := Classical.choose y.property
  let img (i : I) : S := ⟨tag i,i,rfl⟩
  have e (i : I) : spectrum H (fam H a b c (f (rep (img i)))) (f i) := by
    have a1 : tag (rep (img i)) = tag i := get (img i)
    rw [k _ i (Prod.ext (indist h ab ac bc _ _) a1)]
    exact contains _ _ _ _ _
  unfold spectrum at e
  choose r m using e
  have bnd : Function.Injective (fun i => (r i,tag i)) := by
    intro x y v;obtain ⟨u,w⟩ := Prod.mk.inj v
    have g : img x=img y := Subtype.ext w
    have q := m x;rw [u,g] at q
    have p : valid (fam H a b c (f (rep (img y)))) := disjoint h ab ac bc _
    exact j (one h (permute p _) q (m y))
  have v := Fintype.card_le_of_injective _ bnd
  simpa [ReadOrder,Fintype.card_prod] using v
theorem noFinite {Y : Type} [Fintype Y] (tag : ℕ → Y) :
    ¬Return.solve (fun i => (localPair H a b c i,tag i))
      (fun i => spectrum H (fam H a b c i)) := by
  intro k
  let n := 8 * Fintype.card Y + 1
  have f : Return.solve (fun i : Fin n => (localPair H a b c i.val,tag i.val))
      (fun i => spectrum H (fam H a b c i.val)) := by
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
    exact fun i j => k i.val j.val
  have m := lower h ab ac bc Fin.val Fin.val_injective _ f
  rw [Fintype.card_fin] at m;unfold n at m;omega
end
end OrbitLoss
#print axioms OrbitLoss.reorders
#print axioms OrbitLoss.unsigned
#print axioms OrbitLoss.invariantJoint
#print axioms OrbitLoss.permute
#print axioms OrbitLoss.one
#print axioms OrbitLoss.contains
#print axioms OrbitLoss.atMostEight
#print axioms OrbitLoss.lower
#print axioms OrbitLoss.noFinite

namespace Anchors
open Native Coordinates Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}
def generated (H : Op P) (a b x : P) := ∃ t, Seed.eval H a b t = x
theorem hull (h : Axiom H) (ab : a ≠ b) (x : P) :
    generated H a b x ↔ x=a ∨ x=b := by
  constructor
  · rintro ⟨t,rfl⟩;exact Seed.closed h ab t
  · rintro (rfl|rfl)
    · exact ⟨.left,rfl⟩
    · exact ⟨.right,rfl⟩
theorem still (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    {x y z} (u : generated H a b x) (v : generated H a b y) (w : generated H a b z) :
    s H x y z = z :=
  Seed.onlyPair h ab c ac bc _ _ _ ((hull h ab x).mp u)
    ((hull h ab y).mp v) ((hull h ab z).mp w)
theorem separation (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (n : ℕ) (x : P) (k : generated H a b x) : ¬generated H c (far H a b c n) x := by
  obtain ⟨_,_,_,ad,bd,cd⟩ := disjoint h ab ac bc n
  rw [hull h cd]
  rcases (hull h ab x).mp k with rfl|rfl
  · exact not_or.mpr ⟨ac,ad⟩
  · exact not_or.mpr ⟨bc,bd⟩
-- Giving permission to reference the other pair is exactly what changes the generated set.
theorem singleton (H : Op P) (a : P) (x : P) : generated H a a x ↔ x=a := by
  have e (t) : Seed.eval H a a t = a := by
    induction t with
    | left | right => rfl
    | act _ _ _ i j k => simp [Seed.eval,i,j,k]
  constructor
  · rintro ⟨t,rfl⟩;exact e t
  · rintro rfl;exact ⟨.left,rfl⟩
end
end Anchors
#print axioms Anchors.hull
#print axioms Anchors.still
#print axioms Anchors.separation
#print axioms Anchors.singleton

namespace FrameTest
open Native Obelisk.One Domino Incidence Interleave
noncomputable section

-- Simultaneous disjoint and exhaustive WHOLE cells for the marked two-generator sector.
def partitions (P Q : Domain) := ∀ z i : ℤ, P i ↔ ¬Q (-1-2*z-i)
theorem unique (P Q : Domain) (l : P 0) (r : Q 0) :
    partitions P Q ↔ P = evenCells ∧ Q = evenCells := by
  constructor
  · intro p
    have m (i : ℤ) (e : i%2 ≠ 0) : ¬Q i := by
      have k := (p ((-1-i)/2) 0).mp l
      rwa [show -1-2*((-1-i)/2)-0=i by omega] at k
    have E : P = evenCells := by
      funext i;apply propext
      constructor
      · intro g;unfold evenCells;by_contra j
        have k := (p ((-1-i)/2) i).mp g
        rw [show -1-2*((-1-i)/2)-i=0 by omega] at k
        exact k r
      · intro g;unfold evenCells at g
        exact (p 0 i).mpr (m _ (by omega))
    refine ⟨E,?_⟩
    funext i;apply propext
    constructor
    · intro g;unfold evenCells;by_contra j;exact m i j g
    · intro j;unfold evenCells at j
      have k := p 0 (-1-i)
      rw [E,show -1-2*0-(-1-i)=i by omega] at k
      by_contra u
      have t := k.mpr u;unfold evenCells at t;omega
  · rintro ⟨rfl,rfl⟩;exact Interleave.rival.2.2.1

-- No shared origins or labels are needed for this interleave when A and B are supplied.
def parity (x y : Site) := x.1%2=y.1%2
theorem switch (b : Bool) (x y : Site) : parity (pair b x) y ↔
    if b then parity x y else ¬parity x y := by
  rcases x with ⟨i,c⟩
  cases b <;> cases c <;> simp [parity,pair] <;> omega
theorem reach (x : Site) (D : Site → Prop) (h : D x)
    (k : ∀ b y, D y → D (pair b y)) : ∀ y, D y := by
  have j := (Defect.closed (P:=fun i => D (i+x.1,false))
    (by simpa using (show D (x.1,false) from by
      rcases x with ⟨i,c⟩;cases c;exact h;exact k true _ h))).mp
  have t : ∀ i : ℤ, D (i+x.1,false) := by
    apply j
    rintro ⟨i,c⟩ e b
    change D (i+x.1,false) at e
    cases b
    · cases c
      · have s := k true _ (k false _ e)
        simpa [pair,sub_add_eq_add_sub] using s
      · have s := k false _ (k true _ e)
        simpa [pair,add_right_comm i 1 x.1] using s
    · exact e
  rintro ⟨i,c⟩
  have g := t (i-x.1);rw [sub_add_cancel] at g
  cases c;exact g;exact k true _ g
theorem intrinsic (f : Site → Site) (h : ∀ b x, f (pair b x) = pair b (f x)) (x y : Site) :
    parity (f x) (f y) ↔ parity x y := by
  refine reach y (fun z => parity (f z) (f y) ↔ parity z y) (by simp [parity]) ?_ x
  intro b z p;rw [h,switch,switch,p]

theorem actualExclusion (x : Site) (D : Site → Site → Prop)
    {H : Op Site} (h : Axiom H) (m : Room Site) (d : support H D) (a : distinct D) :
    Gate.internal (D leftRoot) ∧ exclusive D ∧
    (∀ x y, D x y ↔ x=y) ∧ D x ≠ parity x := by
  have t := atom h m d a
  refine ⟨⟨d.1 _,fun y e => ?_⟩,separate h m d a,t,?_⟩
  · rw [← (t _ _).mp e];exact Gate.Walk.start (d.1 _)
  · intro g
    have u : D x (pair true x) := by rw [g];exact (switch true x x).mpr (by simp [parity])
    exact perfect _ _ ((t _ _).mp u).symm
end
end FrameTest
#print axioms FrameTest.unique
#print axioms FrameTest.switch
#print axioms FrameTest.reach
#print axioms FrameTest.intrinsic
#print axioms FrameTest.actualExclusion

namespace TripleLoss
open RationalPorts Obelisk.One Coordinates Correlation
noncomputable section
def dilate (t : ℚ) (e : t ≠ 0) : Pt ≃ Pt :=
  ⟨Option.map (fun x => x/t),Option.map (fun x => x*t),
   by rintro (_|x) <;> simp [e],by rintro (_|x) <;> simp [e]⟩
def weight (t : ℚ) : Pt → ℚ
  | none => t
  | some _ => 1
theorem dilation (t : ℚ) (e : t ≠ 0) : good (dilate t e) := by
  have d (x y : Pt) : det (dilate t e x) (dilate t e y) * t =
      det x y * weight t x * weight t y := by
    cases x <;> cases y <;> simp [det,weight,dilate]; field_simp
  have k (x : Pt) : weight t x ≠ 0 := by cases x <;> simp [weight,e]
  intro a b x y
  have h : form (dilate t e a) (dilate t e b) (dilate t e x) (dilate t e y) * (t*t) =
      form a b x y * (weight t a * weight t b * weight t x * weight t y) := by
    generalize f : dilate t e = q at d ⊢
    calc
      _ = (det (q a) (q x)*t)*(det (q b) (q y)*t) +
          (det (q a) (q y)*t)*(det (q b) (q x)*t) := by unfold form;ring
      _ = _ := by simp only [d,form];ring
  have l := congrArg (fun x : ℚ => x=0) h
  simpa only [mul_eq_zero,e,k,or_false] using l.to_iff
theorem normalize {a b c : Pt} (u : a ≠ b) (v : a ≠ c) (w : b ≠ c) :
    ∃ g : Pt ≃ Pt, good g ∧ g a=none ∧ g b=some 0 ∧ g c=some 1 := by
  obtain ⟨g,k,i,j⟩ := normal u
  cases x : g c with
  | none => exact (v (g.injective (i.trans x.symm))).elim
  | some t =>
    have e : t ≠ 0 := by intro eq;subst t;exact w (g.injective (j.trans x.symm))
    exact ⟨g.trans (dilate t e),compose k (dilation t e),by simp [dilate,i],
      by simp [dilate,j],by simp [dilate,x,e]⟩

def homogeneous (r : Pt → Pt → Pt → Prop) :=
  ∀ g : Pt ≃ Pt, (∀ x y z, g (s op x y z) = s op (g x) (g y) (g z)) →
    ∀ a b c, r (g a) (g b) (g c) = r a b c
def allThree (a b c : Pt) (r : {f // homogeneous f}) := r.val a b c
theorem fewer {a b c : Pt} (u : a ≠ b) (v : a ≠ c) (w : b ≠ c) :
    allThree a b c = allThree none (some 0) (some 1) := by
  obtain ⟨g,k,i,j,l⟩ := normalize u v w
  funext f
  have t := f.property g (natural k) a b c
  rw [i,j,l] at t;exact t.symm
def deck (a b c d : Pt) :=
  (allThree a b c,allThree a b d,allThree a c d,allThree b c d)
def hand (n : ℕ) := deck none (some 0) (some 1) (far op none (some 0) (some 1) n)
def answer (n : ℕ) := globalPair op none (some 0) (some 1) n
theorem pre : (none : Pt) ≠ some 0 ∧ (none : Pt) ≠ some 1 ∧ (some 0 : Pt) ≠ some 1 := by simp
theorem flat (i j : ℕ) : hand i=hand j := by
  obtain ⟨l,r,b⟩ := pre
  have f (n : ℕ) : hand n = deck none (some 0) (some 1) (far op none (some 0) (some 1) 0) := by
    have a := Coordinates.disjoint sentence l r b n
    have c := Coordinates.disjoint sentence l r b 0
    unfold hand deck
    rw [fewer l a.2.2.2.1 a.2.2.2.2.1,fewer r a.2.2.2.1 a.2.2.2.2.2,
      fewer b a.2.2.2.2.1 a.2.2.2.2.2,fewer l c.2.2.2.1 c.2.2.2.2.1,
      fewer r c.2.2.2.1 c.2.2.2.2.2,fewer b c.2.2.2.2.1 c.2.2.2.2.2]
  exact (f i).trans (f j).symm
theorem relational {e : Pt ≃ Pt} (k : ∀ a b x, e (s op a b x) = s op (e a) (e b) (e x))
    (a b c d : Pt) : comparison op (e a) (e b) (e c) (e d) = comparison op a b c d := by
  have f (n : ℕ) : seq op (e a) (e b) (e c) n = e (seq op a b c n) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      unfold seq at ih ⊢
      rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih]
      simp only [step,k]
  funext n;apply propext
  unfold comparison far;rw [f,e.injective.eq_iff]
theorem complete : Function.Injective answer :=
  distinguishes sentence pre.1 pre.2.1 pre.2.2
theorem obstruction : Axiom op ∧ (∀ i j, hand i = hand j) ∧
    Function.Injective answer ∧ ¬Return.solve hand answer := by
  refine ⟨sentence,flat,complete,?_⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun g => (by decide : (0:ℕ) ≠ 1) (complete (g _ _ (flat 0 1)))
theorem repair {I Y : Type} (f : I → ℕ) (j : Function.Injective f) (tag : I → Y) :
    Return.solve (fun i => (hand (f i),tag i)) (answer ∘ f) ↔ Function.Injective tag := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun g i k e => j (complete (g i k (Prod.ext (flat _ _) e))),
    fun g _ _ e => congrArg _ (g (Prod.mk.inj e).2)⟩
end
end TripleLoss
#print axioms TripleLoss.dilation
#print axioms TripleLoss.normalize
#print axioms TripleLoss.fewer
#print axioms TripleLoss.pre
#print axioms TripleLoss.flat
#print axioms TripleLoss.relational
#print axioms TripleLoss.complete
#print axioms TripleLoss.obstruction
#print axioms TripleLoss.repair

namespace Concrete
open RationalPorts Obelisk.One Native Domino Gate FrameTest
noncomputable section
def idx (x : Site) : ℤ := if x.2 then 3-4*x.1 else 4*x.1+1
def embed (x : Site) : Pt := some (idx x : ℚ)
def centre (b : Bool) : ℚ := if b then 2 else 4
theorem faithful : Function.Injective embed := by
  rintro ⟨i,c⟩ ⟨j,d⟩ e
  have h := Option.some.inj e
  have k : idx (i,c) = idx (j,d) := Int.cast_injective (α:=ℚ) h
  cases c <;> cases d <;> simp [idx] at k ⊢ <;> omega
theorem matching (b : Bool) (x : Site) :
    s op none (some (centre b)) (embed x) = embed (pair b x) := by
  rcases x with ⟨i,c⟩
  unfold embed;rw [affine];apply congrArg some
  cases b <;> cases c <;> simp [idx,centre,pair] <;> ring
theorem action : Axiom op ∧ Function.Injective embed ∧
    (∀ b x, s op none (some (centre b)) (embed x) = embed (pair b x)) ∧
    (∀ b, Function.Involutive (pair b) ∧ ∀ x, pair b x ≠ x) :=
  ⟨sentence,faithful,matching,fun b => ⟨Domino.inv b,perfect b⟩⟩
theorem roomPt : Room Pt := of_triple TripleLoss.pre.1 TripleLoss.pre.2.1 TripleLoss.pre.2.2

-- D is selected in the raw language. Two particular matchings are then used to compare.
def view (D : Pt → Pt → Prop) (g : Site → Site) (u : Site) :=
  D (embed (g leftRoot)) (embed (g u))
def record (D : Pt → Pt → Prop) (z : ℤ) := joint (view D id) (view D (mirror z)) z
def single (x : Site) := leftRoot = x
theorem singleInternal : internal single :=
  ⟨rfl,fun x e => by change leftRoot=x at e;rw [← e];exact Walk.start rfl⟩
theorem singleApart : apart single single := by
  apply (exclusion singleInternal singleInternal).mpr
  have h : Gate.separate single := fun e => perfect false leftRoot (Eq.symm e)
  exact ⟨h,h⟩
variable {D : Pt → Pt → Prop}
theorem restrict (h : support op D) (t : distinct D) (g : Site → Site) (k : Function.Injective g) :
    view D g = single := by
  funext x;apply propext
  rw [view,atom sentence roomPt h t,faithful.eq_iff,k.eq_iff];rfl
theorem reduction (h : support op D) (t : distinct D) :
    record D = joint single single := by
  funext z;unfold record
  rw [restrict h t id Function.injective_id,restrict h t _ (Domino.refl z).injective]
theorem forced (h : support op D) (t : distinct D) :
    exclusive D ∧ internal (view D id) ∧ (∀ z, internal (view D (mirror z))) ∧
    (∀ z w, 0 < z → 0 < w → record D z = record D w) ∧
    record D 0 ≠ record D 1 ∧ ¬Factor.descends (record D) (Factor.shift (-1)) ∧
    (∀ (Y : Type) [Finite Y] (tag : ℤ → Y), ¬Return.solve (fun z => (record D z,tag z)) id) := by
  rw [reduction h t,restrict h t id Function.injective_id]
  have r := collapse singleInternal singleInternal singleApart
  refine ⟨Native.separate sentence roomPt h t,singleInternal,?_,r.1,r.2.1,r.2.2,
    fun _ _ tag => Gate.noFinite singleInternal singleInternal singleApart tag⟩
  intro z;rw [restrict h t _ (Domino.refl z).injective];exact singleInternal

theorem full : Return.solve (record (fun _ _ => True)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro z w e
  have j : record (fun _ _ => True) z false true (mirror z leftRoot) leftRoot none :=
    ⟨trivial,trivial,rfl⟩
  rw [e] at j
  have k : mirror z leftRoot = mirror w leftRoot := j.2.2
  have v := congrArg Prod.fst k
  simp only [mirror] at v;change z=w;omega
theorem exactLaw (h : support op D) :
    Return.solve (record D) id ↔ ∀ a b, D a b := by
  constructor
  · intro k
    rcases dichotomy sentence roomPt h with l|l
    · have t : distinct D := by
        refine ⟨none,some 0,fun e => ?_⟩
        have p := h.1 none;rw [e] at p
        exact TripleLoss.pre.1 ((l _ _).mp p).symm
      have j := (forced h t).2.2.2.1 1 2 (by omega) (by omega)
      rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
      exact ((by decide : (1:ℤ) ≠ 2) (k _ _ j)).elim
    · exact l
  · intro g
    have q : D = fun _ _ => True := funext fun x => funext fun y => propext (iff_true_intro (g x y))
    rw [q];exact full
theorem inhabited : support op Eq ∧ distinct (P:=Pt) Eq := by
  refine ⟨⟨fun _ => rfl,?_⟩,none,some 0,?_⟩
  · intro u v x y
    exact propext ((show Function.Involutive (s op u v) from
      ((axiom_iff _).mp sentence).twice u v).injective.eq_iff)
  · intro k;exact TripleLoss.pre.1 (Eq.mp (congrFun k (some 0)).symm rfl)
theorem forbidden (h : support op D) :
    ¬∀ x y, D (embed x) (embed y) ↔ parity x y := by
  intro p
  apply cellBan (z:=embed (pair false leftRoot)) sentence roomPt h (faithful.ne (Ne.symm (perfect true leftRoot)))
    ((p _ _).mpr (by simp [parity,leftRoot,pair]))
  rw [p];simp [parity,leftRoot,pair]
theorem stepQ (p x : ℚ) (j : p ≠ 0) :
    Coordinates.step op none (some 0) (some p) (some x) = some (x+p) := by
  unfold Coordinates.step
  rw [midpoint p j,affine,affine]
  congr 1;ring
theorem digits (p : ℚ) (j : p ≠ 0) (n : ℕ) :
    Coordinates.seq op none (some 0) (some p) n = some (n*p) := by
  induction n with
  | zero => simp [Coordinates.seq]
  | succ n ih =>
    unfold Coordinates.seq at *
    rw [Function.iterate_succ_apply',ih,stepQ p _ j]
    simp [add_mul]
end
end Concrete
#print axioms Concrete.faithful
#print axioms Concrete.matching
#print axioms Concrete.action
#print axioms Concrete.roomPt
#print axioms Concrete.singleInternal
#print axioms Concrete.singleApart
#print axioms Concrete.restrict
#print axioms Concrete.reduction
#print axioms Concrete.forced
#print axioms Concrete.full
#print axioms Concrete.exactLaw
#print axioms Concrete.inhabited
#print axioms Concrete.forbidden
#print axioms Concrete.stepQ
#print axioms Concrete.digits

namespace FourPorts
open RationalPorts Obelisk.One Coordinates TripleLoss OrbitLoss Correlation
noncomputable section

def ratio (a b c d : Pt) (k : ℚ) :=
  det a c * det b d = k * (det a d * det b c)
theorem shift (t : ℚ) (a b c d : Pt) (k : ℚ) :
    ratio (tr t a) (tr t b) (tr t c) (tr t d) k ↔ ratio a b c d k := by
  have eq (x y : Pt) : det (tr t x) (tr t y) = det x y := by
    cases x <;> cases y <;> simp [tr,det]
  simp only [ratio,eq]
theorem invert (a b c d : Pt) (k : ℚ) :
    ratio (inversion a) (inversion b) (inversion c) (inversion d) k ↔ ratio a b c d k := by
  have E (x y z w : Pt) :
      det (inversion x) (inversion z) * det (inversion y) (inversion w) *
      (scale x * scale y * scale z * scale w) = det x z * det y w := by
    calc
      _ = (det (inversion x) (inversion z) * (scale x * scale z)) *
          (det (inversion y) (inversion w) * (scale y * scale w)) := by ring
      _ = _ := by rw [flipDet,flipDet,neg_mul_neg]
  have e := E a b d c
  rw [show scale a * scale b * scale d * scale c =
      scale a * scale b * scale c * scale d by ring] at e
  have h : scale a * scale b * scale c * scale d ≠ 0 := by simp [nz]
  unfold ratio
  rw [← mul_left_inj' h,E,mul_assoc k,e]

theorem fromPole {b c d : Pt} (u : (none : Pt) ≠ b) (v : none ≠ c) (w : b ≠ c)
    (n : ℕ) (l : comparison op none b c d n) : ratio none b c d (n+2 : ℚ) := by
  obtain _|b := b
  · exact (u rfl).elim
  obtain _|c := c
  · exact (v rfl).elim
  have g : c-b ≠ 0 := sub_ne_zero.mpr (fun e => w (congrArg some e.symm))
  rw [← relational (natural (translated b))] at l
  apply (shift b _ _ _ _ _).mp
  simp only [tr,Equiv.coe_fn_mk,Option.map_none,Option.map_some,sub_self] at l ⊢
  unfold comparison far at l
  rw [Concrete.digits _ g] at l
  rw [← l]
  simp [ratio,det];ring
theorem fromTest {a b c d : Pt} (u : a ≠ b) (v : a ≠ c) (w : b ≠ c)
    (n : ℕ) (l : comparison op a b c d n) : ratio a b c d (n+2 : ℚ) := by
  cases a with
  | none => exact fromPole u v w n l
  | some a =>
    let f := (tr a).trans inversion
    have i : f (some a) = none := by simp [f,tr,inversion,RationalPorts.flip]
    have x := f.injective.ne u
    have y := f.injective.ne v
    rw [i] at x y
    rw [← relational (natural (compose (translated a) inverted))] at l
    change comparison op (f (some a)) (f b) (f c) (f d) n at l
    rw [i] at l
    have t := fromPole x y (f.injective.ne w) n l
    rw [← i] at t
    exact (shift a _ _ _ _ _).mp ((invert _ _ _ _ _).mp t)

def sample4 (q : ℚ) : Pairing Pt := ((none,some 0),(some 1,some q))
theorem options (q k : ℚ) (t : ReadOrder) (l :
    ratio (order (sample4 q) t).1.1 (order (sample4 q) t).1.2
    (order (sample4 q) t).2.1 (order (sample4 q) t).2.2 k) :
    q=k ∨ k*q=1 := by
  rcases t with ⟨a,b,c⟩
  cases a <;> cases b <;> cases c <;>
    simp [sample4,order,rev,ratio,det] at l <;> first | left;linarith | right;linarith
def response (n : ℕ) := spectrum op (fam op none (some 0) (some 1) n)
theorem spike8 (n k : ℕ) : response n k ↔ k = n := by
  constructor
  · rintro ⟨t,j⟩
    have hv : valid (fam op none (some 0) (some 1) n) :=
      Coordinates.disjoint sentence pre.1 pre.2.1 pre.2.2 n
    have v := permute hv t
    have u := fromTest v.1 v.2.1 v.2.2.1 k j
    have e : fam op none (some 0) (some 1) n = sample4 (n+2 : ℚ) := by
      simp [fam,sample4,far,Concrete.digits _ one_ne_zero]
    rw [e] at u
    rcases options _ _ _ u with eq|eq
    · exact_mod_cast (add_right_cancel eq).symm
    · have a : (0:ℚ) ≤ n := by exact_mod_cast Nat.zero_le n
      have b : (0:ℚ) ≤ k := by exact_mod_cast Nat.zero_le k
      nlinarith [mul_nonneg b a]
  · rintro rfl;exact contains _ _ _ _ _
theorem separates : Function.Injective response := by
  intro n m e
  have u := (spike8 n n).mpr rfl
  rw [e] at u
  exact (spike8 m n).mp u
theorem exactCost {I Y : Type} (f : I → ℕ) (j : Function.Injective f) (tag : I → Y) :
    Return.solve (fun i => (hand (f i),tag i)) (response ∘ f) ↔ Function.Injective tag := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun g i k e => j (separates (g i k (Prod.ext (flat _ _) e))),
    fun g _ _ e => congrArg _ (g (Prod.mk.inj e).2)⟩
end
end FourPorts
#print axioms FourPorts.shift
#print axioms FourPorts.invert
#print axioms FourPorts.fromPole
#print axioms FourPorts.fromTest
#print axioms FourPorts.options
#print axioms FourPorts.spike8
#print axioms FourPorts.separates
#print axioms FourPorts.exactCost

namespace Capacity
open Obelisk.One
noncomputable section
variable {P Y Z : Type} {H : Op P}

-- Every finite collection of ports can be avoided.
theorem fresh (j : ℕ → P) (k : Function.Injective j) {F : Set P} (u : F.Finite) :
    ∃ x, x ∉ F := by
  by_contra! g
  let f := fun n => (⟨j n,g (j n)⟩ : F)
  have i : Function.Injective f := fun _ _ t => k (congrArg Subtype.val t)
  have := u.to_subtype
  have : Finite ℕ := Finite.of_injective f i
  exact not_finite ℕ
theorem smallSupport (h : Axiom H) (j : ℕ → P) (k : Function.Injective j)
    (f : P → P) (i : Function.Injective f)
    (pres : ∀ a b x, f (s H a b x) = s H (f a) (f b) (f x))
    {F : Set P} (u : F.Finite) (same : ∀ x, x ∉ F → f x = x) (y : P) : f y = y := by
  have L := (axiom_iff H).mp h
  obtain ⟨o,oF⟩ := fresh j k (u.insert y)
  have oy : o ≠ y := fun t => oF (Or.inl t)
  have O := same o (fun t => oF (Or.inr t))
  have m : Function.Involutive (s H o y) := L.twice o y
  obtain ⟨x,xF⟩ := fresh j k ((u.union (u.preimage m.injective.injOn)).insert o)
  have xo : x ≠ o := fun t => xF (Or.inl t)
  have X := same x (fun t => xF (Or.inr (Or.inl t)))
  have M := same (s H o y x) (fun t => xF (Or.inr (Or.inr t)))
  rw [pres,O,X] at M
  have ofy : o ≠ f y := by rw [← O];exact i.ne oy
  have g : s H o (f y) (s H o y x) = x := by rw [← M,L.twice]
  exact ((L.contact ofy oy (.inl rfl) (.inl rfl) x).mp g).resolve_right xo

structure Edge (P : Type) where
  a : P
  b : P
  ne : a ≠ b
def ends (p : Edge P) : Set P := {p.a,p.b}
def act (H : Op P) (p : Edge P) := s H p.a p.b
def apart (p q : Edge P) := q.a ∉ ends p ∧ q.b ∉ ends p
def answer (H : Op P) (p q : Edge P) := act H p q.a = q.b
def keeps (r : Edge P → Y) := ∀ p q, r p = r q → ends p = ends q

theorem apartFlip {p q : Edge P} (e : apart p q) : apart q p := by
  simp only [apart,ends,Set.mem_insert_iff,Set.mem_singleton_iff,not_or] at e ⊢
  exact ⟨⟨Ne.symm e.1.1,Ne.symm e.2.1⟩,Ne.symm e.1.2,Ne.symm e.2.2⟩

theorem reciprocal (h : Axiom H) (m : Room P) (p q : Edge P) :
    answer H p q ↔ answer H q p := by
  let L := ((axiom_iff H).mp h).exchange m
  exact ⟨L.reciprocal p.ne q.ne,L.reciprocal q.ne p.ne⟩

theorem faithful (h : Axiom H) (m : Room P) (p q : Edge P) :
    act H p = act H q ↔ ends p = ends q := by
  have L := (axiom_iff H).mp h
  constructor
  · intro u
    ext x
    change x=p.a ∨ x=p.b ↔ x=q.a ∨ x=q.b
    rw [← L.fixed m _ _ p.ne,← L.fixed m _ _ q.ne]
    unfold act at u;rw [u]
  · intro u
    have a : p.a ∈ ends q := u ▸ (show p.a ∈ ends p from Or.inl rfl)
    have b : p.b ∈ ends q := u ▸ (show p.b ∈ ends p from Or.inr rfl)
    funext x;unfold act
    rcases a with a|a <;> rcases b with b|b
    · exact (p.ne (a.trans b.symm)).elim
    · rw [a,b]
    · rw [a,b,L.sym]
    · exact (p.ne (a.trans b.symm)).elim

-- One and the same fresh partner distinguishes the two inputs.
theorem witness (h : Axiom H) (m : Room P) (p q : Edge P)
    (u : ends p ≠ ends q) {F : Set P} (v : F.Finite) :
    ∃ r, apart p r ∧ apart q r ∧ r.a ∉ F ∧ r.b ∉ F ∧ answer H p r ∧ ¬answer H q r := by
  have L := (axiom_iff H).mp h
  obtain ⟨c,ac,bc⟩ := m p.a p.b p.ne
  have j := (Coordinates.infinite h p.ne ac bc).1
  have A : Function.Involutive (act H p) := L.twice _ _
  have B : Function.Involutive (act H q) := L.twice _ _
  let E := F ∪ (ends p ∪ ends q)
  have fin (x : Edge P) : (ends x).Finite :=
    (Set.finite_singleton x.b).insert x.a
  have e : E.Finite := v.union ((fin p).union (fin q))
  by_contra bad
  apply u;apply (faithful h m p q).mp
  have g (x : P) (t : x ∉ E ∪ (act H p ⁻¹' E)) : act H q (act H p x) = x := by
    have l : x ∉ E := fun k => t (Or.inl k)
    have r : act H p x ∉ E := fun k => t (Or.inr k)
    have a : x ∉ ends p := fun k => l (Or.inr (Or.inl k))
    have b : x ≠ act H p x := fun eq => a ((L.fixed m _ _ p.ne x).mp eq.symm)
    have m' : answer H q ⟨x,act H p x,b⟩ := by
      by_contra z
      exact bad ⟨⟨x,act H p x,b⟩,
        ⟨a,fun k => r (Or.inr (Or.inl k))⟩,
        ⟨fun k => l (Or.inr (Or.inr k)),fun k => r (Or.inr (Or.inr k))⟩,
        fun k => l (Or.inl k),fun k => r (Or.inl k),rfl,z⟩
    change act H q x = act H p x at m'
    rw [← m',B]
  have pres (a b x) : act H q (act H p (s H a b x)) =
      s H (act H q (act H p a)) (act H q (act H p b)) (act H q (act H p x)) := by
    unfold act;rw [L.carry p.a p.b,L.carry q.a q.b]
  funext x
  have d := smallSupport h _ j (act H q ∘ act H p) (B.injective.comp A.injective)
    pres (e.union (e.preimage A.injective.injOn)) g x
  exact B.injective (d.trans (B x).symm)

abbrev Input (P : Type) := {z : Edge P × Edge P // apart z.1 z.2}
def input {p q : Edge P} (k : apart p q) : Input P := ⟨(p,q),k⟩
def message (r : Edge P → Y) (t : Edge P → Z) (x : Input P) := (r x.val.1,t x.val.2)
def bit (H : Op P) (x : Input P) := answer H x.val.1 x.val.2
theorem exact (h : Axiom H) (m : Room P) (r : Edge P → Y) (t : Edge P → Z) :
    Return.solve (message r t) (bit H) ↔ keeps r ∧ keeps t := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f
    constructor
    · intro p q e;by_contra bad
      obtain ⟨u,l,g,_,_,a,b⟩ := witness h m p q bad Set.finite_empty
      have v : answer H p u = answer H q u := f (input l) (input g) (Prod.ext e rfl)
      exact b (v ▸ a)
    · intro p q e;by_contra bad
      obtain ⟨u,l,g,_,_,a,b⟩ := witness h m p q bad Set.finite_empty
      have v : answer H u p = answer H u q :=
        f (input (apartFlip l)) (input (apartFlip g)) (Prod.ext rfl e)
      rw [reciprocal h m u p,reciprocal h m u q] at v
      exact b (v ▸ a)
  · rintro ⟨l,g⟩ ⟨⟨p,q⟩,_⟩ ⟨⟨u,v⟩,_⟩ e
    have a := (faithful h m p u).mpr (l _ _ (Prod.mk.inj e).1)
    have b := (faithful h m q v).mpr (g _ _ (Prod.mk.inj e).2)
    change answer H p q = answer H u v
    apply propext
    calc
      answer H p q ↔ answer H u q := by unfold answer;rw [a]
      _ ↔ answer H q u := reciprocal h m _ _
      _ ↔ answer H v u := by unfold answer;rw [b]
      _ ↔ answer H u v := reciprocal h m _ _
theorem attain (h : Axiom H) (m : Room P) : Return.solve (message ends ends) (bit H) :=
  (exact h m _ _).mpr ⟨fun _ _ e => e,fun _ _ e => e⟩
theorem least (h : Axiom H) (m : Room P) (r : Edge P → Y) (t : Edge P → Z) :
    Return.solve (message r t) (bit H) ↔ Return.solve r ends ∧ Return.solve t ends := by
  rw [exact h m,Return.solve,Return.solve,Obelisk.recovery_iff_constant_on_fibres,
    Obelisk.recovery_iff_constant_on_fibres]
  rfl
end
end Capacity
#print axioms Capacity.fresh
#print axioms Capacity.smallSupport
#print axioms Capacity.apartFlip
#print axioms Capacity.reciprocal
#print axioms Capacity.faithful
#print axioms Capacity.witness
#print axioms Capacity.exact
#print axioms Capacity.attain
#print axioms Capacity.least

namespace OneBit
open RationalPorts Obelisk.One Capacity
noncomputable section

def left (i : ℕ) : Edge Pt := ⟨none,some (2*i),by simp⟩
def right (j : ℕ) : Edge Pt := ⟨some (-1),some (4*j+1),by
  intro e;have l := Option.some.inj e
  have g : (0:ℚ) ≤ j := by exact_mod_cast Nat.zero_le j
  linarith⟩
theorem allowed (i j : ℕ) : apart (left i) (right j) := by
  simp [apart,ends,left,right]
  have g : (0:ℚ) ≤ i := by exact_mod_cast Nat.zero_le i
  constructor
  · linarith
  · intro e
    have v : 4*j+1=2*i := by exact_mod_cast e
    omega
def query (i j : ℕ) := input (allowed i j)
theorem identifies (i j : ℕ) : bit op (query i j) ↔ i=j := by
  change s op none (some (2*i)) (some (-1)) = some (4*(j:ℚ)+1) ↔ i=j
  rw [affine,Option.some.injEq]
  constructor
  · intro k
    have e : (i:ℚ)=j := by linarith
    exact_mod_cast e
  · rintro rfl;ring
def read {I Y Z : Type} (r : I → Y) (s : I → Z) (x : I × I) := (r x.1,s x.2)
def target {I : Type} (f : I → ℕ) (x : I × I) := bit op (query (f x.1) (f x.2))
theorem price {I Y Z : Type} {f : I → ℕ} (j : Function.Injective f)
    (r : I → Y) (s : I → Z) :
    Return.solve (read r s) (target f) ↔ Function.Injective r ∧ Function.Injective s := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro v
    constructor
    · intro a b e
      have t : bit op (query (f a) (f b)) = bit op (query (f b) (f b)) := v (a,b) (b,b) (Prod.ext e rfl)
      exact j ((identifies _ _).mp (Eq.mp t.symm ((identifies _ _).mpr rfl)))
    · intro a b e
      have t : bit op (query (f a) (f b)) = bit op (query (f a) (f a)) := v (a,b) (a,a) (Prod.ext rfl e.symm)
      exact j ((identifies _ _).mp (Eq.mp t.symm ((identifies _ _).mpr rfl)))
  · rintro ⟨a,b⟩ x y e
    exact congrArg _ (Prod.ext (a (Prod.mk.inj e).1) (b (Prod.mk.inj e).2))
theorem minimum {n : ℕ} {Y Z : Type} [Fintype Y] [Fintype Z] (r : Fin n → Y) (t : Fin n → Z)
    (h : Return.solve (read r t) (target Fin.val)) : n ≤ Fintype.card Y ∧ n ≤ Fintype.card Z := by
  obtain ⟨u,v⟩ := (price Fin.val_injective r t).mp h
  simpa using And.intro (Fintype.card_le_of_injective r u) (Fintype.card_le_of_injective t v)
theorem attained (n : ℕ) :
    Return.solve (read (id : Fin n → Fin n) id) (target Fin.val) :=
  (price Fin.val_injective _ _).mpr ⟨Function.injective_id,Function.injective_id⟩
end
end OneBit
#print axioms OneBit.allowed
#print axioms OneBit.identifies
#print axioms OneBit.price
#print axioms OneBit.minimum
#print axioms OneBit.attained

namespace Names
open Obelisk.One Capacity Native
noncomputable section
variable {P Y Z : Type} {H : Op P}
def naturalName (H : Op P) (g : P → P → P) :=
  ∀ u v a b, g (s H u v a) (s H u v b) = s H u v (g a b)
def code (f : P → P → Y) (g : P → P → P) (p : Edge P) := (f p.a p.b,g p.a p.b)
theorem pinned (h : Axiom H) (m : Room P) {g : P → P → P}
    (e : naturalName H g) {a b : P} (t : a ≠ b) : g a b = a ∨ g a b = b := by
  have k := ((axiom_iff H).mp h).fixed m _ _ t
  apply (k _).mp
  rw [← e,(k a).mpr (Or.inl rfl),(k b).mpr (Or.inr rfl)]
theorem oneFails (h : Axiom H) (m : Room P) {a b : P} (ab : a ≠ b)
    {f : P → P → Y} {g : P → P → P} (d : blind H f) (e : naturalName H g)
    (t : Edge P → Z) : ¬Return.solve (message (code f g) t) (bit H) := by
  obtain ⟨c,ac,bc⟩ := m a b ab
  intro k
  have q := ((Capacity.exact h m _ _).mp k).1
  have out : c ∉ ends ⟨a,b,ab⟩ := fun h => h.elim ac.symm bc.symm
  rcases pinned h m e ab with w|w
  · obtain ⟨u,i,j⟩ := exchange h m ab ac
    have v : code f g ⟨a,b,ab⟩ = code f g ⟨a,c,ac⟩ := by
      have x := d a u a b
      have y := e a u a b
      rw [i,j] at x
      rw [i,j,w,i] at y
      exact Prod.ext x.symm (w.trans y.symm)
    apply out;rw [q _ _ v];exact Or.inr rfl
  · obtain ⟨u,i,j⟩ := exchange h m ab.symm bc
    have v : code f g ⟨a,b,ab⟩ = code f g ⟨c,b,bc.symm⟩ := by
      have x := d b u a b
      have y := e b u a b
      rw [i,j] at x
      rw [i,j,w,i] at y
      exact Prod.ext x.symm (w.trans y.symm)
    apply out;rw [q _ _ v];exact Or.inl rfl
theorem twoWin (h : Axiom H) (m : Room P) :
    Return.solve (message (fun p => (p.a,p.b)) (fun p => (p.a,p.b))) (bit H) := by
  have g : keeps (fun p : Edge P => (p.a,p.b)) := by
    intro p q e;unfold ends;rw [(Prod.mk.inj e).1,(Prod.mk.inj e).2]
  exact (Capacity.exact h m _ _).mpr ⟨g,g⟩
end
end Names
#print axioms Names.pinned
#print axioms Names.oneFails
#print axioms Names.twoWin
