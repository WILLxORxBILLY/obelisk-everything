import Obelisk
import Feedback

open Reconstruction Feedback
namespace Selector
variable {V : Type} [DecidableEq V] {G H : Graph V}

def Permutes (g : Graph V) (p : V → V) :=
  (∀ i j, p i = p j → i = j) ∧ (∀ i, ∃ j, p j = i) ∧
    ∀ i j, g.edge (p i) (p j) = g.edge i j
def Fixed (g : Graph V) (a : V) := ∀ p, Permutes g p → p a = a
def Possible (e : Move G) := Fixed G e.src ∧ Fixed G e.dst ∧ More e
def Sole (e : Move G) :=
  Possible e ∧ ∀ f : Move G, Possible f → f.src = e.src ∧ f.dst = e.dst

omit [DecidableEq V] in
theorem necessity (e : Move G) (r : V → V → Prop)
    (anon : ∀ p, Permutes G p → ∀ x y, r x y → r (p x) (p y))
    (ok : r e.src e.dst) (one : ∀ i j, r i j → i = e.src ∧ j = e.dst) :
    Fixed G e.src ∧ Fixed G e.dst :=
  ⟨fun p h => (one _ _ (anon p h _ _ ok)).1,fun p h => (one _ _ (anon p h _ _ ok)).2⟩

theorem inheritance (e : Move G) (step : H.edge = turn G.edge e)
    (a : Fixed G e.src) (b : Fixed G e.dst) (p : V → V) (hp : Permutes G p) :
    Permutes H p := by
  refine ⟨hp.1,hp.2.1,?_⟩
  have inj : ∀ i j, p i = p j ↔ i = j := fun i j => ⟨hp.1 i j,congrArg p⟩
  have dst : ∀ i, p i = e.dst ↔ i = e.dst := by
    intro i
    exact ⟨fun t => hp.1 _ _ (t.trans (b p hp).symm),fun t => (congrArg p t).trans (b p hp)⟩
  have src : ∀ i, G.edge e.src (p i) = G.edge e.src i := by
    intro i
    exact (congrArg (fun z => G.edge z (p i)) (a p hp).symm).trans (hp.2.2 _ _)
  intro i j
  simp only [step,turn,inj,dst,src,hp.2.2]

theorem shrinks (e : Move G) (step : H.edge = turn G.edge e)
    (a : Fixed G e.src) (b : Fixed G e.dst) (x : V) (fx : Fixed H x) : Fixed G x :=
  fun p h => fx p (inheritance e step a b p h)

theorem alternatives (e : Move G) (step : H.edge = turn G.edge e)
    (a : Fixed G e.src) (b : Fixed G e.dst) (x : V)
    (op : Opens e x) (fix : Fixed H x) :
    ∃ f : Move G, Possible f ∧ f.src = e.src ∧ f.dst = x ∧ f.dst ≠ e.dst := by
  refine ⟨⟨e.src,x,op.2.1⟩,⟨a,shrinks e step a b x fix,?_⟩,rfl,rfl,op.1⟩
  exact ⟨e.dst,Ne.symm op.1,e.ok,(G.symm _ _).trans op.2.2⟩

