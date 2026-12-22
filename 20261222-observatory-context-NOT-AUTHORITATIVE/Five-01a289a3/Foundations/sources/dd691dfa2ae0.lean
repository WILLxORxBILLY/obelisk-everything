import Obelisk.Recovery
import Outlet
namespace Renew
open Reconstruction Outlet
variable {V : Type}
def halted (G : Graph V) := ∀ i j, ¬ enabled G i j
def alone (G : Graph V) (i j : V) := ∀ k, G.edge i k = true → k = j
def active (G : Graph V) := ∀ i, ∃ j, G.edge i j = true
def common (G : Graph V) (i j : V) := ∃ k, G.edge i k = true ∧ G.edge j k = true
theorem blocked (G : Graph V) (i j : V) (c : common G i j) : ¬free G i j := by
  obtain ⟨k,h,p⟩ := c
  intro f
  rw [f.2 k h] at p
  contradiction
theorem terminal (G : Graph V) : halted G ↔ ∀ i j, G.edge i j = true →
    common G i j ∨ (alone G i j ∧ alone G j i) := by
  classical
  constructor
  · intro stop i j e
    by_cases c : common G i j
    · exact .inl c
    have f : free G i j := by
      refine ⟨e,fun k h => ?_⟩
      cases p : G.edge j k
      · rfl
      · exact False.elim (c ⟨k,h,p⟩)
    exact .inr ⟨fun k h => Classical.byContradiction fun n => stop i j ⟨f,k,n,h⟩,
      fun k h => Classical.byContradiction fun n => stop j i ⟨mirror f,k,n,h⟩⟩
  · rintro h i j ⟨f,k,n,p⟩
    rcases h i j f.1 with c | a
    · exact blocked G i j c f
    · exact n (a.1 k p)

def add (G : Graph V) (a : V → Bool) : Graph (Option V) where
  edge i j := match i,j with
    | some u,some v => G.edge u v
    | none,some v => a v
    | some u,none => a u
    | none,none => false
  symm := by intro i j; cases i <;> cases j <;> first | rfl | exact G.symm _ _
  loop := by intro i; cases i <;> first | rfl | exact G.loop _

def opens (G : Graph V) (a : V → Bool) :=
  ∃ i, a i = true ∧ ∀ j, G.edge i j = true → a j = false

theorem oldPair (G : Graph V) (a : V → Bool) (i j : V)
    (h : free (add G a) (some i) (some j)) : free G i j :=
  ⟨h.1,fun k => h.2 (some k)⟩

theorem one (G : Graph V) (stop : halted G) (live : active G) (a : V → Bool) :
    ¬halted (add G a) ↔ opens G a := by
  classical
  have cross (i : V) (f : free (add G a) (some i) none) : opens G a :=
    ⟨i,f.1,fun j => f.2 (some j)⟩
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    apply h
    rintro i j ⟨f,k,d,g⟩
    cases i with
    | none =>
      cases j with
      | none => exact Bool.false_ne_true f.1
      | some j => exact no (cross j (mirror f))
    | some i =>
      cases j with
      | none => exact no (cross i f)
      | some j =>
        have p := oldPair G a i j f
        cases k with
        | some k => exact stop i j ⟨p,k,fun h => d (congrArg some h),g⟩
        | none =>
          have l : a i = true := g
          have r : a j = false := f.2 none g
          refine no ⟨i,l,?_⟩
          intro t b
          have eq : t = j := Classical.byContradiction fun n => stop i j ⟨p,t,n,b⟩
          exact eq.symm ▸ r
  · rintro ⟨i,h,p⟩ s
    obtain ⟨k,q⟩ := live i
    apply s (some i) none
    refine ⟨⟨h,?_⟩,some k,by simp,q⟩
    intro u
    cases u with
    | none => exact fun _ => rfl
    | some j => exact p j

def pair (G : Graph V) := add (add G (fun _ => true)) (fun x => x.isNone)
abbrev hub : Option (Option V) := some none
abbrev leaf : Option (Option V) := none
abbrev old (i : V) := some (some i)
def fire (G : Graph V) : Move (pair G) := ⟨hub,leaf,rfl⟩
def joined (G : Graph V) := add (add G (fun _ => true)) (fun _ => true)

