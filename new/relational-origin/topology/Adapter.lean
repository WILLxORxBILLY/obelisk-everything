import Std

/- A site has two presentations differing by its fixed hit actor.
Marks here indicate which presentation is current, not past occurrence. -/
namespace Adapter
variable {D I : Type} [DecidableEq I]
abbrev Slots (I : Type) := I → Bool
def toggle (i : Option I) (s : Slots I) : Slots I :=
  fun k => s k ^^ decide (i = some k)
def applyStep (f : D → D) (pay : D → Option I) (z : D × Slots I) :=
  (f z.1, toggle (pay z.1) z.2)

theorem twice (i : Option I) (s : Slots I) : toggle i (toggle i s) = s := by
  funext k; simp [toggle,Bool.xor_assoc]
theorem undo (f g : D → D) (pay : D → Option I) (rev : ∀ d, g (f d) = d)
    (z : D × Slots I) :
    let w := applyStep f pay z
    (g w.1,toggle (pay (g w.1)) w.2) = z := by
  simp [applyStep,rev,twice]

def execute (pay : D → Option I) : List D → Slots I → Slots I
 | [],s => s
 | d::ds,s => execute pay ds (toggle (pay d) s)
def parity (pay : D → Option I) (k : I) : List D → Bool
 | [] => false
 | d::ds => decide (pay d = some k) ^^ parity pay k ds

theorem holonomy (pay : D → Option I) (ds : List D) (s : Slots I) (k : I) :
    execute pay ds s k = (s k ^^ parity pay k ds) := by
  induction ds generalizing s with
  | nil => simp [execute,parity]
  | cons d ds ih =>
    rw [execute,ih,parity]
    simp only [toggle,Bool.xor_assoc]

theorem restored (pay : D → Option I) (ds : List D) (s : Slots I) :
    execute pay ds s = s ↔ ∀ k, parity pay k ds = false := by
  constructor
  · intro h k
    have p := holonomy pay ds s k
    rw [h] at p
    cases t : parity pay k ds <;> cases r : s k <;> simp_all
  · intro h
    funext k
    rw [holonomy,h]
    simp
theorem twoTours (pay : D → Option I) (ds : List D) (s : Slots I) :
    execute pay ds (execute pay ds s) = s := by
  funext k
  rw [holonomy,holonomy]
  simp [Bool.xor_assoc]

-- A trusted per-commit before/after difference detects the exact address.
theorem active (s : Slots I) (i : Option I) (k : I) :
    s k ≠ toggle i s k ↔ i = some k := by
  by_cases e : i = some k <;> cases h : s k <;> simp [toggle,e,h]

-- Abstract single-hit sparse adapter, with the actual XOR aggregation.
def collect (pulse : I → Nat) (s t : Slots I) : List I → Nat
 | [] => 0
 | i::is => (if s i = t i then 0 else pulse i) ^^^ collect pulse s t is
theorem silent (pulse : I → Nat) (s : Slots I) (is : List I)
    (p : Option I) (absent : ∀ k ∈ is, p ≠ some k) :
    collect pulse s (toggle p s) is = 0 := by
  induction is with
  | nil => rfl
  | cons a l ih =>
    have eq : s a = toggle p s a := by
      apply Classical.byContradiction
      exact fun h => absent _ (by simp) ((active s p a).mp h)
    have z := ih (fun k hk => absent k (by simp [hk]))
    simp [collect,eq,z]
theorem capture (pulse : I → Nat) (s : Slots I) (is : List I) (i : I)
    (nd : is.Nodup) (m : i ∈ is) :
    collect pulse s (toggle (some i) s) is = pulse i := by
  induction is with
  | nil => simp at m
  | cons a l ih =>
    obtain ⟨n,t⟩ := List.nodup_cons.mp nd
    rcases List.mem_cons.mp m with rfl|m
    · have off := silent pulse s l (some i) (by
        intro k h e; have a := Option.some.inj e; exact n (a.symm ▸ h))
      simp [collect,(active s (some i) i).mpr rfl,off]
    · have e : s a = toggle (some i) s a := by
        apply Classical.byContradiction
        intro h
        have k := Option.some.inj ((active s (some i) a).mp h)
        exact n (k ▸ m)
      simp [collect,e,ih t m]

-- An inverse at all accessible positions destroys an unprotected transcript.
theorem noTerminal (i : Option I) (s : Slots I) (test : Slots I → Bool) :
    test (toggle i (toggle i s)) = test s := by rw [twice]
#print axioms undo
#print axioms holonomy
#print axioms restored
#print axioms twoTours
#print axioms active
#print axioms silent
#print axioms capture
#print axioms noTerminal
end Adapter
