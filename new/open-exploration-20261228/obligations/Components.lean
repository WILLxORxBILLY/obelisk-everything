import Std
set_option autoImplicit false

namespace Components
/- Fixed wiring, complete contact profiles as cases.
   The only restriction on a record is congruence under named turns.
   Extensionality is needed for sufficiency, not the lower bound. -/
structure System (X I K : Type) where
  bit : X → I → Bool
  turn : I → X → X
  edge : I → I → Bool
  part : I → K
  self : ∀ i, edge i i = false
  internal : ∀ i j, edge i j = true → part i = part j
  connected : ∀ (P : I → Prop), (∀ i j, P i → edge i j = true → P j) →
    ∀ i j, part i = part j → P i → P j
  silent : ∀ x i, bit x i = false → turn i x = x
  write : ∀ x i j, bit (turn i x) j = (bit x j ^^ (bit x i && edge i j))
  ext : ∀ x y, (∀ i, bit x i = bit y i) → x = y

variable {X I K C : Type} (S : System X I K) (r : X → C)
def reuse := ∀ x y i, r x = r y → r (S.turn i x) = r (S.turn i y)
def live := ∀ x, ∃ i, r (S.turn i x) ≠ r x

inductive Walk (x : X) : X → Prop where
  | start : Walk x x
  | step : ∀ {z}, Walk x z → ∀ i, Walk x (S.turn i z)

def sees (x : X) (k : K) := ∃ z, Walk S x z ∧ ∃ i, S.part i = k ∧ r (S.turn i z) ≠ r z
def mixed (c : C) (i : I) := (∃ u, r u = c ∧ S.bit u i = true) ∧
                              (∃ v, r v = c ∧ S.bit v i = false)

theorem stable (x : X) (i j : I) (ne : S.part i ≠ S.part j) :
    S.bit (S.turn i x) j = S.bit x j := by
  have e : S.edge i j = false := Bool.eq_false_iff.mpr (fun h => ne (S.internal i j h))
  simp [S.write,e]

theorem twice (x : X) (i : I) : S.turn i (S.turn i x) = x := by
  apply S.ext
  intro j
  simp [S.write,S.self]

theorem join {x y z : X} (a : Walk S x y) (b : Walk S y z) : Walk S x z := by
  induction b with
  | start => exact a
  | step _ i ih => exact .step ih i

theorem back {x y : X} (a : Walk S x y) : Walk S y x := by
  induction a with
  | start => exact .start
  | @step z _ i ih =>
    have b : Walk S (S.turn i z) z := by
      have t := Walk.step (S := S) (x := S.turn i z) Walk.start i
      rwa [twice] at t
    exact join S b ih

variable (ok : reuse S r)
include ok in
theorem frozen {c : C} {i : I} (h : mixed S r c i) (x : X) (hx : r x = c) :
    r (S.turn i x) = c := by
  obtain ⟨y,hy,e⟩ := h.2
  rw [ok x y i (hx.trans hy.symm),S.silent y i e,hy]

include ok in
theorem spread {c : C} {i : I} (h : mixed S r c i) (j : I) (same : S.part i = S.part j) :
    mixed S r c j := by
  refine S.connected (mixed S r c) ?_ i j same h
  intro a b v e
  obtain ⟨z,hz,p⟩ := v.1
  have t := frozen S r ok v z hz
  have f := S.write z a b
  rw [e,p] at f
  cases u : S.bit z b with
  | true => rw [u] at f; exact ⟨⟨z,hz,u⟩,⟨_,t,f⟩⟩
  | false => rw [u] at f; exact ⟨⟨_,t,f⟩,⟨z,hz,u⟩⟩

include ok in
theorem persists {x z : X} {i : I} (h : mixed S r (r x) i) (w : Walk S x z) :
    mixed S r (r z) i := by
  induction w with
  | start => exact h
  | @step y _ j ih =>
    by_cases eq : S.part j = S.part i
    · rw [frozen S r ok (spread S r ok ih j eq.symm) y rfl]
      exact ih
    · obtain ⟨⟨u,hu,p⟩,⟨v,hv,n⟩⟩ := ih
      exact ⟨⟨_,ok u y j hu,(stable S u j i eq).trans p⟩,
             ⟨_,ok v y j hv,(stable S v j i eq).trans n⟩⟩

include ok in
theorem necessary {x y : X} (e : r x = r y) (i : I) (v : sees S r x (S.part i)) :
    S.bit x i = S.bit y i := by
  obtain ⟨z,w,j,hj,t⟩ := v
  have no : ¬ mixed S r (r x) i := fun h =>
    t (frozen S r ok (spread S r ok (persists S r ok h w) j hj.symm) z rfl)
  cases a : S.bit x i <;> cases b : S.bit y i
  · rfl
  · exact False.elim (no ⟨⟨y,e.symm,b⟩,⟨x,rfl,a⟩⟩)
  · exact False.elim (no ⟨⟨x,rfl,a⟩,⟨y,e.symm,b⟩⟩)
  · rfl

