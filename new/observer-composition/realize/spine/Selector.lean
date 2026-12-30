import Std

/- Finite decision expressions over a countable menu of read-only tests.
   No bound on the case set or on the set of possible leaf codes. -/
namespace Launch
set_option autoImplicit false
variable {X E : Type}

inductive Plan (E : Type) where
  | emit : E → Plan E
  | ask : Nat → Plan E → Plan E → Plan E

def run (p : Nat → Bool) : Plan E → E
  | .emit e => e
  | .ask i l r => if p i then run p r else run p l

def bound : Plan E → Nat
  | .emit _ => 0
  | .ask i l r => max (i+1) (max (bound l) (bound r))

theorem finiteUse (p q : Nat → Bool) (t : Plan E)
    (h : ∀ i, i < bound t → p i = q i) : run p t = run q t := by
  induction t with
  | emit => rfl
  | ask i l r hl hr =>
    simp only [bound] at h
    simp only [run,h i (by omega),hl (fun j hj => h j (by omega)),
      hr (fun j hj => h j (by omega))]

variable (read : X → Nat → Bool) (ok : X → E → Prop)
def Fits (s : X → Prop) : Prop :=
  ∃ t : Plan E, ∀ x, s x → ok x (run (read x) t)

-- A point lies in the closure of every set of counterexamples.
def Obstruction : Prop :=
  ∃ p : Nat → Bool, ∀ e n, ∃ x, (∀ i, i < n → read x i = p i) ∧ ¬ ok x e

def cut (s : X → Prop) (i : Nat) (b : Bool) : X → Prop :=
  fun x => s x ∧ read x i = b

theorem fork (s : X → Prop) (i : Nat)
    (l : Fits read ok (cut read s i false))
    (r : Fits read ok (cut read s i true)) : Fits read ok s := by
  obtain ⟨u,a⟩ := l
  obtain ⟨v,b⟩ := r
  refine ⟨.ask i u v,fun x h => ?_⟩
  cases g : read x i
  · simpa [run,g] using a x ⟨h,g⟩
  · simpa [run,g] using b x ⟨h,g⟩

abbrev Bad := {s : X → Prop // ¬ Fits read ok s}

theorem next (i : Nat) (s : Bad read ok) :
    ∃ b, ¬ Fits read ok (cut read s.val i b) := by
  by_cases h : Fits read ok (cut read s.val i false)
  · exact ⟨true,fun k => s.property (fork read ok s.val i h k)⟩
  exact ⟨false,h⟩

noncomputable def cells (s : Bad read ok) : Nat → Bad read ok
  | 0 => s
  | n+1 => let a := cells s n
           ⟨cut read a.val n (Classical.choose (next read ok n a)),
              Classical.choose_spec (next read ok n a)⟩

noncomputable def path (s : Bad read ok) (i : Nat) : Bool :=
  Classical.choose (next read ok i (cells read ok s i))

theorem nested (s : Bad read ok) (x : X) (n : Nat)
    (h : (cells read ok s n).val x) :
    ∀ i, i < n → read x i = path read ok s i := by
  induction n with
  | zero => intro i hi; omega
  | succ n ih =>
    rw [cells] at h
    intro i hi
    by_cases k : i = n
    · subst i; exact h.2
    exact ih h.1 i (by omega)

theorem obstruction_of_no_plan (h : ¬ Fits read ok (fun _ => True)) :
    Obstruction read ok := by
  let s : Bad read ok := ⟨_,h⟩
  refine ⟨path read ok s,fun e n => ?_⟩
  apply Classical.byContradiction
  intro g
  exact (cells read ok s n).property ⟨.emit e,fun x hx =>
    Classical.byContradiction (fun z => g ⟨x,nested read ok s x n hx,z⟩)⟩

theorem finite_selector : Fits read ok (fun _ => True) ↔ ¬ Obstruction read ok := by
  constructor
  · rintro ⟨t,h⟩ ⟨p,bad⟩
    obtain ⟨x,k,l⟩ := bad (run p t) (bound t)
    rw [←finiteUse (read x) p t k] at l
    exact l (h x trivial)
  · exact fun n => Classical.byContradiction (fun h => n (obstruction_of_no_plan read ok h))

-- This counterexample even has exactly two required outputs.
def tailRead (x i : Nat) : Bool := decide (x ≤ i ∧ x % 2 = 1)
def parity (x : Nat) (e : Bool) := e = decide (x % 2 = 1)

theorem fits_every_cut (n : Nat) : Fits tailRead parity (fun x => x ≤ n) := by
  refine ⟨.ask n (.emit false) (.emit true),fun x h => ?_⟩
  simp [parity,run,tailRead,h]

theorem no_uniform : ¬ Fits tailRead parity (fun _ => True) := by
  rw [finite_selector]
  intro nh
  apply nh
  refine ⟨fun _ => false,fun e n => ?_⟩
  cases e
  · refine ⟨2*n+1,fun i hi => ?_,?_⟩
    · simp [tailRead,show ¬2*n+1 ≤ i by omega]
    · simp [parity,show (2*n+1)%2=1 by omega]
  · refine ⟨0,fun i hi => by simp [tailRead],by simp [parity]⟩
end Launch

#print axioms Launch.finiteUse
#print axioms Launch.fork
#print axioms Launch.nested
#print axioms Launch.obstruction_of_no_plan
#print axioms Launch.finite_selector
#print axioms Launch.fits_every_cut
#print axioms Launch.no_uniform
