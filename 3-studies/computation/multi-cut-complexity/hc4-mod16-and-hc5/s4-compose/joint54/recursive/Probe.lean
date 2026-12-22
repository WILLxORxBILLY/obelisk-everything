import Obelisk
import ObeliskV6.Analysis.Record.PanelCost
open ObeliskV6.Analysis.Information.SignCircuitCut
open Obelisk.BinarySign
namespace RecCost
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.crossing_eq_and
variable {X : Type}
abbrev Bit (X : Type) := X → Bool
abbrev Bank (X : Type) := Set (Bit X)
def cross (a b : Bit X) : Bit X := fun x => crossing (a x) (b x)
def add (a b : Bit X) : Bit X := fun x => a x ^^ b x
inductive Free (V : Bank X) : Bit X → Prop
| raw {a} : a ∈ V → Free V a
| const (b : Bool) : Free V (fun _ => b)
| plus {a b} : Free V a → Free V b → Free V (add a b)

-- Simultaneous targets. No copying or partition charge.
def Build : Nat → Bank X → Bank X → Prop
| 0, V, T => ∀ t ∈ T, Free V t
| k+1, V, T => ∃ a b, Free V a ∧ Free V b ∧ Build k (insert (cross a b) V) T

variable {V U T : Bank X} {k : Nat}
theorem transfer (h : ∀ u ∈ U, Free V u) {f} (p : Free U f) : Free V f := by
  induction p with
  | raw e => exact h _ e
  | const b => exact .const b
  | plus _ _ i j => exact .plus i j

theorem move (h : ∀ u ∈ U, Free V u) (p : Build k U T) : Build k V T := by
  induction k generalizing V U with
  | zero => exact fun t ht => transfer h (p t ht)
  | succ k ih =>
    obtain ⟨a,b,ha,hb,r⟩ := p
    refine ⟨a,b,transfer h ha,transfer h hb,ih ?_ r⟩
    intro u hu
    rcases Set.mem_insert_iff.mp hu with rfl | hu
    · exact .raw (Set.mem_insert _ _)
    · exact transfer (fun _ hx => .raw (Set.mem_insert_of_mem _ hx)) (h _ hu)

theorem pad (p : Build k V T) : Build (k+1) V T :=
  ⟨_,_,.const false,.const false,move (fun _ hx => .raw (Set.mem_insert_of_mem _ hx)) p⟩

variable {m n : Nat}
def wires (w : X → Fin m → Bool) : Bank X := Set.range (fun i x => w x i)
def run (w : X → Fin m → Bool) (p : Prog m n) := fun x => evalProg p (w x)
theorem runTrans {l : Nat} (w : X → Fin m → Bool) (P : Prog m n) (Q : Prog n l) :
    run w (P.trans Q) = run (run w P) Q := funext fun x => evalProg_trans P Q (w x)
theorem cross_eq (a b : Bit X) : cross a b = fun x => a x && b x :=
  funext fun x => crossing_eq_and (a x) (b x)
theorem retain {w : X → Fin m → Bool} (p : Prog m n) :
    wires w ⊆ wires (run w p) := by
  rintro _ ⟨i,rfl⟩
  exact ⟨⟨i.val,lt_of_lt_of_le i.isLt p.le⟩,funext fun x => evalProg_prefix p (w x) i⟩

theorem appendGate (w : X → Fin m → Bool) (g : Gate m) :
    (fun x => evalGate (w x) g) ∈ wires (run w (.cons g (.nil _))) :=
  ⟨Fin.last _,funext fun _ => snocWire_last _ _⟩

theorem emit {w : X → Fin m → Bool} (h : V ⊆ wires w) {f} (p : Free V f) :
    ∃ n, ∃ P : Prog m n, P.changeCount = 0 ∧ f ∈ wires (run w P) := by
  induction p generalizing m with
  | raw hx => exact ⟨_,.nil _,rfl,h hx⟩
  | const b => exact ⟨_,.cons (.const b) (.nil _),rfl,appendGate _ (.const b)⟩
  | @plus a b _ _ i j =>
    obtain ⟨_,P,hP,r⟩ := i h
    obtain ⟨_,Q,hQ,s⟩ := j (h.trans (retain P))
    obtain ⟨u,hu⟩ := retain Q r
    obtain ⟨v,hv⟩ := s
    refine ⟨_,P.trans (Q.trans (.cons (.other u v) (.nil _))),by simp [hP,hQ,Prog.changeCount],?_⟩
    rw [← hu,← hv]
    simp only [runTrans]
    exact appendGate (run (run w P) Q) (.other u v)

theorem compile {w : X → Fin m → Bool} (h : V ⊆ wires w) (p : Build k V T) :
    ∃ n, ∃ P : Prog m n, P.changeCount = k ∧ ∀ t ∈ T, Free (wires (run w P)) t := by
  induction k generalizing m V with
  | zero => exact ⟨_,.nil _,rfl,fun t ht => transfer (fun _ hx => .raw (h hx)) (p t ht)⟩
  | succ k ih =>
    obtain ⟨a,b,ha,hb,r⟩ := p
    obtain ⟨_,P,hP,s⟩ := emit h ha
    obtain ⟨_,Q,hQ,t⟩ := emit (h.trans (retain P)) hb
    obtain ⟨u,hu⟩ := retain Q s
    obtain ⟨v,hv⟩ := t
    let G := Prog.cons (.change u v) (.nil _)
    have incl : insert (cross a b) V ⊆ wires (run (run (run w P) Q) G) := by
      apply Set.insert_subset
      · rw [← hu,← hv]
        simp only [cross_eq]
        exact appendGate (run (run w P) Q) (.change u v)
      · exact ((h.trans (retain P)).trans (retain Q)).trans (retain G)
    obtain ⟨_,R,hR,out⟩ := ih incl r
    refine ⟨_,P.trans (Q.trans (G.trans R)),by simp [hP,hQ,hR,G,Prog.changeCount, Nat.add_comm],?_⟩
    simpa only [runTrans] using out

