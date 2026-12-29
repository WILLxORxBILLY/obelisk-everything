import Words
namespace Words
open Orbit
set_option autoImplicit false
variable {A V : Type} [Add V] [Zero V]
variable {f : Form V} {e : A → V} {x y a b : V} {ys : List V}

theorem chain (f : Form V) (e : A → V) (x : V) (u v : Word A) (t : V) :
    play f e x (u++v) t = play f e x v (play f e x u t) := append _ _ _ _ _

theorem back (f : Form V) (e : A → V) (x : V) (u : Word A) (t : V) :
    play f e x u.reverse (play f e x u t) = t := undo _ _ _ _

theorem either (f : Form V) (x y a : V) :
    turn f y (turn f x a) = a ∨ turn f y (turn f x a) = a+x ∨
      turn f y (turn f x a) = a+y ∨ turn f y (turn f x a) = a+(x+y) := by
  unfold turn
  split <;> split <;> simp [f.assoc]

/-- Two uses, one of the variable and one of the old actor y, agree with
the identity at y. At x the displacement is confined to their plane,
and at a test distinguishing them it is a nonzero reached point. -/
theorem pair_word (sep : Separates f e) (hx : S f e x) (hy : S f e y) (ne : x ≠ y) :
    ∃ (q : Word A) (a d : V), S f e a ∧ S f e d ∧
      (∀ t, play f e y q t = t) ∧ play f e x q a = a+d ∧
      ∀ v, play f e x q v = v ∨ play f e x q v = v+x ∨
        play f e x q v = v+y ∨ play f e x q v = v+(x+y) := by
  obtain ⟨u,r⟩ := old hy
  obtain ⟨i,h⟩ := sep _ _ hx hy ne
  cases p : f.B (e i) x <;> cases k : f.B (e i) y <;> simp [p,k] at h
  · refine ⟨[none]++u,e i,y,.start i,hy,?_,?_,?_⟩
    · intro t; rw [chain,r];exact involution _ _ _
    · rw [chain,r]
      change turn f y (turn f x (e i)) = _
      simp [turn,p,k]
    · intro v; rw [chain,r];exact either f x y v
  · refine ⟨u++[none],e i,x,.start i,hx,?_,?_,?_⟩
    · intro t; rw [chain,r];exact involution _ _ _
    · rw [chain,r]
      change turn f x (turn f y (e i)) = _
      simp [turn,p,k]
    · intro v; rw [chain,r]
      have t := either f y x v
      rw [f.comm y x] at t
      rcases t with a|a|a|a
      · exact Or.inl a
      · exact Or.inr (Or.inr (Or.inl a))
      · exact Or.inr (Or.inl a)
      · exact Or.inr (Or.inr (Or.inr a))

theorem commute_test {u v : Word A} (a : V)
    (hu : Fixes f e ys u) (hv : ∀ t, play f e y v t = t) :
    Can f e x (y::ys) (play f e x v (play f e x u a)) (play f e x u (play f e x v a)) := by
  refine ⟨v.reverse ++ u.reverse ++ v ++ u,?_,?_⟩
  · intro z hz t
    rw [chain,chain,chain]
    rcases List.mem_cons.mp hz with rfl|k
    · have inv := back f e z v t
      rw [hv] at inv
      rw [inv,hv]
      exact (by simpa using back f e z u.reverse t)
    · have inv := back f e z u (play f e z v.reverse t)
      rw [hu z k] at inv
      rw [inv,hu z k]
      simpa using back f e z v.reverse t
  · rw [chain,chain,chain,back,back]

theorem isolate (c : Connected f e) (sep : Separates f e) (large : Wide f e)
    (hx : S f e x) (bank : ∀ y, y ∈ ys → S f e y) (out : x ∉ ys) :
    ∀ a b, S f e a → S f e b → Can f e x ys a b := by
  induction ys with
  | nil =>
    intro a b ha hb
    obtain ⟨w,h⟩ := transitive c ha hb
    exact ⟨w.map some, (by simp [Fixes]), (fixed_word f e w x a).trans h⟩
  | cons y ys ih =>
    have hy := bank y (by simp)
    simp only [List.mem_cons,not_or] at out
    obtain ⟨q,p,d,hp,hd,identity,effect,small⟩ := pair_word sep hx hy out.1
    obtain ⟨t,ht,t0,tx,ty,txy⟩ := large _ _ hx hy
    obtain ⟨w,k,m⟩ := ih (fun z u => bank z (by simp [u])) out.2 d t hd ht
    apply universal_or_trivial c sep (remains hx (remains hx hp w) q)
      (remains hx (remains hx hp q) w) _ (commute_test p k identity)
    intro eq
    rw [effect,distrib,m] at eq
    have cancel {v r : V} (g : v+r = v+t) : r = t := by
      have w' := congrArg (v+·) g
      rwa [remove f,remove f] at w'
    rcases small (play f e x w p) with h | h | h | h
    · rw [h] at eq; exact t0 (cancel ((f.zero _).trans eq)).symm
    · rw [h] at eq; exact tx (cancel eq).symm
    · rw [h] at eq; exact ty (cancel eq).symm
    · rw [h] at eq; exact txy (cancel eq).symm

/-- The same word can implement any prescribed outputs on a finite list.
No requirement to store an intermediate comparison, or branch on one. -/
theorem interpolate (c : Connected f e) (sep : Separates f e) (large : Wide f e)
    (ha : S f e a) (ys : List V) (bank : ∀ y, y ∈ ys → S f e y)
    (g : V → V) (hg : ∀ y, y ∈ ys → S f e (g y)) :
    ∃ w : Word A, ∀ y, y ∈ ys → play f e y w a = g y := by
  classical
  induction ys with
  | nil => exact ⟨[],by intro y k;cases k⟩
  | cons y ys ih =>
    have tail : ∀ z, z ∈ ys → S f e z := fun z k => bank z (by simp [k])
    obtain ⟨u,h⟩ := ih tail (fun z k => hg z (by simp [k]))
    by_cases m : y ∈ ys
    · refine ⟨u,?_⟩
      intro z k
      rcases List.mem_cons.mp k with rfl|v
      · exact h z m
      · exact h z v
    have hy := bank y (by simp)
    obtain ⟨v,p,q⟩ := isolate c sep large hy tail m _ _
      (remains hy ha u) (hg y (by simp))
    refine ⟨u++v,?_⟩
    intro z k
    rw [chain]
    rcases List.mem_cons.mp k with rfl|t
    · exact q
    · rw [p z t,h z t]

theorem bit (c : Connected f e) (sep : Separates f e) (large : Wide f e)
    (i j : A) (hit : f.B (e i) (e j) = true)
    (ys : List V) (bank : ∀ y, y ∈ ys → S f e y) (b : V → Bool) :
    ∃ w : Word A, ∀ y, y ∈ ys → f.B (play f e y w (e i)) (e j) = b y := by
  let g := fun y => if b y then e i else e j
  have hg (y : V) (_ : y ∈ ys) : S f e (g y) := by
    unfold g;split <;> exact .start _
  obtain ⟨w,h⟩ := interpolate c sep large (.start i) ys bank g hg
  refine ⟨w,fun y k => ?_⟩
  rw [h y k]
  cases v : b y <;> simp [g,v,hit,f.diag]

#print axioms chain
#print axioms back
#print axioms either
#print axioms pair_word
#print axioms commute_test
#print axioms isolate
#print axioms interpolate
#print axioms bit
end Words
