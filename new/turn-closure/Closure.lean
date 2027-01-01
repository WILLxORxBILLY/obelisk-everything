import Std

namespace Twin

-- The assumptions hold on any turn-closed set of binary profiles.
structure Bank (X : Type) where
  hit : X → X → Bool
  act : X → X → X
  sym : ∀ x z, hit x z = hit z x
  alt : ∀ z, hit z z = false
  fixed : ∀ x, act x x = x
  inv : ∀ x z, act x (act x z) = z
  miss : ∀ {x z}, hit x z = false → act x z = z
  cross : ∀ {x z}, hit x z = true → act x z = act z x
  sum : ∀ {x z}, hit x z = true → ∀ u, hit (act x z) u = (hit x u ^^ hit z u)

variable {X Y : Type} (A : Bank X) (B : Bank Y) (R : X → Y → Prop)
def Closed : Prop := ∀ {x y z w}, R x y → R z w → R (A.act x z) (B.act y w)
def Same (x z : X) := ∀ y, R x y ↔ R z y
def Full (x : X) := ∃ y, R x y
variable (h : Closed A B R)

include h in
theorem move {x : X} {y : Y} (hx : R x y) (z : X) (w : Y) :
    R (A.act x z) w ↔ R z (B.act y w) := by
  constructor
  · intro u
    have v := h hx u
    simpa only [A.inv] using v
  · intro u
    have v := h hx u
    simpa only [B.inv] using v

include h in
theorem shared {x z : X} {y : Y} (a : R x y) (b : R z y) (p : X) :
    Same R (A.act x p) (A.act z p) :=
  fun w => (move A B R h a p w).trans (move A B R h b p w).symm

def Rich (x : X) := ∃ q, Full R q ∧ A.hit x q = true ∧ Same R x q

include h in
theorem start {x z : X} {y w : Y} (a : R x y) (b : R z w)
    (e : A.hit x z = true) (s : B.hit y w = false) : Rich A R x := by
  have c := h a b
  rw [B.miss s] at c
  have eq : A.act z (A.act x z) = x := by rw [A.cross e,A.inv]
  have v := shared A B R h b c z
  have t : A.act (A.act x z) z = x := by
    have d : A.hit (A.act x z) z = true := by
      rw [A.sum e,e,A.alt]; rfl
    rw [A.cross d,eq]
  rw [A.fixed,t] at v
  exact ⟨z,⟨w,b⟩,e,fun r => (v r).symm⟩

include h in
theorem step {x p : X} (live : Full R x) (hp : Full R p)
    (e : A.hit x p = true) (u : Rich A R x) : Same R x p := by
  obtain ⟨q,_,a,b⟩ := u
  obtain ⟨y,v⟩ := live
  obtain ⟨w,d⟩ := hp
  have vq := (b y).mp v
  have pick : ∃ k, R k y ∧ A.hit k p = false := by
    cases t : A.hit q p with
    | false => exact ⟨q,vq,t⟩
    | true =>
      have l := h v vq
      rw [B.fixed] at l
      exact ⟨A.act x q,l,by rw [A.sum a,e,t]; rfl⟩
  obtain ⟨k,g,l⟩ := pick
  have eq := shared A B R h v g p
  rw [A.miss l,A.cross e] at eq
  intro r
  have j := move A B R h d x (B.act w r)
  rw [B.inv] at j
  have f := move A B R h d p (B.act w r)
  rw [B.inv,A.fixed] at f
  exact j.symm.trans ((eq _).trans f)

inductive Path (s : X → Prop) (a : X) : X → Prop
  | base : Path s a a
  | next {x p} : Path s a x → s p → A.hit x p = true → Path s a p

include h in
theorem saturation {x z p : X} {y w : Y} (a : R x y) (b : R z w)
    (e : A.hit x z = true) (s : B.hit y w = false)
    (path : Path A (Full R) x p) : Full R p ∧ Rich A R p ∧ Same R x p := by
  induction path with
  | base => exact ⟨⟨y,a⟩,start A B R h a b e s,fun _ => Iff.rfl⟩
  | @next u v _ hp r ih =>
    have l := step A B R h ih.1 hp r ih.2.1
    exact ⟨hp,⟨u,ih.1,(A.sym u v).symm.trans r,fun k => (l k).symm⟩,
            fun k => (ih.2.2 k).trans (l k)⟩

include h in
theorem rectangle {x z : X} {y w : Y} (a : R x y) (b : R z w)
    (e : A.hit x z = true) (s : B.hit y w = false)
    (conn : ∀ p, Full R p → Path A (Full R) x p)
    {p q : X} {v : Y} (l : Full R p) (r : R q v) : R p v := by
  have f t i := (saturation A B R h a b e s (conn t i)).2.2 v
  exact (f p l).mp ((f q ⟨v,r⟩).mpr r)
#print axioms move
#print axioms shared
#print axioms start
#print axioms step
#print axioms saturation
#print axioms rectangle
end Twin
