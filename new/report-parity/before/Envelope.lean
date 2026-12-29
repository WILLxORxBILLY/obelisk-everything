import Orbit

/- Which bit assignments on reached profiles respect every positive product? -/
namespace Envelope
open Orbit
set_option autoImplicit false
variable {A V : Type} [Add V] [Zero V] {f : Form V} {e : A → V}

def Additive (l : V → Bool) := ∀ x y, l (x+y) = (l x ^^ l y)

def Free (e : A → V) :=
  ∀ g : A → Bool, ∃ l : V → Bool, Additive l ∧ ∀ i, l (e i) = g i

omit [Zero V] in
/-- The coordinate model of the formal parities has the required property. -/
theorem basis (c : A → V → Bool) (add : ∀ i, Additive (c i))
    (unit : ∀ i j, c i (e j) = true ↔ i = j)
    (names : List A) (all : ∀ i, i ∈ names) : Free e := by
  intro g
  have build (s : List A) : ∃ l : V → Bool, Additive l ∧
      (∀ i, i ∈ s → l (e i) = g i) ∧ (∀ i, i ∉ s → l (e i) = false) := by
    induction s with
    | nil => exact ⟨fun _ => false,fun _ _ => rfl,by simp,by simp⟩
    | cons i s ih =>
      obtain ⟨l,m,h,k⟩ := ih
      by_cases t : i ∈ s
      · refine ⟨l,m,?_,fun j w => k j (fun z => w (List.mem_cons_of_mem _ z))⟩
        intro j w
        rcases List.mem_cons.mp w with rfl|u
        · exact h j t
        · exact h j u
      let b := fun x => l x ^^ (g i && c i x)
      have lin : Additive b := by
        intro x y
        unfold b
        rw [m,add i]
        cases g i <;> cases l x <;> cases l y <;> cases c i x <;> cases c i y <;> rfl
      have off (j) (ne : j ≠ i) : b (e j) = l (e j) := by
        have v := Bool.eq_false_iff.mpr (fun a => ne ((unit i j).mp a).symm)
        simp [b,v]
      refine ⟨b,lin,?_,?_⟩
      · intro j w
        by_cases eq : j = i
        · subst j; simp [b,k i t,(unit i i).mpr rfl]
        rw [off j eq]
        exact h j ((List.mem_cons.mp w).resolve_left eq)
      · intro j w
        simp only [List.mem_cons,not_or] at w
        rw [off j w.1,k j w.2]
  obtain ⟨l,m,h,_⟩ := build names
  exact ⟨l,m,fun i => h i (all i)⟩

def Law (f : Form V) (e : A → V) (g : (A → Bool) → Bool) :=
  ∀ x y, S f e x → S f e y → f.B x y = true →
    g (profile f e (x+y)) = (g (profile f e x) ^^ g (profile f e y))

def Realizes (f : Form V) (e : A → V) (g : (A → Bool) → Bool) (l : V → Bool) :=
  Additive l ∧ ∀ x, S f e x → l x = g (profile f e x)

theorem extend (free : Free e) (g : (A → Bool) → Bool) :
    Law f e g ↔ ∃ l, Realizes f e g l := by
  constructor
  · intro law
    obtain ⟨l,m,t⟩ := free (fun i => g (profile f e (e i)))
    refine ⟨l,m,fun x h => ?_⟩
    induction h with
    | start i => exact t i
    | @fire x y hx hy a u v => rw [m,u,v,law x y hx hy a]
  · rintro ⟨l,m,t⟩ x y hx hy a
    rw [← t _ (.fire hx hy a),← t _ hx,← t _ hy,m]

theorem unique (span : Spans e) {g : (A → Bool) → Bool} {l u : V → Bool}
    (p : Realizes f e g l) (q : Realizes f e g u) : l = u := by
  funext x
  obtain ⟨w,rfl⟩ := span x
  induction w with
  | nil =>
    have z (v : V → Bool) (a : Additive v) : v 0 = false := by
      have k := a 0 0
      rwa [f.zero,Bool.xor_self] at k
    exact (z l p.1).trans (z u q.1).symm
  | cons i w ih => rw [total,p.1,q.1,p.2 _ (.start i),q.2 _ (.start i),ih]

