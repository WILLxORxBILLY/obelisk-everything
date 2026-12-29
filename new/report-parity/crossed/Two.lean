import Cover

/-! Two sufficient pairs of returns on the original six sites.
The finite checks concern only explicit permutations and lengths.
The view is arbitrary and all future suffixes are quantified. -/
namespace Two
open Net Future TraceNet ReturnTest Endpoint
set_option autoImplicit false
set_option maxHeartbeats 4000000

abbrev I := Fin 6
abbrev E := Edge I
abbrev W := List E
def e : E := ⟨0,1,by decide⟩
def a : E := ⟨0,2,by decide⟩
def b : E := ⟨2,3,by decide⟩
def c : E := ⟨3,4,by decide⟩
def d : E := ⟨4,5,by decide⟩
def f : E := ⟨2,4,by decide⟩
def g : E := ⟨2,5,by decide⟩

def mix (u v : W) : List Bool → W
  | [] => []
  | i :: t => (if i then u else v) ++ mix u v t

variable {O : Type} (obs : W → O) (r : Unordered appendStep obs)
  (h : Cross appendStep obs)

def Holds (w : W) := run (step obs) w (start obs) = start obs

theorem holds_iff (w : W) : Holds obs w ↔ Same appendStep obs w [] := by
  rw [Holds,Cover.from_start,eq_start]

variable (u v : W) (p : Holds obs u) (q : Holds obs v)

include p q in
theorem mixed (w : List Bool) : Holds obs (mix u v w) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    unfold Holds at *
    cases i <;> simp only [mix,Bool.false_eq_true,↓reduceIte,run_append,p,q,ih]

include h r in
theorem connected (z : W) (net : ∀ i, run swap z i = i)
    (back : Holds obs z) (edges : a ∈ z ∧ b ∈ z ∧ c ∈ z ∧ d ∈ z ∧ e ∈ z) :
    ∀ t, Keeps appendStep obs [t] := by
  have top := Cover.identity obs h z net back
  have inj : Function.Injective (run (step obs) z) := by
    intro x y eq
    rw [top,top] at eq
    exact eq
  obtain ⟨ha,hb,hc,hd,he⟩ := edges
  have gen := Cover.letters obs h z inj
  have star (i : I) (ne : 0 ≠ i) : Function.Injective (step obs ⟨0,i,ne⟩) := by
    have s3 := Cover.propagate obs h b a (gen b hb) (gen a ha)
    have s4 := Cover.propagate obs h c _ (gen c hc) s3
    have s5 := Cover.propagate obs h d _ (gen d hd) s4
    match i with
    | 0 => exact (ne rfl).elim
    | 1 => exact gen e he
    | 2 => exact gen a ha
    | 3 => exact s3
    | 4 => exact s4
    | 5 => exact s5
  rintro ⟨i,j,ij⟩
  apply (keeps_iff_injective _ _ _).mpr
  change Function.Injective (step obs ⟨i,j,ij⟩)
  by_cases hi : 0 = i
  · subst i; exact star j ij
  by_cases hj : 0 = j
  · subst j
    have eq : step obs ⟨i,0,ij⟩ = step obs ⟨0,i,ij.symm⟩ :=
      funext (names obs r ⟨0,i,ij.symm⟩)
    rw [eq]
    exact star i ij.symm
  have eq := Cover.propagate obs h _ _ (star i hi) (star j hj)
  simpa [act,swap,Ne.symm hj,ij.symm] using eq

/- Match the proposed return followed by one combination with another
combination, then cancel the common suffix on the quotient. -/
include h r p q in
theorem check (keep : ∀ t, Keeps appendStep obs [t])
    (test : W) (s t : List Bool)
    (len : (test ++ mix u v s).length = (mix u v t).length)
    (net : ∀ i, run swap (test ++ mix u v s) i = run swap (mix u v t) i) :
    Holds obs test := by
  let A := action appendStep obs r keep h
  have eq : run (step obs) (test ++ mix u v s) (start obs) =
      run (step obs) (mix u v t) (start obs) :=
    A.agree _ _ len net (start obs)
  unfold Holds
  apply A.word_injective (mix u v s)
  change run (step obs) (mix u v s) (run (step obs) test (start obs)) =
    run (step obs) (mix u v s) (start obs)
  rw [← run_append,eq]
  exact (mixed obs u v p q t).trans (mixed obs u v p q s).symm

include h r in
theorem five (he : Holds obs [e]) (hb : Holds obs [b]) (hf : Holds obs [f])
    (hg : Holds obs [g]) (ha : Holds obs [a,a]) :
    ∀ s t, Match e s t → obs s = obs t := by
  apply (Probes.exact_test obs e 2 (by decide) (by decide) r).mp
  refine ⟨h,he,?_,ha⟩
  intro l hl ne
  have : l = 3 ∨ l = 4 ∨ l = 5 := by
    exact (by decide : ∀ i : I, (0 ≠ i ∧ 1 ≠ i) → 2 ≠ i → i = 3 ∨ i = 4 ∨ i = 5) l hl ne
  rcases this with rfl | rfl | rfl
  · exact hb
  · exact hf
  · exact hg

#print axioms holds_iff
#print axioms mixed
#print axioms connected
#print axioms check
#print axioms five
end Two