theorem only (G : Graph V) (live : active G) [Nonempty V] (i j : Option (Option V)) :
    enabled (pair G) i j ↔ i = hub ∧ j = leaf := by
  constructor
  · rintro ⟨f,k,d,g⟩
    have e := f.1
    rcases i with _|(_|i) <;> rcases j with _|(_|j)
    · exact False.elim (Bool.false_ne_true e)
    · exfalso; rcases k with _|(_|k)
      · exact Bool.false_ne_true g
      · exact d rfl
      · exact Bool.false_ne_true g
    · exact False.elim (Bool.false_ne_true e)
    · exact ⟨rfl,rfl⟩
    · exact False.elim (Bool.false_ne_true e)
    · obtain ⟨u,t⟩ := live j
      exact False.elim (blocked _ _ _ ⟨old u,rfl,t⟩ f)
    · exact False.elim (Bool.false_ne_true e)
    · obtain ⟨u,t⟩ := live i
      exact False.elim (blocked _ _ _ ⟨old u,t,rfl⟩ f)
    · exact False.elim (blocked _ _ _ ⟨hub,rfl,rfl⟩ f)
  · rintro ⟨rfl,rfl⟩
    obtain ⟨u⟩ := ‹Nonempty V›
    refine ⟨⟨rfl,?_⟩,old u,by simp [old,leaf],rfl⟩
    rintro (_|(_|k)) h
    · rfl
    · exact False.elim (Bool.false_ne_true h)
    · rfl

theorem restart [DecidableEq V] (G : Graph V) :
    (turnGraph (fire G)).edge = (joined G).edge := by
  funext i j
  rcases i with _|(_|i) <;> rcases j with _|(_|j) <;>
    simp [turnGraph,turn,fire,pair,joined,hub,leaf,add]
  intro h e; rw [e,G.loop] at h; contradiction

theorem again (G : Graph V) [Nonempty V] : active (joined G) ∧ halted (joined G) := by
  obtain ⟨u⟩ := ‹Nonempty V›
  constructor
  · rintro (_|(_|i))
    · exact ⟨hub,rfl⟩
    · exact ⟨leaf,rfl⟩
    · exact ⟨hub,rfl⟩
  · apply (terminal _).mpr
    rintro (_|(_|i)) (_|(_|j)) h <;> apply Or.inl
    · exact False.elim (Bool.false_ne_true h)
    · exact ⟨old u,rfl,rfl⟩
    · exact ⟨hub,rfl,rfl⟩
    · exact ⟨old u,rfl,rfl⟩
    · exact False.elim (Bool.false_ne_true h)
    · exact ⟨leaf,rfl,rfl⟩
    · exact ⟨hub,rfl,rfl⟩
    · exact ⟨leaf,rfl,rfl⟩
    · exact ⟨hub,rfl,rfl⟩

def full (G : Graph V) := ∀ i j, i ≠ j → G.edge i j = true
theorem singleton (G : Graph V) (complete : full G) (a : V → Bool) :
    opens G a ↔ ∃ i, ∀ j, a j = true ↔ j = i := by
  constructor
  · rintro ⟨i,h,p⟩
    refine ⟨i,fun j => ⟨fun q => ?_, fun e => e.symm ▸ h⟩⟩
    by_cases t : j = i
    · exact t
    · have k := p j (complete i j (Ne.symm t))
      rw [q] at k; contradiction
  · rintro ⟨i,h⟩
    refine ⟨i,(h i).mpr rfl,?_⟩
    intro j q
    cases p : a j
    · rfl
    · rw [(h j).mp p,G.loop] at q; contradiction

theorem completeAgain (G : Graph V) (h : full G) : full (joined G) := by
  rintro (_|(_|i)) (_|(_|j)) e <;> first | rfl | exact False.elim (e rfl) |
    exact h i j (fun t => e (congrArg old t))

theorem anonymousOne (G : Graph V) (h : full G) (stop : halted G) (live : active G)
    (a : V → Bool) (invariant : ∀ i j, a i = a j) : halted (add G a) := by
  apply Classical.byContradiction
  intro no
  obtain ⟨i,p⟩ := (singleton _ h a).mp ((one G stop live a).mp no)
  obtain ⟨j,t⟩ := live i
  have e := (p j).mp ((invariant j i).trans ((p i).mpr rfl))
  rw [e,G.loop] at t; contradiction

theorem symmetricPair (G : Graph V) (p : V → V)
    (sym : ∀ i j, G.edge (p i) (p j) = G.edge i j)
    (i j : Option (Option V)) :
    (pair G).edge (i.map (Option.map p)) (j.map (Option.map p)) = (pair G).edge i j := by
  rcases i with _|(_|i) <;> rcases j with _|(_|j) <;> first | rfl | exact sym i j