def Through (f : Form V) (e : A → V) (l : V → Bool) (P : V → Prop) :=
  ∃ g : (A → Bool) → Bool, ∀ x, P x → l x = g (profile f e x)

theorem factor {l : V → Bool} {P : V → Prop} :
    Through f e l P ↔ ∀ x y, P x → P y → profile f e x = profile f e y → l x = l y := by
  constructor
  · rintro ⟨g,k⟩ x y a b d
    rw [k x a,k y b,d]
  · intro h
    classical
    refine ⟨fun p => decide (∃ x, P x ∧ profile f e x = p ∧ l x = true),?_⟩
    intro x a
    apply Bool.eq_iff_iff.mpr
    rw [decide_eq_true_iff]
    exact ⟨fun v => ⟨x,a,rfl,v⟩,fun ⟨y,b,d,v⟩ => (h x y a b d.symm).trans v⟩

theorem on_products (c : Connected f e) (i : A) (span : Spans e) {l : V → Bool}
    (m : Additive l) : Through f e l (S f e) ↔ ∀ r, H f e r → l r = false := by
  rw [factor]
  constructor
  · intro h r hr
    have a : S f e (e i) := .start i
    have w := (profile_fibre c span a (e i+r)).mpr (by rw [remove f];exact hr)
    have k := h _ _ a w.1 w.2
    rw [m] at k
    cases v : l r <;> cases u : l (e i) <;> simp_all only [Bool.false_xor,Bool.true_xor,
      Bool.not_true,Bool.not_false,Bool.false_eq_true,Bool.true_eq_false]
  · intro h x y a b d
    have k := h _ ((profile_fibre c span a y).mp ⟨b,d⟩)
    rw [m] at k; simpa using k

theorem on_queries (f : Form V) (span : Spans e) {l : V → Bool} (m : Additive l) :
    Through f e l (fun _ => True) ↔ ∀ r, R f r → l r = false := by
  rw [factor]
  constructor
  · intro h r hr
    have z := m 0 0
    rw [f.zero,Bool.xor_self] at z
    exact (h r 0 trivial trivial ((profile_iff f span _ _).mpr (by rw [f.zero];exact hr))).trans z
  · intro h x y _ _ d
    have k := h _ ((profile_iff f span _ _).mp d)
    rw [m] at k; simpa using k

/-- The index-two alternative is a hypothesis here. It is proved separately
for the finite connected case in GEOMETRY.md. -/
def Covers (f : Form V) (e : A → V) (r : V) :=
  R f r ∧ ∀ t, R f t → H f e t ∨ H f e (t+r)

def Delta (l u : V → Bool) (x : V) := l x ^^ u x

omit [Zero V] in
theorem plus {l u : V → Bool} (p : Additive l) (q : Additive u) : Additive (Delta l u) := by
  intro x y
  unfold Delta
  rw [p,q]
  cases l x <;> cases l y <;> cases u x <;> cases u y <;> rfl

theorem one_bit (c : Connected f e) (i : A) (span : Spans e)
    {l u : V → Bool} (p : Additive l) (q : Additive u)
    (a : Through f e l (S f e)) (b : Through f e u (S f e))
    {r : V} (cover : Covers f e r) :
    Through f e (Delta l u) (fun _ => True) ↔ l r = u r := by
  rw [on_queries f span (plus p q)]
  constructor
  · intro h
    simpa [Delta] using h _ cover.1
  · intro same t k
    have van (x) (h : H f e x) : Delta l u x = false := by
      rw [Delta,(on_products c i span p).mp a x h,(on_products c i span q).mp b x h]; rfl
    rcases cover.2 t k with h | h
    · exact van _ h
    · have v := van _ h
      rw [plus p q,show Delta l u r = false by simp [Delta,same],Bool.xor_false] at v
      exact v

#print axioms basis
#print axioms extend
#print axioms unique
#print axioms factor
#print axioms on_products
#print axioms on_queries
#print axioms plus
#print axioms one_bit
end Envelope
