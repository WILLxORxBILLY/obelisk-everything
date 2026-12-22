import Other
namespace Other
variable (G : World)
def closedRows := ∀ x y, G.r x y = true →
    ∃ z, ∀ t, G.r z t = xor (G.r x t) (G.r y t)
def active (x : G.A) := ∃ y, G.r x y = true

structure Copy (H : World) where
  val : H.A → G.A
  read : ∀ a b, H.r a b = G.r (val a) (val b)
  cover : ∀ x, active G x → ∃ a, val a = x

def distinctRows := ∀ x y, (∀ t, G.r x t = G.r y t) → x = y

noncomputable def advance (c : closedRows G) (d : distinctRows G) {H : World} (f : Copy G H) :
    Copy G (lift H) := by
  have ex (e : Edge H) := c (f.val e.a) (f.val e.b) ((f.read _ _).symm.trans e.hit)
  let g (e : Edge H) := Classical.choose (ex e)
  have rule (e : Edge H) (t : G.A) : G.r (g e) t = xor (G.r (f.val e.a) t) (G.r (f.val e.b) t) :=
    Classical.choose_spec (ex e) t
  refine ⟨g,?_,?_⟩
  · intro e k
    change Edge H at e k
    change rel H e k = _
    unfold rel delta
    rw [rule,G.sym (f.val e.a) (g k),G.sym (f.val e.b) (g k),rule,rule]
    simp only [f.read]
    rw [G.sym (f.val k.a) (f.val e.a),G.sym (f.val k.a) (f.val e.b),
        G.sym (f.val k.b) (f.val e.a),G.sym (f.val k.b) (f.val e.b)]
    exact (show ∀ a b c d : Bool, xor (xor a b) (xor c d) = xor (xor a c) (xor b d) by decide) _ _ _ _
  · rintro x ⟨y,h⟩
    obtain ⟨z,hz⟩ := c x y h
    have p : G.r z y = true := by rw [hz,h,G.diag]; rfl
    obtain ⟨a,ha⟩ := f.cover z ⟨y,p⟩
    obtain ⟨b,hb⟩ := f.cover y ⟨z,(G.sym _ _).trans p⟩
    have j : H.r a b = true := by rw [f.read,ha,hb,p]
    refine ⟨⟨a,b,j⟩,d _ _ (fun t => ?_)⟩
    simp [rule,ha,hb,hz]

noncomputable def copies (c : closedRows G) (d : distinctRows G) : ∀ n, Copy G (tower G n)
  | 0 => ⟨id,fun _ _ => rfl,fun x _ => ⟨x,rfl⟩⟩
  | n+1 => advance G c d (copies c d n)

theorem exactRows (d : distinctRows G) {H : World} (f : Copy G H) (a b : H.A) :
    (∀ t, H.r a t = H.r b t) ↔ f.val a = f.val b := by
  constructor
  · intro h
    apply d; intro x
    by_cases e : active G x
    · obtain ⟨t,rfl⟩ := f.cover x e
      rw [← f.read,← f.read,h]
    · have z (y : G.A) : G.r x y = false := by
        cases v : G.r x y with
        | false => rfl
        | true => exact (e ⟨y,v⟩).elim
      rw [G.sym _ x,G.sym (f.val b) x,z,z]
  · intro h t; rw [f.read,f.read,h]

theorem no_silent (H : World) (c : closedRows G) (d : distinctRows G) (f : Copy G H)
    (e : Edge H) : active G ((advance G c d f).val e) := by
  refine ⟨f.val e.b,?_⟩
  have hh := Classical.choose_spec (c (f.val e.a) (f.val e.b) ((f.read _ _).symm.trans e.hit)) (f.val e.b)
  exact hh.trans (by rw [G.diag,← f.read,e.hit]; rfl)
end Other
#print axioms Other.advance
#print axioms Other.copies
#print axioms Other.exactRows
#print axioms Other.no_silent