theorem swapObstruction (e : Move G) (fix : Fixed G e.src) :
    More e ∨ More (rev e) := by
  classical
  apply Classical.byContradiction
  intro no
  have l := (exhausted e).mp (fun t => no (.inl t))
  have r := (exhausted (rev e)).mp (fun t => no (.inr t))
  have n := distinct e
  have twins (z : V) (u : z ≠ e.src) (v : z ≠ e.dst) :
      G.edge e.src z = G.edge e.dst z := by
    cases h : G.edge e.src z
    · cases k : G.edge e.dst z
      · rfl
      · have w : G.edge e.src z = true := r z u k
        rw [h] at w
        contradiction
    · exact (l z v h).symm
  let p := fun x => if x = e.src then e.dst else if x = e.dst then e.src else x
  have pa : p e.src = e.dst := by simp [p]
  have pb : p e.dst = e.src := by simp [p,Ne.symm n]
  have inv (x : V) : p (p x) = x := by
    by_cases i : x = e.src
    · rw [i,pa,pb]
    by_cases j : x = e.dst
    · rw [j,pb,pa]
    simp [p,i,j]
  have agree (x y : V) : G.edge (p x) (p y) = G.edge x y := by
    by_cases i : x = e.src
    · subst x
      rw [pa]
      by_cases j : y = e.src
      · rw [j,pa,G.loop,G.loop]
      by_cases k : y = e.dst
      · rw [k,pb,G.symm]
      simp [p,j,k,twins y j k]
    by_cases j : x = e.dst
    · subst x
      rw [pb]
      by_cases k : y = e.src
      · rw [k,pa,G.symm]
      by_cases m : y = e.dst
      · rw [m,pb,G.loop,G.loop]
      simp [p,k,m,twins y k m]
    have px : p x = x := by simp [p,i,j]
    rw [px,G.symm x,G.symm x y]
    by_cases k : y = e.src
    · rw [k,pa,twins x i j]
    by_cases m : y = e.dst
    · rw [m,pb,twins x i j]
    simp [p,k,m]
  have perm : Permutes G p :=
    ⟨fun i j h => (inv i).symm.trans ((congrArg p h).trans (inv j)),fun i => ⟨p i,inv i⟩,agree⟩
  exact n ((fix p perm).symm.trans pa)

theorem onlyEdge (e : Move G) (one : Sole e) (f : Move G)
    (x : Fixed G f.src) (y : Fixed G f.dst) :
    (f.src = e.src ∧ f.dst = e.dst) ∨ (f.src = e.dst ∧ f.dst = e.src) := by
  rcases swapObstruction f x with l|r
  · exact .inl (one.2 f ⟨x,y,l⟩)
  · have t := one.2 (rev f) ⟨y,x,r⟩
    exact .inr ⟨t.2,t.1⟩

