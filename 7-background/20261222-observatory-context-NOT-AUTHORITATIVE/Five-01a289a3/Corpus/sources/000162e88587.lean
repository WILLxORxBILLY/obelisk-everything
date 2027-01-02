import Obelisk.Recovery
import Terms
namespace Complement
open Recursive Recursive.Term
variable {A : Type} (D : A → A → Bool)
def grade (t : Term A) := read (fun _ => true) t
def ideal (x t : Term A) := xor (pair D x t) (grade t)

-- The answer to a complemented atom extends uniquely through arbitrary questions.
theorem extension (x y : Term A)
    (neg : ∀ p, pair D y (atom p) = !(pair D x (atom p))) (t : Term A) :
    pair D y t = ideal D x t := by
  induction t with
  | atom p => simp [ideal,grade,Recursive.read,neg]
  | diff p q i j =>
    rw [right,i,j]
    unfold ideal grade
    rw [right,Recursive.read]
    cases pair D x p <;> cases pair D x q <;>
      cases Recursive.read (fun _ => true) p <;> cases Recursive.read (fun _ => true) q <;> decide

theorem no_global_flip (x y t : Term A) :
    pair D y (diff t t) ≠ !(pair D x (diff t t)) := by simp [right]

def sees (qs : List (Term A)) (t : Term A) := fun q : {q // q ∈ qs} => pair D q.val t
def Decodes {X Y Z : Type} (f : X → Y) (g : X → Z) :=
  ∃ d : {y // ∃ x, f x = y} → Z, ∀ x, d ⟨f x,x,rfl⟩ = g x
def Silent (f : Term A → Bool) (qs : List (Term A)) :=
  ∀ t, (∀ q ∈ qs, pair D q t = false) → f t = false
inductive Made (qs : List (Term A)) : Term A → Prop where
  | start {q} : q ∈ qs → Made qs q
  | plus {q r} : Made qs q → Made qs r → Made qs (diff q r)

-- Eliminate probes one by one. The seed supplies a zero term.
theorem eliminate (seed : Term A) (qs : List (Term A)) (f : Term A → Bool)
    (lin : ∀ x y, f (diff x y) = xor (f x) (f y)) (sil : Silent D f qs) :
    ∃ z, Made (seed :: qs) z ∧ ∀ t, pair D z t = f t := by
  classical
  induction qs generalizing f with
  | nil =>
    exact ⟨diff seed seed, .plus (.start (by simp)) (.start (by simp)),
      fun t => by rw [left,sil t (by simp)]; simp⟩
  | cons p qs ih =>
    have liftMade : ∀ z, Made (seed :: qs) z → Made (seed :: p :: qs) z := by
      intro z hz
      induction hz with
      | start h => exact .start (by simp at h ⊢; grind)
      | plus _ _ i j => exact .plus i j
    by_cases s : Silent D f qs
    · obtain ⟨z,h,e⟩ := ih f lin s
      exact ⟨z,liftMade z h,e⟩
    unfold Silent at s
    obtain ⟨w,hw⟩ := Classical.not_forall.mp s
    have zero : ∀ q ∈ qs, pair D q w = false := Classical.byContradiction fun h => hw fun k => False.elim (h k)
    have fw : f w = true := by cases e : f w; exact False.elim (hw fun _ => e); rfl
    have pw : pair D p w = true := by
      cases e : pair D p w
      · have := sil w (by simp [e]; exact zero)
        simp [fw] at this
      · rfl
    let g := fun t => xor (f t) (pair D p t)
    have gl : ∀ x y, g (diff x y) = xor (g x) (g y) := by
      intro x y
      simp only [g,lin,right]
      cases f x <;> cases f y <;> cases pair D p x <;> cases pair D p y <;> decide
    have gs : Silent D g qs := by
      intro t ht
      unfold g
      cases e : pair D p t
      · rw [sil t (by simp [e]; exact ht)]; rfl
      · have eq := sil (diff t w) (by simp [right,e,pw]; intro q h; rw [ht q h,zero q h])
        simp [lin,fw] at eq
        simp [eq]
    obtain ⟨z,h,e⟩ := ih g gl gs
    refine ⟨diff z p,.plus (liftMade z h) (.start (by simp)),?_⟩
    intro t
    rw [left,e]
    unfold g
    cases f t <;> cases pair D p t <;> rfl

theorem evaluate (qs : List (Term A)) {z : Term A} (h : Made qs z)
    (t u : Term A) (e : sees D qs t = sees D qs u) : pair D z t = pair D z u := by
  induction h with
  | start m => exact congrFun e ⟨_,m⟩
  | plus _ _ i j => rw [left,left,i,j]

theorem compile (seed : Term A) (qs : List (Term A)) :
    Decodes (sees D (seed::qs)) grade ↔
    ∃ z, Made (seed::qs) z ∧ ∀ a, pair D z (atom a) = true := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have sil : Silent D grade (seed::qs) := by
      intro t ht
      have eq : sees D (seed::qs) t = sees D (seed::qs) (diff seed seed) := by
        funext p
        simp [sees,ht p.val p.property,right]
      exact h t (diff seed seed) eq |>.trans (by simp [grade,Recursive.read])
    obtain ⟨z,hz,k⟩ := eliminate D seed (seed::qs) grade (fun _ _ => rfl) sil
    have m : Made (seed::qs) z := by
      clear k
      induction hz with
      | start h' => exact .start (by simp at h' ⊢; grind)
      | plus _ _ i j => exact .plus i j
    exact ⟨z,m,fun a => k (atom a)⟩
  · rintro ⟨z,m,k⟩ t u e
    have g : ∀ v, pair D z v = grade v := by
      intro v
      induction v with
      | atom p => exact k p
      | diff _ _ i j => rw [right,i,j]; rfl
    rw [← g,← g]
    exact evaluate D _ m t u e

theorem partner_access (x : Term A) (qs : List (Term A)) :
    Decodes (sees D (x::qs)) (ideal D x) ↔
    ∃ y, Made (x::qs) y ∧ ∀ a, pair D y (atom a) = !(pair D x (atom a)) := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have hg : Decodes (sees D (x::qs)) grade := by
      unfold Decodes
      rw [Obelisk.recovery_iff_constant_on_fibres]
      intro t u e
      have p := h t u e
      have q := evaluate D (x::qs) (.start (by simp)) t u e (z:=x)
      unfold ideal at p
      rw [q] at p
      simpa using p
    obtain ⟨z,m,k⟩ := (compile D x qs).mp hg
    exact ⟨diff x z,.plus (.start (by simp)) m,fun a => by simp [left,k]⟩
  · rintro ⟨y,m,k⟩ t u e
    rw [← extension D x y k,← extension D x y k]
    exact evaluate D _ m t u e

-- Any feedback or postprocessing that factors through the menu has the same obstruction.
theorem no_post {X Y Z R : Type} (f : X → Y) (g : X → Z)
    (h : ¬ Decodes f g) (post : Y → R) : ¬ Decodes (fun t => post (f t)) g := by
  unfold Decodes at *
  rw [Obelisk.recovery_iff_constant_on_fibres] at *
  exact fun k => h fun a b e => k a b (congrArg post e)

theorem repair (x : Term A) (qs : List (Term A)) :
    Decodes (fun t => (sees D (x::qs) t,grade t)) (ideal D x) := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro t u e
  have k := evaluate D (x::qs) (.start (by simp)) t u (congrArg Prod.fst e) (z:=x)
  unfold ideal
  rw [k, show grade t = grade u from congrArg Prod.snd e]

theorem collision {a b c : A} (s : Sym D) (d : Diag D)
    (ab : D a b = true) (ac : D a c = true) (bc : D b c = true) :
    ¬ Decodes (sees D [atom a,atom b,atom c]) (ideal D (atom a)) := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have ba := (s b a).trans ab
  have ca := (s c a).trans ac
  have cb := (s c b).trans bc
  have eq : sees D [atom a,atom b,atom c] (atom c) =
      sees D [atom a,atom b,atom c] (diff (atom a) (atom b)) := by
    funext p
    obtain ⟨p,m⟩ := p
    simp at m
    rcases m with rfl|rfl|rfl <;> simp [sees,right,base,d a,d b,d c,ab,ac,bc,ba,ca,cb]
  have bad := h _ _ eq
  simp [ideal,right,base,ac,d a,ab,grade,Recursive.read] at bad

#print axioms extension
#print axioms no_global_flip
#print axioms compile
#print axioms partner_access
#print axioms no_post
#print axioms repair
#print axioms collision
end Complement

namespace Signed
open Recursive Recursive.Term Complement
variable {A : Type} (D : A → A → Bool)
abbrev S (A : Type) := Term A × Bool
def compareS (p q : S A) :=
  xor (xor (pair D p.1 q.1) (p.2 && grade q.1)) (q.2 && grade p.1)
def merge (p q : S A) : S A := (diff p.1 q.1,xor p.2 q.2)
def toggle (p : S A) : S A := (p.1,!p.2)
theorem symm (s : Sym D) (p q : S A) : compareS D p q = compareS D q p := by
  unfold compareS
  rw [symmetric s p.1 q.1]
  cases pair D q.1 p.1 <;> cases (p.2 && grade q.1) <;> cases (q.2 && grade p.1) <;> rfl
theorem diag (s : Sym D) (d : Diag D) (p : S A) : compareS D p p = false := by
  unfold compareS
  rw [alternating s d]
  cases (p.2 && grade p.1) <;> rfl
theorem extendsD (t u : Term A) : compareS D (t,false) (u,false) = pair D t u := by
  simp [compareS]
theorem toggles (p : S A) (a : A) :
    compareS D (toggle p) (atom a,false) = !(compareS D p (atom a,false)) := by
  simp [compareS,toggle,grade,Recursive.read]
theorem distributes (p q r : S A) :
    compareS D (merge p q) r = xor (compareS D p r) (compareS D q r) := by
  simp only [compareS,merge,left,grade,Recursive.read]
  generalize pair D p.1 r.1 = u
  generalize pair D q.1 r.1 = v
  generalize Recursive.read (fun _ => true) p.1 = a
  generalize Recursive.read (fun _ => true) q.1 = b
  generalize Recursive.read (fun _ => true) r.1 = c
  generalize p.2 = x
  generalize q.2 = y
  generalize r.2 = z
  revert u v a b c x y z
  decide
#print axioms symm
#print axioms diag
#print axioms extendsD
#print axioms toggles
#print axioms distributes
end Signed
namespace Sixteen
open Complement
abbrev Code := (Bool × Bool) × (Bool × Bool)
-- Coordinates are two local probe answers, leaf parity, and partner toggle.
def answer (x y : Code) : Bool :=
  xor (xor (x.1.1 && y.1.2) (x.1.2 && y.1.1))
    (xor (x.2.1 && y.2.2) (x.2.2 && y.2.1))
theorem complete_reading {Y : Type} (f : Code → Y) :
    Decodes f (answer) ↔ ∀ x y, f x = f y → x = y := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y e
    have sep : ∀ a b : Code, (∀ z, answer a z = answer b z) → a = b := by
      simp only [Prod.forall]
      decide
    exact sep x y (congrFun (h x y e))
  · intro h x y e; rw [h x y e]
#print axioms complete_reading
end Sixteen

namespace Complement
open Recursive Recursive.Term
variable {A : Type}
-- Every additive one-bit repair of an actual failure is parity plus an old reading.
theorem minimal_bit (D : A → A → Bool) (x : Term A) (qs : List (Term A))
    (miss : ¬ Decodes (sees D (x::qs)) grade)
    (bit : Term A → Bool) (lin : ∀ a b, bit (diff a b) = xor (bit a) (bit b))
    (ok : Decodes (fun t => (sees D (x::qs) t,bit t)) (ideal D x)) :
    ∃ z, Made (x::qs) z ∧ ∀ t, bit t = xor (grade t) (pair D z t) := by
  classical
  unfold Decodes at miss ok
  rw [Obelisk.recovery_iff_constant_on_fibres] at miss ok
  have null : ∀ t, (∀ q ∈ x::qs, pair D q t = false) → bit t = false → grade t = false := by
    intro t ht bt
    have eq : sees D (x::qs) t = sees D (x::qs) (diff x x) := by
      funext p
      simp [sees,right,ht p.val p.property]
    have g := ok t (diff x x) (Prod.ext eq (by simp [bt,lin]))
    simpa [ideal,grade,Recursive.read,right,ht x (by simp)] using g
  obtain ⟨a,ha⟩ := Classical.not_forall.mp miss
  obtain ⟨b,hb⟩ := Classical.not_forall.mp ha
  have eq : sees D (x::qs) a = sees D (x::qs) b :=
    Classical.byContradiction fun h => hb fun e => False.elim (h e)
  have h : ∀ q ∈ x::qs, pair D q (diff a b) = false := by
    intro q m
    have e : pair D q a = pair D q b := congrFun eq ⟨q,m⟩
    simp [right,e]
  have g : grade (diff a b) = true := (xor_iff _ _).mpr (fun e => hb fun _ => e)
  have k : bit (diff a b) = true := by
    cases e : bit (diff a b)
    · have f := null _ h e; rw [g] at f; contradiction
    · rfl
  let f := fun t => xor (bit t) (grade t)
  have l : ∀ p q, f (diff p q) = xor (f p) (f q) := by
    intro p q
    simp only [f,lin,grade,Recursive.read]
    cases bit p <;> cases bit q <;> cases Recursive.read (fun _ => true) p <;>
      cases Recursive.read (fun _ => true) q <;> rfl
  have sil : Silent D f (x::qs) := by
    intro t ht
    unfold f
    cases e : bit t
    · rw [null _ ht e]; rfl
    · have z := null (diff t (diff a b)) (fun q m => by rw [right,ht q m,h q m]; rfl)
        (by rw [lin,e,k];rfl)
      change xor (grade t) (grade (diff a b)) = false at z
      rw [g] at z
      cases et : grade t <;> simp [et] at z ⊢
  obtain ⟨z,hm,e⟩ := eliminate D x (x::qs) f l sil
  refine ⟨z,?_,?_⟩
  · clear e
    induction hm with
    | start m => exact .start (by simp at m ⊢; grind)
    | plus _ _ i j => exact .plus i j
  · intro t; rw [e]; unfold f; cases bit t <;> cases grade t <;> rfl
#print axioms minimal_bit
end Complement
