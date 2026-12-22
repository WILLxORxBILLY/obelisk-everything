import Obelisk.Recovery
import Terms
namespace Encounter
open Recursive Recursive.Term
variable {A : Type} {D : A → A → Bool}

def hidden (a b c : Term A) := diff (diff a b) c
def triangle (D : A → A → Bool) (a b c : Term A) :=
  pair D a b = true ∧ pair D a c = true ∧ pair D b c = true
def fourth (D : A → A → Bool) (a b c w : Term A) :=
  pair D a w = true ∧ pair D b w = true ∧ pair D c w = true

-- Corrections use only the probe and the first two witnesses.
def correct (D : A → A → Bool) (a b t : Term A) :=
  let u := if pair D b t then t else diff t a
  if pair D a t then u else diff u b

theorem synthesis (s : Sym D) (d : Diag D) {a b c t : Term A}
    (tri : triangle D a b c) (hit : pair D (hidden a b c) t = true) :
    fourth D a b c (correct D a b t) := by
  obtain ⟨ab,ac,bc⟩ := tri
  have ba := (symmetric s b a).trans ab
  have ca := (symmetric s c a).trans ac
  have cb := (symmetric s c b).trans bc
  simp only [hidden,left] at hit
  cases ha : pair D a t <;> cases hb : pair D b t <;> cases hc : pair D c t <;>
    simp [correct,fourth,ha,hb,hc,right,ab,ba,ca,cb,alternating s d a,alternating s d b] at hit ⊢

theorem mutual_hit (s : Sym D) (d : Diag D) {a b c w : Term A}
    (tri : triangle D a b c) (h : fourth D a b c w) :
    pair D (hidden a b c) (hidden a b w) = true := by
  obtain ⟨ab,ac,bc⟩ := tri
  obtain ⟨aw,bw,cw⟩ := h
  have ba := (symmetric s b a).trans ab
  have ca := (symmetric s c a).trans ac
  have cb := (symmetric s c b).trans bc
  simp [hidden,left,right,ab,ba,ca,cb,aw,bw,cw,alternating s d a,alternating s d b]

