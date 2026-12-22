namespace Gauge
open RefFrame Obelisk.One Capacity
noncomputable section
variable {P Y Z : Type} {H : Op P}

def rel (e f : Aut H) := join f (inverse e)
theorem coord (e f : Aut H) (x : P) : e.val ((rel e f).val x) = f.val x :=
  e.val.apply_symm_apply _
theorem intrinsic (e f g : Aut H) : rel (join e g) (join f g) = rel e f := by
  apply RefFrame.ext;intro x
  change e.val.symm (g.val.symm (g.val (f.val x))) = e.val.symm (f.val x)
  simp
theorem complete (e f u v : Aut H) :
    rel e f = rel u v ↔ ∃ g, join e g = u ∧ join f g = v := by
  constructor
  · intro k
    refine ⟨join (inverse e) u,?_,?_⟩
    · apply RefFrame.ext;intro x
      change u.val (e.val.symm (e.val x)) = u.val x
      simp
    · apply RefFrame.ext;intro x
      change u.val ((rel e f).val x) = v.val x
      rw [k,coord]
  · rintro ⟨g,rfl,rfl⟩
    exact (intrinsic e f g).symm

def shift (e : Aut H) (p : Edge P) : Edge P := ⟨e.val p.a,e.val p.b,e.val.injective.ne p.ne⟩
def allowed (H : Op P) (A : Set P) (r : Edge P → Y) :=
  ∀ e : Aut H, (∀ x ∈ A, e.val x=x) → ∀ p, r (shift e p) = r p
def profile (H : Op P) (A : Set P) (p : Edge P) (r : {f : Edge P → Prop // allowed H A f}) := r.val p
theorem legal (H : Op P) (A : Set P) : allowed H A (profile H A) := by
  intro e k p;funext r;exact r.property e k p
theorem frozen (h : Axiom H) (m : Room P) (A : Set P) (r : Edge P → Y) (t : Edge P → Z)
    (u : allowed H A r) (k : Return.solve (message r t) (bit H)) : rigid H A := by
  have L := ((Capacity.exact h m r t).mp k).1
  intro e g x
  by_contra bad
  obtain ⟨y,b,d⟩ := m (e.val x) x bad
  let p : Edge P := ⟨x,y,d⟩
  have z : e.val x ∈ ends (shift e p) := Or.inl rfl
  rw [L _ _ (u e g p)] at z
  exact z.elim bad b
theorem remembers {A : Set P} (j : rigid H A) : keeps (profile H A) := by
  intro p q e
  have k : allowed H A (fun t => t = p) := by
    intro f a z
    have v : shift f z = z := by
      rcases z with ⟨x,y,l⟩;simp [shift,j f a]
    rw [v]
  have v : p=p ↔ q=p := (congrFun e ⟨_,k⟩).to_iff
  exact congrArg ends (v.mp rfl).symm

theorem criterion (h : Axiom H) (m : Room P) (A : Set P) :
    Return.solve (message (profile H A) (profile H A)) (bit H) ↔ rigid H A :=
  ⟨frozen h m A _ _ (legal H A),fun v => (Capacity.exact h m _ _).mpr ⟨remembers v,remembers v⟩⟩
theorem equivalence (h : Axiom H) (m : Room P) (A : Set P) :
    Return.solve (message (profile H A) (profile H A)) (bit H) ↔
    Return.solve (observe (H:=H) A) id :=
  (criterion h m A).trans (base A).symm
theorem strong (h : Axiom H) (m : Room P) {a b : P} (ab : a ≠ b)
    (r : Edge P → Y) (t : Edge P → Z) (u : allowed H {a,b} r) :
    ¬Return.solve (message r t) (bit H) :=
  fun k => pairFails h m ab (frozen h m _ r t u k)
end
end Gauge
