import Obelisk
import ForceDictionary
import Reconstruction
set_option autoImplicit false
namespace Direction
open Reconstruction ObeliskFundamental ObeliskDictionary
variable {V : Type} [DecidableEq V] {G : Graph V}

-- F15 applied to F18. The two cases are already Move G in Reconstruction.
theorem changed (e : Move G) (k : V) (ks : k ≠ e.src) (kd : k ≠ e.dst) :
    Reconstruction.turn G.edge e e.dst k = (G.edge e.dst k ^^ G.edge e.src k) ∧
    Reconstruction.turn G.edge (rev e) e.dst k = G.edge e.dst k := by
  simp [Reconstruction.turn, rev, Ne.symm kd, ks, Ne.symm (distinct e)]

theorem fixed (e : Move G)
    (off : ∀ k, k ≠ e.src → k ≠ e.dst → G.edge e.src k = false) :
    Reconstruction.turn G.edge e = G.edge := by
  have h : ∀ k, k ≠ e.dst → G.edge e.src k = false := by
    intro k ne
    by_cases eq : k = e.src
    · rw [eq,G.loop]
    exact off k eq ne
  funext x y
  unfold Reconstruction.turn
  split
  · subst y; exact (G.loop x).symm
  · rename_i n
    split
    · rename_i z; subst x; simp [h y (Ne.symm n)]
    · split
      · rename_i z; subst y; simp [h x n]
      · rfl

-- No extra input beyond the current graph and the undirected contact.
theorem both_directions (e : Move G) :
    Reconstruction.turn G.edge e = Reconstruction.turn G.edge (rev e) ↔
    ∀ k, k ≠ e.src → k ≠ e.dst → G.edge e.src k = false ∧ G.edge e.dst k = false := by
  constructor
  · intro eq k ks kd
    have p := changed e k ks kd
    have q := changed (rev e) k kd ks
    have a := (p.1.symm.trans (congrFun (congrFun eq e.dst) k)).trans p.2
    have b := (q.1.symm.trans (congrFun (congrFun eq.symm e.src) k)).trans q.2
    change (G.edge e.src k ^^ G.edge e.dst k) = G.edge e.src k at b
    cases u : G.edge e.src k <;> cases v : G.edge e.dst k <;> simp_all
  · intro h
    exact (fixed e fun k s d => (h k s d).1).trans
      (fixed (rev e) fun k d s => (h k s d).2).symm

-- For all positive ordered contacts. ObeliskFundamental.Reads only concerns attained records.
theorem record_alone (g : Graph V) :
    ObeliskFundamental.Reads (fun _ : Move g => g.edge) (fun e => Reconstruction.turn g.edge e) ↔
    ∀ e : Move g, ∀ k, k ≠ e.src → k ≠ e.dst → g.edge e.src k = false := by
  rw [fibre_iff]
  constructor
  · intro h e k ks kd
    exact ((both_directions e).mp (h e (rev e) rfl) k ks kd).1
  · intro h e f _
    exact (fixed e (h e)).trans (fixed f (h f)).symm

-- An additional record has to distinguish the directions exactly in this case.
theorem one_bit {Z : Type} (e : Move G)
    (diff : Reconstruction.turn G.edge e ≠ Reconstruction.turn G.edge (rev e))
    (r : Bool → Z) :
    ObeliskFundamental.Reads r (fun b => Reconstruction.turn G.edge (if b then rev e else e)) ↔
    r false ≠ r true := by
  rw [fibre_iff]
  constructor
  · exact fun h same => diff (h false true same)
  · intro h x y eq
    cases x <;> cases y
    · rfl
    · exact (h eq).elim
    · exact (h eq.symm).elim
    · rfl

-- F18 (profile, retaining the turned value only), arbitrary D satisfying symmetry.
theorem turned_profile {U : Type} (D : U → U → Bool) (sym : Sym D)
    (a x : Term U) (pos : pair D a x = true) :
    Same D (ObeliskFundamental.turn D a x) (ObeliskFundamental.turn D x a) := by
  intro i
  rw [pair_turn, pair_turn, pair_sym sym x a, pos]
  simp [Bool.xor_comm]

-- The original observable against x detects which named slot was turned.
theorem slot {U : Type} (D : U → U → Bool) (a x : Term U) (pos : pair D a x = true) :
    pair D (ObeliskFundamental.turn D a x) x ≠ pair D x x := by
  rw [pair_turn,pos]
  cases pair D x x <;> decide

-- The two direction tests in the four-port example.
def path : Graph (Fin 4) where
  edge i j := decide (i.val + 1 = j.val ∨ j.val + 1 = i.val)
  symm := by decide
  loop := by decide
def middle : Move path := ⟨1,2,rfl⟩
theorem split :
    Reconstruction.turn path.edge middle 0 2 = true ∧
    Reconstruction.turn path.edge (rev middle) 0 2 = false ∧
    ¬ ObeliskFundamental.Reads (fun _ : Move path => path.edge) (fun m => Reconstruction.turn path.edge m) := by
  refine ⟨rfl,rfl,?_⟩
  exact collision_refutes (x := middle) (y := rev middle) rfl
    (fun h => Bool.noConfusion (show true = false from congrFun (congrFun h 0) 2))

-- Formula results are determined even if one retains only reads occurring in the term.
def agrees {k : Nat} (x y : Fin k → Bool) : Formula k → Prop
  | .bit _ => True
  | .read i => x i = y i
  | .other f g | .change f g => agrees x y f ∧ agrees x y g