-- Which of two records was supplied? The target is the choice bit.
def samples (D : A → A → Bool) (a b c : Term A) (M : Term A → Prop)
    (i : Bool) (t : {v // M v}) :=
  pair D (if i then c else diff a b) t.val

def recovers {Y : Type} (f : Bool → Y) :=
  ∃ decode : {y // ∃ x, f x = y} → Bool, ∀ x, decode ⟨f x,x,rfl⟩ = id x

theorem probe_iff (D : A → A → Bool) (a b c : Term A) (M : Term A → Prop) :
    recovers (samples D a b c M) ↔
    ∃ t, M t ∧ pair D (hidden a b c) t = true := by
  classical
  unfold recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    apply Classical.byContradiction
    intro miss
    have eq : samples D a b c M false = samples D a b c M true := by
      funext t
      have k : pair D (hidden a b c) t.val ≠ true :=
        fun e => miss ⟨t.val,t.property,e⟩
      rw [hidden,left] at k
      exact Classical.byContradiction (fun ne => k (xor_iff _ _ |>.mpr ne))
    exact Bool.false_ne_true (h _ _ eq)
  · rintro ⟨t,mt,hit⟩ i j e
    rw [hidden,left,xor_iff] at hit
    have k := congrFun e ⟨t,mt⟩
    cases i <;> cases j <;> simp [samples] at k ⊢ <;> first | exact hit k | exact hit k.symm

inductive Span (a b c : Term A) : Term A → Prop where
  | first : Span a b c a
  | second : Span a b c b
  | third : Span a b c c
  | join {u v} : Span a b c u → Span a b c v → Span a b c (diff u v)

theorem blind (s : Sym D) (d : Diag D) {a b c : Term A}
    (tri : triangle D a b c) (t) (mem : Span a b c t) :
    pair D (hidden a b c) t = false := by
  obtain ⟨ab,ac,bc⟩ := tri
  have ba := (symmetric s b a).trans ab
  have ca := (symmetric s c a).trans ac
  have cb := (symmetric s c b).trans bc
  induction mem with
  | first => rw [hidden,left,left,alternating s d a,ba,ca]; rfl
  | second => rw [hidden,left,left,ab,alternating s d b,cb]; rfl
  | third => rw [hidden,left,left,ac,bc,alternating s d c]; rfl
  | join _ _ i j => rw [right,i,j]; rfl

theorem collision (s : Sym D) (d : Diag D) {a b c : Term A}
    (tri : triangle D a b c) : ¬ recovers (samples D a b c (Span a b c)) := by
  rw [probe_iff]
  rintro ⟨t,mt,h⟩
  rw [blind s d tri t mt] at h
  contradiction

theorem minimum_repair (s : Sym D) (d : Diag D) {a b c : Term A}
    (tri : triangle D a b c) (t : Term A) :
    recovers (samples D a b c (fun p => Span a b c p ∨ p = t)) ↔
    pair D (hidden a b c) t = true := by
  rw [probe_iff]
  constructor
  · rintro ⟨p,m,h⟩
    rcases m with m | rfl
    · rw [blind s d tri p m] at h; contradiction
    · exact h
  · exact fun h => ⟨t,Or.inr rfl,h⟩

theorem exact_fourth (s : Sym D) (d : Diag D) {a b c : Term A}
    (tri : triangle D a b c) (M : Term A → Prop)
    (ma : M a) (mb : M b) (cl : ∀ u v, M u → M v → M (diff u v)) :
    recovers (samples D a b c M) ↔ ∃ w, M w ∧ fourth D a b c w := by
  rw [probe_iff]
  constructor
  · rintro ⟨t,mt,h⟩
    refine ⟨correct D a b t,?_,synthesis s d tri h⟩
    have u : M (if pair D b t then t else diff t a) := by
      split
      · exact mt
      · exact cl _ _ mt ma
    unfold correct
    dsimp only
    split
    · exact u
    · exact cl _ _ u mb
  · rintro ⟨w,mw,aw,bw,cw⟩
    exact ⟨w,mw,by rw [hidden,left,left,aw,bw,cw]; rfl⟩

#print axioms synthesis
#print axioms mutual_hit
#print axioms probe_iff
#print axioms collision
#print axioms minimum_repair
#print axioms exact_fourth
end Encounter

namespace Encounter
open Recursive Recursive.Term
variable {A : Type} {D : A → A → Bool}

-- A single available complement of a suffices, with no branching.
theorem partner (s : Sym D) (d : Diag D) {a b c j : Term A}
    (tri : triangle D a b c) (ja : pair D a j = true)
    (jb : pair D b j = false) (jc : pair D c j = false) :
    fourth D a b c (diff (diff j b) c) := by
  obtain ⟨ab,ac,bc⟩ := tri
  simp [fourth,right,ja,jb,jc,ab,ac,bc,(symmetric s c b).trans bc,alternating s d b,alternating s d c]

-- Four original singleton masks and their complements are encoded by i and i+4.
abbrev W := Fin 8
def table (i j : W) := (i.val / 4 == j.val / 4) != (i.val % 4 == j.val % 4)
def mate (i : W) : W := ⟨(i.val+4)%8, Nat.mod_lt _ (by decide)⟩
def tri8 (a b c : W) := table a b && table a c && table b c
def out8 (a b c w : W) := table a w && table b w && table c w
set_option maxHeartbeats 3000000
theorem unique_fourth : ∀ a b c : W, tri8 a b c = true →
    ∃ w : W, out8 a b c w = true ∧ (∀ z, out8 a b c z = true → z = w) ∧
    (∀ p, table w p = xor (xor (table (mate a) p) (table b p)) (table c p)) := by
  decide
theorem k3_counter :
    let E := fun i j : Fin 3 => i != j
    (∀ i j, E i j = E j i) ∧ (∀ i, E i i = false) ∧
    E 0 1 = true ∧ E 0 2 = true ∧ E 1 2 = true ∧
    (∀ p, E 2 p = xor (E 0 p) (E 1 p)) := by decide
#print axioms partner
#print axioms unique_fourth
#print axioms k3_counter
end Encounter

namespace Encounter
open Recursive Recursive.Term
variable {A : Type} {D : A → A → Bool}
-- Compiling more probes from a menu cannot change its separating power.
inductive Built (M : Term A → Prop) : Term A → Prop where
  | base {p} : M p → Built M p
  | join {p q} : Built M p → Built M q → Built M (diff p q)
theorem menu (D : A → A → Bool) (a b c : Term A) (M : Term A → Prop) :
    recovers (samples D a b c (Built M)) ↔ recovers (samples D a b c M) := by
  rw [probe_iff,probe_iff]
  constructor
  · rintro ⟨p,m,h⟩
    induction m with
    | base mp => exact ⟨_,mp,h⟩
    | @join p q _ _ i j =>
      rw [right] at h
      cases hp : pair D (hidden a b c) p
      · rw [hp] at h
        exact j (by simpa using h)
      · exact i hp
  · rintro ⟨p,m,h⟩
    exact ⟨p,Built.base m,h⟩
theorem repair_closed (s : Sym D) (d : Diag D) {a b c : Term A}
    (tri : triangle D a b c) (t : Term A) :
    recovers (samples D a b c (Built (fun p => Span a b c p ∨ p = t))) ↔
    pair D (hidden a b c) t = true :=
  (menu D a b c _).trans (minimum_repair s d tri t)

-- Internal channels have a collision even with the full eight in the ambient space.
theorem restricted_eight :
    ¬ recovers (samples table (atom 0) (atom 1) (atom 2)
      (Span (atom 0) (atom 1) (atom 2))) := by
  apply collision
  · unfold Sym; decide
  · unfold Diag; decide
  · exact ⟨rfl,rfl,rfl⟩
#print axioms menu
#print axioms repair_closed
#print axioms restricted_eight
end Encounter