/- Replay only the visible components of a walk. -/
include ok in
theorem erase {x z : X} (w : Walk S x z) :
    ∃ u, r u = r z ∧
      (∀ i, sees S r x (S.part i) → S.bit u i = S.bit z i) ∧
      (∀ i, ¬ sees S r x (S.part i) → S.bit u i = S.bit x i) := by
  induction w with
  | start => exact ⟨x,rfl,fun _ _ => rfl,fun _ _ => rfl⟩
  | @step y w i ih =>
    obtain ⟨v,e,keep,drop⟩ := ih
    by_cases p : sees S r x (S.part i)
    · refine ⟨_,ok v y i e,?_,?_⟩
      · intro j q
        rw [S.write,S.write,keep i p,keep j q]
      · intro j q
        have ne : S.part i ≠ S.part j := fun eq => q (eq ▸ p)
        exact (stable S v i j ne).trans (drop j q)
    · have fixed : r (S.turn i y) = r y :=
        Classical.byContradiction fun h => p ⟨y,w,i,rfl,h⟩
      refine ⟨v,e.trans fixed.symm,?_,drop⟩
      intro j q
      have ne : S.part i ≠ S.part j := fun eq => p (eq.symm ▸ q)
      exact (keep j q).trans (stable S y i j ne).symm

include ok in
theorem classify (x y : X) : r x = r y ↔
    (∃ z, Walk S x z ∧ r z = r y) ∧
    ∀ i, sees S r x (S.part i) → S.bit x i = S.bit y i := by
  constructor
  · intro e
    exact ⟨⟨x,.start,e⟩,necessary S r ok e⟩
  · rintro ⟨⟨z,w,e⟩,eq⟩
    obtain ⟨u,f,keep,drop⟩ := erase S r ok w
    have ux : u = x := by
      apply S.ext
      intro i
      by_cases h : sees S r x (S.part i)
      · have h' : sees S r z (S.part i) := by
          obtain ⟨t,a,d,b⟩ := h
          exact ⟨t,join S (back S w) a,d,b⟩
        exact (keep i h).trans ((necessary S r ok e i h').trans (eq i h).symm)
      · exact drop i h
    exact ux ▸ f.trans e

include ok in
theorem one_orbit {x y : X} (h : Walk S x y) :
    r x = r y ↔ ∀ i, sees S r x (S.part i) → S.bit x i = S.bit y i := by
  rw [classify S r ok]
  exact ⟨fun e => e.2,fun e => ⟨⟨y,h,rfl⟩,e⟩⟩

def projection (keep : K → Prop) (x : X) (i : I) := keep (S.part i) ∧ S.bit x i = true

theorem projected (keep : K → Prop) : reuse S (projection S keep) := by
  intro x y i e
  have eq (j : I) (h : keep (S.part j)) : S.bit x j = S.bit y j := by
    have z := congrFun e j
    simp [projection,h] at z
    exact z
  funext j
  by_cases h : keep (S.part j)
  · by_cases b : S.part i = S.part j
    · simp only [projection,S.write,eq i (b.symm ▸ h),eq j h]
    · simp only [projection,stable S _ _ _ b,eq j h]
  · simp [projection,h]

#print axioms necessary
#print axioms classify
#print axioms one_orbit
#print axioms projected

def varies (k : K) := ∃ u v i, S.part i = k ∧ S.bit u i ≠ S.bit v i
variable (trans : ∀ x y, Walk S x y)

include trans in
theorem moving {k : K} (a : varies S k) : live S (projection S (· = k)) := by
  intro x
  let p := projection S (· = k)
  apply Classical.byContradiction
  intro dead
  have still (i : I) : p (S.turn i x) = p x :=
    Classical.byContradiction fun e => dead ⟨i,e⟩
  have fixed (y : X) : p y = p x := by
    have w := trans x y
    induction w with
    | start => rfl
    | @step z _ i ih => exact (projected S (· = k) z x i ih).trans (still i)
  obtain ⟨u,v,i,eq,ne⟩ := a
  have e := congrFun ((fixed u).trans (fixed v).symm) i
  simp [p,projection,eq] at e
  exact ne e

/-- Universal pair obligation, without a target or a bound on record size. -/
theorem forced (h : ∀ x y, Walk S x y) (x y : X) :
    (∀ (D : Type) (p : X → D), reuse S p → live S p → p x ≠ p y) ↔
    ∀ k, varies S k → ∃ i, S.part i = k ∧ S.bit x i ≠ S.bit y i := by
  constructor
  · intro f k var
    have e := f _ _ (projected S (· = k)) (moving S h var)
    apply Classical.byContradiction
    intro bad
    apply e
    funext i
    by_cases b : S.part i = k
    · have same : S.bit x i = S.bit y i :=
        Classical.byContradiction fun q => bad ⟨i,b,q⟩
      simp [projection,same]
    · simp [projection,b]
  · intro differ D p compatible l eq
    obtain ⟨i,c⟩ := l x
    have var : varies S (S.part i) := by
      apply Classical.byContradiction
      intro novar
      apply c
      apply congrArg p
      apply S.ext
      intro j
      by_cases ne : S.part i = S.part j
      · exact Classical.byContradiction fun b => novar ⟨_,_,j,ne.symm,b⟩
      · exact stable S x i j ne
    obtain ⟨j,same,sep⟩ := differ _ var
    exact sep (necessary S p compatible eq j ⟨x,.start,i,same.symm,c⟩)

#print axioms forced
end Components
