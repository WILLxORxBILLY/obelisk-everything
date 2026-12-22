import Std
/- Predictive equivalence for a finite universe of additions.
   This argument needs no monotonicity of the observable. -/
namespace Record
set_option autoImplicit false
variable {X V : Type}
abbrev Menu (X : Type) := X → Prop
def join (s t : Menu X) : Menu X := fun x => s x ∨ t x
def single (x : X) : Menu X := fun y => y = x
def sub (s t : Menu X) := ∀ x, s x → t x

variable (b : Menu X → V)
def same (s t : Menu X) := ∀ u, b (join s u) = b (join t u)
def close (s : Menu X) : Menu X := fun x => same b s (join s (single x))

theorem assoc (s t u : Menu X) : join (join s t) u = join s (join t u) := by
  funext x
  exact propext or_assoc

theorem absorb {s t : Menu X} (h : sub t s) : join s t = s := by
  funext x
  exact propext ⟨fun z => Or.elim z id (h x), Or.inl⟩

theorem extens (s : Menu X) : sub s (close b s) := by
  intro x hx u
  rw [absorb (s:=s) (t:=single x) (by intro y hy; change y=x at hy; exact hy.symm ▸ hx)]

theorem congr {s t : Menu X} (h : same b s t) (v : Menu X) :
    same b (join s v) (join t v) := by
  intro u
  rw [assoc, assoc, h]

theorem respects {s t : Menu X} (h : same b s t) : close b s = close b t := by
  funext x
  apply propext
  constructor
  · intro g u
    exact (h u).symm.trans ((g u).trans (congr b h (single x) u))
  · intro g u
    exact (h u).trans ((g u).trans (congr b h (single x) u).symm)

def add (s : Menu X) : List X → Menu X
  | [] => s
  | x :: xs => join (add s xs) (single x)

theorem add_spec (s : Menu X) (xs : List X) (x : X) :
    add s xs x ↔ s x ∨ x ∈ xs := by
  induction xs with
  | nil => simp [add]
  | cons y ys ih =>
    simp only [add, join, single, List.mem_cons, ih]
    exact ⟨fun h => by rcases h with (a|a)|a; exact .inl a; exact .inr (.inr a); exact .inr (.inl a),
      fun h => by rcases h with a|a|a; exact .inl (.inl a); exact .inr a; exact .inl (.inr a)⟩

theorem many (s : Menu X) (xs : List X) (h : ∀ x ∈ xs, close b s x) :
    same b s (add s xs) := by
  induction xs with
  | nil => exact fun _ => rfl
  | cons y ys ih =>
    have j := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    intro u
    exact (h y (by simp) u).trans (congr b j (single y) u)

variable (finite : ∀ s : Menu X, ∃ xs : List X, ∀ x, s x ↔ x ∈ xs)
include finite

theorem sound (s : Menu X) : same b s (close b s) := by
  obtain ⟨xs,h⟩ := finite (close b s)
  have he : add s xs = close b s := by
    funext x
    apply propext
    rw [add_spec, ← h]
    exact ⟨fun z => z.elim (extens b s x) id, Or.inr⟩
  rw [← he]
  exact many b s xs (fun x hx => (h x).mpr hx)

theorem complete (s t : Menu X) : same b s t ↔ close b s = close b t := by
  refine ⟨respects b, ?_⟩
  intro h u
  exact (sound b finite s u).trans (h.symm ▸ (sound b finite t u).symm)

theorem update (s t : Menu X) :
    close b (join (close b s) t) = close b (join s t) :=
  (respects b (congr b (sound b finite s) t)).symm

theorem necessary {R : Type} (code : Menu X → R) (read : R → Menu X → V)
    (correct : ∀ s t, read (code s) t = b (join s t))
    (s t : Menu X) (e : code s = code t) : close b s = close b t := by
  apply (complete b finite s t).mp
  intro u
  rw [← correct, ← correct, e]

end Record
#print axioms Record.complete
#print axioms Record.update
#print axioms Record.necessary