theorem decompile (P : Prog m n) (w : X → Fin m → Bool)
    (out : ∀ t ∈ T, Free (wires (run w P)) t) : Build P.changeCount (wires w) T := by
  induction P with
  | nil => exact out
  | @cons m n g rest ih =>
    have r := ih (fun x => snocWire (w x) (evalGate (w x) g)) out
    have ext (D : Bank X) (h : wires w ⊆ D)
        (hg : Free D (fun x => evalGate (w x) g)) : Build rest.changeCount D T := by
      refine move ?_ r
      rintro _ ⟨i,rfl⟩
      by_cases hi : i.val < m
      · simp only [snocWire,dite_eq_left hi]
        exact .raw (h ⟨⟨i.val,hi⟩,rfl⟩)
      · simp only [snocWire,dite_eq_right hi]
        exact hg
    cases g with
    | const b => exact ext _ (Set.Subset.refl _) (.const b)
    | other i j => exact ext _ (Set.Subset.refl _) (.plus (.raw ⟨i,rfl⟩) (.raw ⟨j,rfl⟩))
    | change i j =>
      refine ⟨_,_,.raw ⟨i,rfl⟩,.raw ⟨j,rfl⟩,ext _ (Set.subset_insert _ _) ?_⟩
      apply Free.raw
      simp only [cross_eq,evalGate,changeOp]
      exact Set.mem_insert _ _

theorem complete (w : X → Fin m → Bool) (b : Bit X) :
    Build k (wires w) {b} ↔ ∃ n, ∃ P : Prog m n, P.changeCount ≤ k ∧ b ∈ wires (run w P) := by
  constructor
  · intro h
    obtain ⟨_,P,u,v⟩ := compile (Set.Subset.refl _) h
    obtain ⟨_,Q,s,t⟩ := emit (Set.Subset.refl _) (v b rfl)
    exact ⟨_,P.trans Q,by simp [u,s],by simpa only [runTrans] using t⟩
  · rintro ⟨_,P,h,r⟩
    have base := decompile (T := {b}) P w (by rintro _ rfl; exact .raw r)
    exact Nat.le_induction base (fun _ _ => pad) _ h

-- Recursive obstruction. The witness at a leaf may depend on the whole path.
def Block : Nat → Bank X → Bank X → Prop
| 0, V, T => ∃ t ∈ T, ¬ Free V t
| k+1, V, T => ∀ a b, Free V a → Free V b → Block k (insert (cross a b) V) T
theorem dual : Block k V T ↔ ¬ Build k V T := by
  induction k generalizing V with
  | zero => simp [Block,Build]
  | succ k ih => simp only [Block,Build,ih,not_exists,not_and]
theorem split_last : Build (k+1) V T ↔
    ∃ U, Build k V U ∧ ∃ a b, a ∈ U ∧ b ∈ U ∧ ∀ t ∈ T, Free (insert (cross a b) U) t := by
  induction k generalizing V with
  | zero =>
    constructor
    · rintro ⟨a,b,p,q,h⟩
      exact ⟨{f | Free V f},fun _ e => e,a,b,p,q,
        fun t ht => transfer (fun f e => by
          rcases Set.mem_insert_iff.mp e with rfl|e
          · exact .raw (Set.mem_insert _ _)
          · exact .raw (Set.mem_insert_of_mem _ (show Free V f from .raw e))) (h t ht)⟩
    · rintro ⟨U,g,a,b,p,q,h⟩
      refine ⟨a,b,g a p,g b q,fun t ht => transfer ?_ (h t ht)⟩
      intro f e
      rcases Set.mem_insert_iff.mp e with rfl|e
      · exact .raw (Set.mem_insert _ _)
      · exact transfer (fun _ y => .raw (Set.mem_insert_of_mem _ y)) (g f e)
  | succ k ih =>
    constructor
    · rintro ⟨a,b,p,q,h⟩
      obtain ⟨U,u,v⟩ := ih.mp h
      exact ⟨U,⟨a,b,p,q,u⟩,v⟩
    · rintro ⟨U,⟨a,b,p,q,h⟩,v⟩
      exact ⟨a,b,p,q,ih.mpr ⟨U,h,v⟩⟩

theorem exampleAND : Build 1 ({Prod.fst,Prod.snd} : Bank (Bool × Bool))
    {fun t => t.1 && t.2} := by
  refine ⟨Prod.fst,Prod.snd,.raw (by simp),.raw (by simp),?_⟩
  rw [cross_eq]
  intro t ht
  exact .raw (Set.mem_insert_iff.mpr (.inl ht))
#print axioms transfer
#print axioms move
#print axioms pad
#print axioms runTrans
#print axioms cross_eq
#print axioms retain
#print axioms appendGate
#print axioms emit
#print axioms compile
#print axioms decompile
#print axioms complete
#print axioms dual
#print axioms split_last
#print axioms exampleAND