theorem separate (G : Graph V) (h : full G) : Function.Injective G.edge := by
  intro i j e
  apply Classical.byContradiction
  intro n
  have a := h i j n
  rw [e,G.loop] at a
  contradiction

-- Each possible ordered assignment of the two new roles yields the same final clique.
abbrev Roles (V : Type) := {p : V × V // p.1 ≠ p.2}
theorem history {Y Z : Type} (G : Graph V) (p : Graph V → Y) (z : Roles V → Z) :
    Cross.Rec (fun x => (p G,z x)) id ↔ Function.Injective z := by
  rw [Cross.Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h _ _ e => h _ _ (Prod.ext rfl e)
  · exact fun h _ _ e => h (Prod.mk.inj e).2

def K (n : Nat) : Graph (Fin n) where
  edge i j := decide (i ≠ j)
  symm i j := by simp [ne_comm]
  loop i := by simp
theorem triangle : halted (K 3) ∧ active (K 3) ∧ full (K 3) ∧
    (K 3).edge 0 1 = true := by
  unfold halted active full enabled free
  decide +kernel

theorem named [DecidableEq V] (G : Graph V) (stop : halted G) (live : active G)
    (i : V) : ¬halted (add G (fun j => decide (j = i))) := by
  apply (one G stop live _).mpr
  refine ⟨i,by simp,?_⟩
  intro j p
  have d : j ≠ i := fun e => by rw [e,G.loop] at p; contradiction
  simp [d]

#print axioms terminal
#print axioms one
#print axioms only
#print axioms restart
#print axioms again
#print axioms singleton
#print axioms completeAgain
#print axioms anonymousOne
#print axioms symmetricPair
#print axioms separate
#print axioms history
#print axioms triangle
#print axioms named
end Renew

namespace Renew
open Reconstruction Outlet
-- A fixed countably infinite carrier, with one unused path per block.
namespace Infinite
abbrev Site := Nat × Fin 4
def line (i j : Fin 4) := decide (i.val+1 = j.val ∨ j.val+1 = i.val)
def part (b : Bool) (i j : Fin 4) :=
  line i j || (b && decide ((i=0 ∧ j=2) ∨ (i=2 ∧ j=0)))
def world (n : Nat) : Graph Site where
  edge i j := decide (i.1 = j.1) && part (decide (i.1 < n)) i.2 j.2
  symm i j := by
    have s : ∀ b i j, part b i j = part b j i := by decide +kernel
    by_cases h : i.1 = j.1
    · simp [h,s _ i.2 j.2]
    · simp [h,Ne.symm h]
  loop i := by
    have t : ∀ b i, part b i i = false := by decide +kernel
    simp [t]
def m (n : Nat) : Move (world n) := ⟨(n,1),(n,2),by simp [world,part,line]⟩
theorem fires (n : Nat) : enabled (world n) (n,1) (n,2) := by
  refine ⟨⟨(m n).ok,?_⟩,(n,0),by simp,by simp [world,part,line]⟩
  rintro ⟨k,i⟩
  have l : ∀ j, part false 1 j = true → part false 2 j = false := by decide +kernel
  by_cases h : n = k
  · simpa [world,h] using l i
  · simp [world,h]

theorem next (n : Nat) : (turnGraph (m n)).edge = (world (n+1)).edge := by
  have finite : ∀ i j, (if i = j then false
    else if i = 2 then xor (part false i j) (part false 1 j)
    else if j = 2 then xor (part false i j) (part false 1 i)
    else part false i j) = part true i j := by decide +kernel
  funext ⟨a,i⟩ ⟨b,j⟩
  by_cases e : a = b
  · subst b
    by_cases t : a = n
    · subst a
      simpa [turnGraph,turn,m,world] using finite i j
    · have h : (a < n+1) = (a < n) := by apply propext; omega
      by_cases k : i = j
      · subst j; exact (turnGraph (m n)).loop (a,i) |>.trans ((world (n+1)).loop _).symm
      · simp [turnGraph,turn,m,world,h,t,k]
  · by_cases t : a = n
    · subst a; simp [turnGraph,turn,m,world,e,Ne.symm e]
    · simp [turnGraph,turn,m,world,e,t,Ne.symm t]
#print axioms fires
#print axioms next
end Infinite
end Renew
