import Mathlib.GroupTheory.Perm.Cycle.Basic
import Mathlib.Data.Fintype.Pi

/-! The shortest open-loop list connecting a finite set of records by
transpositions gives a single orbit, in any edge order. -/
set_option autoImplicit false
namespace PacketSweep
open Equiv Equiv.Perm

variable {V : Type} [DecidableEq V]

/-- Read the list in execution order, left to right. -/
def run : List (V × V) → Perm V
  | [] => 1
  | (a,b)::L => run L * swap a b

def diff (L : List (V × V)) (c : V → Bool) (i : Fin L.length) : Bool :=
  c (L.get i).1 ^^ c (L.get i).2

/-- Connectivity in cut form. A labeling silent on every edge is constant. -/
def Connected (L : List (V × V)) : Prop :=
  ∀ c : V → Bool, (∀ i, diff L c i = false) → ∀ x y, c x = c y

variable {L : List (V × V)}

private theorem zeroDiff {c : V → Bool}
    (h : ∀ i, diff L c i = false) : ∀ x, c (run L x) = c x := by
  induction L with
  | nil => intro x; rfl
  | cons e L ih =>
    rcases e with ⟨a,b⟩
    have ab : c a = c b := by
      have h0 : (c a ^^ c b) = false := h 0
      cases ha : c a <;> cases hb : c b <;> simp_all
    have rest : ∀ i, diff L c i = false := fun i => h i.succ
    intro x
    rw [run, Perm.mul_apply, ih rest]
    exact apply_swap_eq_self ab x

/-- Record the root label and all binary differences along the list. -/
def code (root : V) (L : List (V × V)) (c : V → Bool) :=
  (diff L c, c root)

omit [DecidableEq V] in
theorem code_injective (root : V) (hc : Connected L) :
    Function.Injective (code root L) := by
    intro c d h
    have hr : c root = d root := congrArg Prod.snd h
    have he : diff L c = diff L d := congrArg Prod.fst h
    let v (i : V) := c i ^^ d i
    have silent : ∀ i, diff L v i = false := by
      intro i
      have hi := congrFun he i
      simp only [diff,v] at hi ⊢
      generalize c (L.get i).1 = a, c (L.get i).2 = b,
        d (L.get i).1 = s, d (L.get i).2 = t at hi ⊢
      revert hi; cases a <;> cases b <;> cases s <;> cases t <;> decide
    funext x
    have hx := hc v silent x root
    simp only [v,hr,Bool.xor_self] at hx
    cases cx : c x <;> cases dx : d x <;> simp_all

variable [Fintype V]

theorem length_bound (root : V) (hc : Connected L) :
    Fintype.card V ≤ L.length + 1 := by
  have bound := Fintype.card_le_of_injective _ (code_injective root hc)
  apply (Nat.pow_le_pow_iff_right (a := 2) (by decide)).mp
  simpa [pow_succ] using bound

/-- Connected n−1 edges carry every possible pattern of binary differences. -/
theorem allPatterns (root : V) (hc : Connected L) (hn : L.length + 1 = Fintype.card V) :
    Function.Surjective (diff L) := by
  have card : Fintype.card (V → Bool) = Fintype.card ((Fin L.length → Bool) × Bool) := by
    simp [← hn, pow_succ]
  have onto := ((Fintype.bijective_iff_injective_and_card (code root L)).mpr ⟨code_injective root hc,card⟩).2
  intro u
  obtain ⟨c,hc'⟩ := onto (u,false)
  exact ⟨c,congrArg Prod.fst hc'⟩

