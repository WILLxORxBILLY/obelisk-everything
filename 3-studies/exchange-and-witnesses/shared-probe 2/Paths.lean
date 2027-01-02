import Access
import OneBit
import Recovery

/-! Start with an arbitrary pattern of observed comparisons. No edge, path,
or overlap is promised. The unknown values can be assigned independently.
A single comparison missing from the data is the target. -/
set_option autoImplicit false
namespace SharedProbe.Paths
open Recursive

variable {A V E : Type} {D : A → A → Bool} {g : E → V × V} {s t : V}

inductive Linked (g : E → V × V) (s : V) : V → Prop where
  | here : Linked g s s
  | fwd (e : E) : Linked g s (g e).1 → Linked g s (g e).2
  | rev (e : E) : Linked g s (g e).2 → Linked g s (g e).1

def trace (D : A → A → Bool) (g : E → V × V) (v : V → A) (e : E) :=
  D (v (g e).1) (v (g e).2)

def missing (g : E → V × V) (s t : V) :=
  ∀ e, ¬ ((g e).1 = s ∧ (g e).2 = t) ∧ ¬ ((g e).1 = t ∧ (g e).2 = s)

def exactRead (D : A → A → Bool) (g : E → V × V) (s t : V) :=
  ∃ decode : (E → Bool) → Bool, ∀ v : V → A, decode (trace D g v) = D (v s) (v t)

theorem on_fibres :
    exactRead D g s t ↔ ∀ v w, trace D g v = trace D g w → D (v s) (v t) = D (w s) (w t) := by
  classical
  constructor
  · rintro ⟨f,h⟩ v w e
    rw [← h,← h,e]
  · intro h
    obtain ⟨f,hf⟩ := (Obelisk.recovery_iff_constant_on_fibres (trace D g)
      (fun v => D (v s) (v t))).mpr h
    refine ⟨fun b => if hp : ∃ v, trace D g v = b then f ⟨b,hp⟩ else false, ?_⟩
    intro v
    dsimp only
    rw [dite_eq_left (show ∃ w, trace D g w = trace D g v from ⟨v,rfl⟩)]
    exact hf v

/-- When disconnected, even a record consisting entirely of agreements
has completions with opposite target bits. -/
theorem link_needed (zero : Diag D) {a b : A} (hit : D a b = true)
    (h : exactRead D g s t) : Linked g s t := by
  classical
  apply Classical.byContradiction
  intro nt
  unfold Diag at zero
  let v := fun _ : V => a
  let w := fun x => if Linked g s x then a else b
  have read : trace D g v = trace D g w := by
    funext i
    have iff : Linked g s (g i).1 ↔ Linked g s (g i).2 :=
      ⟨Linked.fwd i,Linked.rev i⟩
    by_cases z : Linked g s (g i).1
    · simp [trace,v,w,z,iff.mp z]
    · simp [trace,v,w,z,mt iff.mpr z,zero]
  have e := on_fibres.mp h v w read
  simp [v,w,Linked.here,nt,zero,hit] at e

/-- Collapse all intermediate positions to one arbitrary value. If the
edge is absent the entire record depends only on the two incident bits. -/
theorem join_needed (sym : Sym D) (zero : Diag D) (st : s ≠ t)
    (absent : missing g s t) (h : exactRead D g s t) : ∃ f, OneBit.Joins D f := by
  classical
  obtain ⟨read,hr⟩ := h
  let code := fun (i j : Bool) (e : E) =>
    if (g e).1 = (g e).2 then false
    else if (g e).1 = s ∨ (g e).2 = s then i
    else if (g e).1 = t ∨ (g e).2 = t then j else false
  refine ⟨fun i j => read (code i j), ?_⟩
  intro x y z
  let v := fun k => if k = s then x else if k = t then z else y
  have eq : code (D x y) (D y z) = trace D g v := by
    funext e
    have no := absent e
    have hxy := sym y x
    have hzy := sym z y
    have hx := zero x
    have hy := zero y
    have hz := zero z
    simp only [code,trace,v]
    grind
  change read (code (D x y) (D y z)) = D x z
  rw [eq,hr]
  simp [v,Ne.symm st]

theorem link_enough {b : A → Bool} (h : ∀ x y, D x y = xor (b x) (b y))
    (walk : Linked g s t) : exactRead D g s t := by
  apply on_fibres.mpr
  intro v w e
  have across (i j k l m n : Bool) (u : xor i j = xor k l) (r : xor j m = xor l n) :
      xor i m = xor k n := by
    revert u r
    cases i <;> cases j <;> cases k <;> cases l <;> cases m <;> cases n <;> decide
  induction walk with
  | here => simp [h]
  | fwd i _ ih =>
    have r := congrFun e i
    simp only [trace,h] at ih r ⊢
    exact across _ _ _ _ _ _ ih r
  | rev i _ ih =>
    have r := congrFun e i
    simp only [trace,h] at ih r ⊢
    rw [Bool.xor_comm (b (v (g i).1)),Bool.xor_comm (b (w (g i).1))] at r
    exact across _ _ _ _ _ _ ih r

theorem classification (sym : Sym D) (zero : Diag D) {a b : A} (hit : D a b = true)
    (st : s ≠ t) (absent : missing g s t) :
    exactRead D g s t ↔ Linked g s t ∧ ∃ c : A → Bool, ∀ x y, D x y = xor (c x) (c y) := by
  constructor
  · intro h
    exact ⟨link_needed zero hit h, (OneBit.binary_cut_iff zero hit).mp
      (join_needed sym zero st absent h)⟩
  · rintro ⟨walk,c,h⟩
    exact link_enough h walk

end SharedProbe.Paths
#print axioms SharedProbe.Paths.on_fibres
#print axioms SharedProbe.Paths.link_needed
#print axioms SharedProbe.Paths.join_needed
#print axioms SharedProbe.Paths.link_enough
#print axioms SharedProbe.Paths.classification
