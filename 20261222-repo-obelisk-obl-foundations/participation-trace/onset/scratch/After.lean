import Trace
open Reconstruction
namespace After
abbrev Col := Bool × Bool
def join (a b : Col) : Col := (a.1 ^^ b.1, a.2 ^^ b.2)
def pair (a b : Col) := (a.1 && b.2) ^^ (a.2 && b.1)
theorem left : ∀ a b c : Col, pair (join a b) c = (pair a c ^^ pair b c) := by
  rintro ⟨a,b⟩ ⟨c,d⟩ ⟨e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide
theorem right : ∀ a b c : Col, pair c (join a b) = (pair c a ^^ pair b c) := by
  rintro ⟨a,b⟩ ⟨c,d⟩ ⟨e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide
theorem zero : ∀ a : Col, pair a a = false := by
  rintro ⟨a,b⟩
  cases a <;> cases b <;> decide
variable {V : Type}
def Low (r : Rel V) := ∃ p : V → Col, ∀ x y, r x y = pair (p x) (p y)
theorem rename {W : Type} (f : W → V) {r : Rel V} (h : Low r) :
    Low (fun x y => r (f x) (f y)) := by
  obtain ⟨p,hp⟩ := h
  exact ⟨fun x => p (f x), fun _ _ => hp _ _⟩
variable [DecidableEq V] {G : Graph V}
theorem forward (r : Rel V) (e : Move G) (h : Low r) : Low (turn r e) := by
  obtain ⟨p,hp⟩ := h
  refine ⟨fun x => if x = e.dst then join (p x) (p e.src) else p x, ?_⟩
  intro x y
  by_cases d : x = y
  · subst y
    simp only [turn,ite_true,zero]
  by_cases a : x = e.dst
  · subst x
    simp [turn,d,Ne.symm d,hp,left]
  by_cases b : y = e.dst <;> simp [turn,a,b,d,hp,right]

theorem invariant (r : Rel V) (e : Move G) (diag : ∀ x, r x x = false) :
    Low (turn r e) ↔ Low r := by
  refine ⟨fun h => ?_,forward r e⟩
  have back := forward _ e h
  rw [Implicit.twostep r diag e] at back
  exact back

inductive Future {W : Type} [DecidableEq W] : Rel W → Rel W → Prop where
  | start (r) : Future r r
  | next {r s} {H : Graph W} (prior : Future r s) (eq : s = H.edge)
      (e : Move H) : Future r (turn s e)

theorem stable {r s : Rel V} (h : Future r s) : Low s ↔ Low r := by
  induction h with
  | start => exact Iff.rfl
  | next _ eq e ih =>
    subst_vars
    exact (invariant _ e (Graph.loop _)).trans ih
end After

namespace After
def post (newRoute : Bool) (x y : Fin 6) : Bool :=
  let rows := if newRoute then [40,40,40,23,40,23] else [36,36,43,20,40,23]
  (rows[x.val]!).testBit y.val

theorem positive : Low (post true) := by
  refine ⟨fun i => if i.val = 3 ∨ i.val = 5 then (true,false) else (false,true),?_⟩
  decide

theorem obstruction (a b c d : Col) (ab : pair a b = true)
    (ac : pair a c = false) (ad : pair a d = false) (cd : pair c d = true) : False := by
  rcases a with ⟨x,y⟩
  rcases c with ⟨u,v⟩
  rcases d with ⟨s,t⟩
  cases x <;> cases y <;> cases u <;> cases v <;> cases s <;> cases t <;>
    simp [pair] at ab ac ad cd

theorem negative : ¬ Low (post false) := by
  rintro ⟨p,h⟩
  apply obstruction (p 0) (p 2) (p 3) (p 4) <;> rw [← h] <;> decide

structure Run where
  bit : Bool
  final : Rel (Fin 6)
  legal : Future (post bit) final

theorem present (s : Run) : Low s.final ↔ s.bit = true := by
  rw [stable s.legal]
  cases s.bit <;> simp [positive,negative]

theorem recover : Reads (fun s : Run => Low s.final) Run.bit := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y eq
  have t := (present x).symm.trans ((iff_of_eq eq).trans (present y))
  cases h : x.bit <;> cases g : y.bit <;> simp_all
end After
#print axioms After.stable
#print axioms After.recover

namespace After
def seedRows : Rel (Fin 7) := fun x y =>
  ([74,85,74,85,42,80,47][x.val]!).testBit y.val
def seed : Graph (Fin 7) := ⟨seedRows,by decide,by decide⟩
def setup : Move seed := ⟨1,0,by decide⟩
def readyRows := turn seed.edge setup
def ready : Graph (Fin 7) := ⟨readyRows,by decide,by decide⟩
def choice (b : Bool) : Move ready :=
  if b then ⟨0,2,by decide⟩ else ⟨0,1,by decide⟩
theorem opened : seed.edge 0 2 = false ∧ ready.edge 0 2 = true ∧
    seed.edge 0 1 = true ∧ ready.edge 0 1 = true := by decide
theorem excise : ∀ (b : Bool) (i j : Fin 6),
    turn ready.edge (choice b) i.succ j.succ = post b i j := by decide
end After
#print axioms After.excise