/-- A fixed labeling of a sweep must agree across its first edge if the
other edges respect a cut separating the two endpoints. -/
private theorem headAgree {a b : V} {c f : V → Bool}
    (hc : c a ≠ c b) (tail : ∀ x, c (run L x) = c x)
    (fixed : ∀ x, f (run ((a,b)::L) x) = f x) : f a = f b := by
  by_contra ne
  let T := run ((a,b)::L)
  have step (x : V) : c (T x) = c (swap a b x) := tail _
  have once : c (T a) ≠ c a := by rw [step, swap_apply_left]; exact hc.symm
  have away (k : ℕ) : c ((T^(k+1)) a) ≠ c a ∧ f ((T^(k+1)) a) = f a := by
    induction k with
    | zero => rw [pow_one]; exact ⟨once,fixed a⟩
    | succ k ih =>
      have xa : (T^(k+1)) a ≠ a := fun h => ih.1 (congrArg c h)
      have xb : (T^(k+1)) a ≠ b := fun h => ne (ih.2.symm.trans (congrArg f h))
      rw [pow_succ', Perm.mul_apply]
      exact ⟨by rw [step, swap_apply_of_ne_of_ne xa xb]; exact ih.1,
             (fixed _).trans ih.2⟩
  have h := (away (orderOf T - 1)).1
  rw [Nat.sub_add_cancel (orderOf_pos T), pow_orderOf_eq_one] at h
  exact h rfl

/-- A useful forest statement. Every two-color invariant of the complete
word is invariant for each individual letter. -/
theorem fixed_each {f : V → Bool} (patterns : Function.Surjective (diff L))
    (fixed : ∀ x, f (run L x) = f x) : ∀ i, diff L f i = false := by
  induction L with
  | nil => intro i; exact Fin.elim0 i
  | cons e L ih =>
    rcases e with ⟨a,b⟩
    let first : Fin (L.length+1) → Bool := Fin.cons (α := fun _ => Bool) true (fun _ => false)
    obtain ⟨c,hc⟩ := patterns first
    have ab : c a ≠ c b := by
      intro eq
      have h : (c a ^^ c b) = true := congrFun hc 0
      simp [eq] at h
    have tail : ∀ i, diff L c i = false := by
      intro i
      have h : diff L c i = first i.succ := congrFun hc i.succ
      simpa [first] using h
    have eq := headAgree ab (zeroDiff tail) fixed
    have reste : Function.Surjective (diff L) := by
      intro values
      obtain ⟨d,hd⟩ := patterns (Fin.cons (α := fun _ => Bool) false values)
      refine ⟨d,funext fun i => ?_⟩
      exact (congrFun hd i.succ).trans (Fin.cons_succ _ _ i)
    have restf : ∀ x, f (run L x) = f x := by
      intro x
      have h := fixed (swap a b x)
      simp only [run, Perm.mul_apply, swap_apply_self] at h
      rw [h]
      exact apply_swap_eq_self eq x
    intro i
    refine Fin.cases ?_ (fun j => ih reste restf j) i
    change (f a ^^ f b) = false
    simp [eq]

/-- The product, in the order supplied, is a single cycle on the entire type. -/
theorem tree_sweep (hc : Connected L) (hn : L.length + 1 = Fintype.card V) :
    (run L).IsCycleOn Set.univ := by
  classical
  refine ⟨Set.bijOn_univ.mpr (run L).bijective, ?_⟩
  intro x _ y _
  let f (z : V) := decide ((run L).SameCycle x z)
  have fixed (z : V) : f (run L z) = f z := by simp [f]
  have h := hc f (fixed_each (allPatterns x hc hn) fixed) y x
  simpa [f, SameCycle.rfl] using h

/-- At every fixed prefix of each repeated sweep, the first n visits give
a bijection from sweep numbers to records, independent of the start. -/
theorem phase_bijective (hc : Connected L) (hn : L.length + 1 = Fintype.card V)
    (P : Perm V) (x : V) :
    Function.Bijective (fun i : Fin (Fintype.card V) => P (((run L)^i.val) x)) := by
  have h : (run L).IsCycleOn ↑(Finset.univ : Finset V) := by
    rw [Finset.coe_univ]
    exact tree_sweep hc hn
  refine (Fintype.bijective_iff_injective_and_card _).mpr ⟨?_, Fintype.card_fin _⟩
  intro i j e
  exact Fin.ext (h.injOn_pow_apply (Finset.mem_univ x)
    (by change i.val < _; simp) (by change j.val < _; simp)
    (P.injective e))

/-- The endpoint condition is necessary at every size. -/
theorem connected_of_sweep (cyc : (run L).IsCycleOn Set.univ) : Connected L := by
  intro f h x y
  obtain ⟨n, hn⟩ := cyc.exists_pow_eq' (Set.finite_univ) (Set.mem_univ x) (Set.mem_univ y)
  rw [← hn]
  clear hn
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ', Perm.mul_apply, zeroDiff h, ← ih]

theorem shortest (hn : L.length + 1 = Fintype.card V) :
    (run L).IsCycleOn Set.univ ↔ Connected L :=
  ⟨connected_of_sweep,fun h => tree_sweep h hn⟩

#print axioms code_injective
#print axioms length_bound
#print axioms allPatterns
#print axioms fixed_each
#print axioms tree_sweep
#print axioms phase_bijective
#print axioms connected_of_sweep
#print axioms shortest
end PacketSweep