theorem formula {k : Nat} (x y : Fin k → Bool) (f : Formula k)
    (h : agrees x y f) : f.eval x = f.eval y := by
  induction f with
  | bit => rfl
  | read => exact h
  | other f g u v => simp only [Formula.eval, u h.1, v h.2]
  | change f g u v => simp only [Formula.eval, u h.1, v h.2]

-- F22. Any admitted pair of words with the same labels, including permission bits.
theorem all_lengths {S A Z L : Type} {m : Machine S A} {r : S → Z} {label : A → L}
    (ok : Reusable m r label) (u v : List A) (same : u.map label = v.map label)
    (s t : S) (eq : r s = r t) : r (m.run s u) = r (m.run t v) := by
  induction u generalizing v s t with
  | nil => cases v with
    | nil => exact eq
    | cons => simp at same
  | cons a u ih => cases v with
    | nil => simp at same
    | cons b v =>
      simp only [List.map_cons,List.cons.injEq] at same
      exact ih v same.2 _ _ (ok s t a b eq same.1).2
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Games.Agent.shareOne_unique
#print axioms ObeliskDictionary.evalCovers_sound_complete
#print axioms changed
#print axioms fixed
#print axioms both_directions
#print axioms record_alone
#print axioms one_bit
#print axioms turned_profile
#print axioms slot
#print axioms split
#print axioms formula
#print axioms all_lengths
-- Read the support of the existing ForceVal constructors (F16).
def occurs : ForceVal → Bool → Prop
  | .infeasible, _ => False
  | .forcedFalse _, b => b = false
  | .forcedTrue _, b => b = true
  | .free _ _, _ => True

theorem observed (a : ForceVal) (i : Nat) (x b : Bool) :
    occurs (a.observe i x) b ↔ occurs a b ∨ x = b := by
  cases a <;> cases x <;> cases b <;> simp [ForceVal.observe, occurs]

theorem force_support {n : Nat} {R : Type} [DecidableEq R]
    (r : Fin n → R) (w : R) (q : Fin n → Bool) (b : Bool) :
    occurs (evalForce r w q) b ↔ ∃ i, r i = w ∧ q i = b := by
  let step := fun (a : ForceVal) (i : Fin n) =>
    if r i = w then a.observe i.val (q i) else a
  have loop : ∀ (l : List (Fin n)) (a : ForceVal),
      occurs (l.foldl step a) b ↔ occurs a b ∨ ∃ i ∈ l, r i = w ∧ q i = b := by
    intro l
    induction l with
    | nil => simp
    | cons i l ih =>
      intro a
      rw [List.foldl_cons,ih]
      have add : occurs (step a i) b ↔ occurs a b ∨ r i = w ∧ q i = b := by
        by_cases hit : r i = w <;> simp [step,hit,observed]
      rw [add]
      simp only [List.mem_cons]
      grind
  change occurs ((List.finRange n).foldl step .infeasible) b ↔ _
  rw [loop]
  simp [occurs]

-- The witness in Both.obl at the probe AC. The two rows are ordered BC, CB.
def ac (i : Fin 2) := Reconstruction.turn path.edge
    (if i.val = 0 then middle else rev middle) 0 2
theorem concrete_force :
    evalForce (fun _ => path.edge 1 2) true ac = .free 1 0 ∧
    evalForce (fun i => i.val) 0 ac = .forcedTrue 0 ∧
    evalForce (fun i => i.val) 1 ac = .forcedFalse 1 := by
  decide +kernel
#print axioms observed
#print axioms force_support
#print axioms concrete_force
-- F15 and F16 for an arbitrary collection of cases, without assuming a step function.
-- Every record in U must occur. No default outcome is imposed on empty fibres.
theorem exactly_one {X R T : Type} (W : X → R) (q : X → T) (U : R → Prop)
    (within : ∀ x, U (W x)) :
    (∀ w, U w → ∃ b, (∃ x, W x = w ∧ q x = b) ∧ ∀ c, (∃ y, W y = w ∧ q y = c) → c = b) ↔
      ((∀ w, U w → ∃ x, W x = w) ∧ ObeliskFundamental.Reads W q) := by
  constructor
  · intro h
    constructor
    · intro w hw
      obtain ⟨_,⟨x,hx,_⟩,_⟩ := h w hw
      exact ⟨x,hx⟩
    · apply (fibre_iff W q).mpr
      intro x y eq
      obtain ⟨b,_,only⟩ := h (W x) (within x)
      exact (only _ ⟨x,rfl,rfl⟩).trans (only _ ⟨y,eq.symm,rfl⟩).symm
  · rintro ⟨occ,read⟩ w h
    obtain ⟨x,hx⟩ := occ w h
    refine ⟨q x,⟨x,hx,rfl⟩,?_⟩
    rintro b ⟨z,hz,rfl⟩
    exact (fibre_iff W q).mp read z x (hz.trans hx.symm)

-- The precise implication of a unique junction in the guarded port model.
theorem common {P : Type} (a b : Obelisk.Games.Agent P) (h : a.ShareOne b) :
    ∃ p, (a.Has p ∧ b.Has p) ∧ ∀ q, (a.Has q ∧ b.Has q) → q = p := by
  obtain ⟨p,hp⟩ := h.1
  exact ⟨p,hp,fun q hq => Obelisk.Games.Agent.shareOne_unique a b h.2 q p hq hp⟩
#print axioms exactly_one
#print axioms common
end Direction