theorem echo (e : Move G) (one : Sole e) (step : H.edge = turn G.edge e)
    (f : Move H) (next : Possible f) :
    f.src = e.src ∧ f.dst = e.dst ∧ G.edge = turn H.edge f := by
  have a := one.1.1
  have b := one.1.2.1
  have x := shrinks e step a b f.src next.1
  have y := shrinks e step a b f.dst next.2.1
  have old : G.edge f.src f.dst = true := by
    cases h : G.edge f.src f.dst
    · have k := f.ok
      rw [step] at k
      by_cases w : f.src = e.dst
      · have p := (fresh e step f.dst).mpr ⟨by rw [← w,h],by rw [← w,f.ok]⟩
        obtain ⟨q,z,_,_,ne⟩ := alternatives e step a b _ p next.2.1
        exact (ne (one.2 q z).2).elim
      by_cases w' : f.dst = e.dst
      · have p := (fresh e step f.src).mpr
          ⟨by rw [← w',G.symm,h],by rw [← w',H.symm,f.ok]⟩
        obtain ⟨q,z,_,_,ne⟩ := alternatives e step a b _ p next.1
        exact (ne (one.2 q z).2).elim
      simp [turn,w,w',distinct f,h] at k
    · rfl
  let m : Move G := ⟨f.src,f.dst,old⟩
  rcases onlyEdge e one m x y with ⟨l,r⟩|⟨l,r⟩
  · change f.src = e.src at l
    change f.dst = e.dst at r
    refine ⟨l,r,?_⟩
    obtain ⟨q,s,t,z⟩ := Selection.back e step
    rw [z]
    funext i j
    simp only [turn,s,t,l,r]
  · change f.src = e.dst at l
    change f.dst = e.src at r
    obtain ⟨z,n,hit,miss⟩ := next.2.2
    rw [r] at n miss
    rw [l] at hit
    have nz : z ≠ e.dst := by intro eq; rw [eq,H.loop] at hit; contradiction
    have o : G.edge e.src z = false := by
      simpa [step,turn,distinct e,Ne.symm n,nz] using miss
    have h : G.edge e.dst z = true := by
      simpa [step,turn,Ne.symm nz,o] using hit
    have t := one.2 (rev e) ⟨b,a,z,n,h,o⟩
    exact (distinct e t.2).elim
end Selector

namespace Selector
abbrev V7 := Fin 7
abbrev Phase := Fin 3
def nxt (t : Phase) : Phase := ⟨(t.val+1)%3,Nat.mod_lt _ (by decide)⟩
def prv (t : Phase) := nxt (nxt t)
def active (t : Phase) : V7 := [6,4,5][t.val]!
def state (t : Phase) : Graph V7 :=
  ⟨Inheritance.table ([[8,48,88,101,102,90,60],[8,48,80,81,110,82,60],
    [8,56,88,55,110,90,52]][t.val]!),
    by revert t; decide +kernel,by revert t; decide +kernel⟩
def fire (t : Phase) : Move (state t) := ⟨active t,3,by revert t; decide +kernel⟩

def count {n : Nat} (g : Graph (Fin n)) (i : Fin n) :=
  ((List.finRange n).filter (g.edge i)).length
def quiet {n : Nat} (g : Graph (Fin n)) (b : Fin n) :=
  (List.finRange n).any fun i => g.edge b i && count g i == 1
def shared {n : Nat} (g : Graph (Fin n)) (a b : Fin n) :=
  (List.finRange n).filter fun i => g.edge a i && g.edge b i
def ready {n : Nat} (g : Graph (Fin n)) (a b : Fin n) :=
  g.edge a b && quiet g b &&
    ((shared g a b).filter fun i => decide (count g i < count g a)).length == 1

set_option maxHeartbeats 6000000
theorem unique : ∀ t a b,
    ready (state t) a b = true ↔ a = (fire t).src ∧ b = (fire t).dst := by
  decide +kernel

theorem update (t : Phase) :
    (state (nxt t)).edge = turn (state t).edge (fire t) := by
  funext x y
  revert t x y
  decide +kernel

theorem passes (t : Phase) : After (fire t) (fire (nxt t)) := by
  exact ⟨update t,by revert t; decide +kernel⟩

theorem returnThree : ∀ t, nxt (nxt (nxt t)) = t ∧ nxt t ≠ t ∧ prv t ≠ t ∧
    count (state t) 3 ≠ count (state (nxt t)) 3 := by decide +kernel

def iterate : Nat → Phase → Phase
  | 0, t => t
  | n+1,t => nxt (iterate n t)

theorem succession (n : Nat) (t : Phase) :
    (∀ a b, ready (state (iterate n t)) a b = true ↔
        a = (fire (iterate n t)).src ∧ b = (fire (iterate n t)).dst) ∧
    After (fire (iterate n t)) (fire (iterate (n+1) t)) :=
  ⟨unique _,passes _⟩

-- Same three graphs in reverse. The reverse uses a different supplied policy.
def other (t : Phase) : Move (state t) := ⟨active (prv t),3,by revert t; decide +kernel⟩
theorem backwards (t : Phase) : After (other t) (other (prv t)) := by
  constructor
  · funext x y
    revert t x y
    decide +kernel
  · revert t
    decide +kernel

def route (t : Phase) (d : Bool) := if d then nxt t else prv t
def position (t : Phase) (d : Bool) : Nat → Phase
  | 0 => t
  | n+1 => route (position t d n) d
def future (t : Phase) (d : Bool) (n : Nat) :=
  (state (position t d n)).edge
theorem direction {Y : Type} (t : Phase) (tag : Bool → Y) :
    Reads (fun b => ((state t).edge,tag b)) (future t) ↔ tag false ≠ tag true := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  have apart : future t false ≠ future t true := by
    intro same
    have differ : ∀ i, active i ≠ active (prv i) ∧
        (state (prv i)).edge 3 (active i) ≠
        (state (nxt i)).edge 3 (active i) := by decide +kernel
    exact (differ t).2 (congrArg (fun f => f 1 3 (active t)) same)
  constructor
  · exact fun h eq => apart (h _ _ (Prod.ext rfl eq))
  · intro ne x y eq
    have h := (Prod.mk.inj eq).2
    cases x <;> cases y
    · rfl
    · exact (ne h).elim
    · exact (ne h.symm).elim
    · rfl

theorem oneBit (t : Phase) :
    (¬ Reads (fun _ : Bool => (state t).edge) (future t)) ∧
    Reads (fun b : Bool => ((state t).edge,b)) (future t) := by
  refine ⟨?_,(direction t id).mpr (by decide)⟩
  intro h
  have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
  have r := (direction t (fun _ => ())).mp
  apply r _ rfl
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  exact fun x y _ => k x y rfl

def panel (_ : Unit) (q : Bool → Bool) := q false ≠ q true
theorem reusable (t : Phase) (s u : (Bool → Bool) → Prop) :
    ObeliskSearch.SameFuture panel s u ↔
    ((∃ q, Reads (fun b => ((state t).edge,q b)) (future t) ∧ s q) ↔
     (∃ q, Reads (fun b => ((state t).edge,q b)) (future t) ∧ u q)) := by
  have irr : ObeliskSearch.Irredundant panel :=
    fun _ _ ne => False.elim (ne (Subsingleton.elim _ _))
  rw [ObeliskSearch.memory_iff irr]
  simp only [direction]
  exact ⟨fun h => h (),fun h _ => h⟩
end Selector

namespace Selector
abbrev Query := Phase × V7 × V7
def coarse (z : Query) :=
  let g := state z.1
  let a := z.2.1
  let b := z.2.2
  (g.edge a b,quiet g b,count g a,count g b)
def parity (z : Query) := ((shared (state z.1) z.2.1 z.2.2).length % 2 == 0)
def answer (z : Query) := ready (state z.1) z.2.1 z.2.2
def decode (r : Bool × Bool × Nat × Nat) (even : Bool) : Bool :=
  let (legal,q,a,b) := r
  legal && q && ((a == 4 && b == 4 && even) || (a == 5 && b == 3) || (a == 4 && b == 5))

set_option maxHeartbeats 6000000 in
theorem decodeAll : ∀ t a b, answer (t,a,b) =
    decode (coarse (t,a,b)) (parity (t,a,b)) := by decide +kernel

theorem localCost :
    (¬ Reads coarse answer) ∧ Reads (fun z => (coarse z, parity z)) answer := by
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have clash : answer (0,6,3) ≠ answer (0,5,3) := by decide +kernel
    exact clash (h _ _ (by decide +kernel : coarse (0,6,3) = coarse (0,5,3)))
  · rintro ⟨i,a,b⟩ ⟨j,c,d⟩ eq
    obtain ⟨m,n⟩ := Prod.mk.inj eq
    rw [decodeAll,decodeAll,m,n]
end Selector
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Selector.necessity
#print axioms Selector.inheritance
#print axioms Selector.shrinks
#print axioms Selector.alternatives
#print axioms Selector.swapObstruction
#print axioms Selector.onlyEdge
#print axioms Selector.echo
#print axioms Selector.unique
#print axioms Selector.update
#print axioms Selector.passes
#print axioms Selector.returnThree
#print axioms Selector.succession
#print axioms Selector.backwards
#print axioms Selector.direction
#print axioms Selector.oneBit
#print axioms Selector.reusable
#print axioms Selector.decodeAll
#print axioms Selector.localCost
