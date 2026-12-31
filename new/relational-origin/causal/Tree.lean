import OnlyThoseTwo
/- The graph here is a graph of viable physical moves. A bridge cut
for each edge is the only tree property used. No selection by time. -/
namespace LocalTree
variable {A : Type}
def Often (u : Nat → A) (a : A) := ∀ k, ∃ n, k ≤ n ∧ u n = a
theorem somewhere (u : Nat → A) (L : List A) (k : Nat)
    (tail : ∀ n, k ≤ n → u n ∈ L) : ∃ a, Often u a := by
  induction L generalizing k with
  | nil => simpa using tail k (Nat.le_refl _)
  | cons b l ih =>
    by_cases h : Often u b
    · exact ⟨_,h⟩
    simp only [Often] at h
    obtain ⟨i,hi⟩ := Classical.not_forall.mp h
    apply ih (k+i)
    intro n p
    rcases List.mem_cons.mp (tail n (by omega)) with e | e
    · exact False.elim (hi ⟨n,by omega,e⟩)
    · exact e

structure Net (V : Type) where
  E : V → V → Prop
  R : V → V → V → Prop
  symm : ∀ {a b}, E a b → E b a
  extendsAt : ∀ {a b}, E a b → ∃ c, E b c ∧ R a b c
  -- Each oriented edge has a cut with that one entry into the far side.
  cut : ∀ {a b}, E a b → ∃ f : V → Bool, f a = false ∧ f b = true ∧
    ∀ x y, E x y → f x = false → f y = true → x = a ∧ y = b
  connected : ∀ P : V → Prop, (∃ a, P a) →
    (∀ a b, P a → E a b → P b) → ∀ a, P a

namespace Net
variable {V : Type} (G : Net V)
def Run (w : Nat → V) :=
  (∀ i, G.E (w i) (w (i+1))) ∧ ∀ i, G.R (w i) (w (i+1)) (w (i+2))
def NoTrap := ∀ v (S : V → Prop), (∃ a, S a) →
  (∀ a, S a → G.E v a) →
  (∀ a, S a → ∃ b, S b ∧ G.R a v b) → ∀ a, G.E v a → S a
def edges (w : Nat → V) (n : Nat) := (w n,w (n+1))
def All := ∀ w, G.Run w → ∀ a b, G.E a b → Often (edges w) (a,b)

theorem reverse {w : Nat → V} (ok : G.Run w) {a b : V}
    (h : Often (edges w) (a,b)) : Often (edges w) (b,a) := by
  obtain ⟨i,_,hi⟩ := h 0
  obtain ⟨e,r⟩ := Prod.mk.inj hi
  have ab := ok.1 i
  rw [e,r] at ab
  obtain ⟨f,fa,fb,only⟩ := G.cut ab
  intro k
  apply Classical.byContradiction
  intro never
  obtain ⟨n,nk,hn⟩ := h k
  have stay : ∀ j, f (w (n+1+j)) = true := by
    intro j
    induction j with
    | zero => rw [(Prod.mk.inj hn).2,fb]
    | succ j ih =>
      cases t : f (w (n+1+j+1)) with
      | true => exact t
      | false =>
        obtain ⟨p,q⟩ := only _ _ (G.symm (ok.1 (n+1+j))) t ih
        exact False.elim (never ⟨n+1+j,by omega,Prod.ext q p⟩)
  obtain ⟨m,g,hm⟩ := h (n+1)
  have bad := stay (m-(n+1))
  rw [Nat.add_sub_of_le g,(Prod.mk.inj hm).1,fa] at bad
  contradiction

-- A finite edge list guarantees a recurrent edge and also a recurrent
-- successor of each recurrent edge (by passing to the subsequence).
theorem sufficient (L : List (V × V)) (fin : ∀ a b, G.E a b → (a,b) ∈ L)
    (nt : G.NoTrap) : G.All := by
  intro w ok
  let H := fun a b => Often (edges w) (a,b)
  have valid {a b} (h : H a b) : G.E a b := by
    obtain ⟨i,_,e⟩ := h 0
    obtain ⟨p,q⟩ := Prod.mk.inj e
    have t := ok.1 i
    rwa [p,q] at t
  have spread (v : V) (has : ∃ a, H a v) : ∀ a, G.E v a → H a v := by
    apply nt v (fun a => H a v) has (fun a h => G.symm (valid h))
    intro a h
    let i := fun k => Classical.choose (h k)
    have spec : ∀ k, k ≤ i k ∧ edges w (i k) = (a,v) := fun k => Classical.choose_spec (h k)
    obtain ⟨⟨u,b⟩,p⟩ := somewhere (fun k => edges w (i k + 1)) L 0
      (fun k _ => fin _ _ (ok.1 _))
    obtain ⟨k,_,e⟩ := p 0
    obtain ⟨d,f⟩ := Prod.mk.inj (spec k).2
    obtain ⟨r,s⟩ := Prod.mk.inj e
    have rel := ok.2 (i k)
    rw [d,f,s] at rel
    have uv : u = v := r.symm.trans f
    rw [uv] at p
    refine ⟨b,G.reverse ok ?_,rel⟩
    intro n
    obtain ⟨j,g,t⟩ := p n
    exact ⟨i j+1,by have := (spec j).1; omega,t⟩
  obtain ⟨⟨a,b⟩,first⟩ := somewhere (edges w) L 0 (fun n _ => fin _ _ (ok.1 n))
  have all := G.connected (fun v => ∃ a, H a v) ⟨b,a,first⟩
    (fun v u h e => ⟨v,G.reverse ok (spread v h u e)⟩)
  exact fun x y g => spread y (all y) x (G.symm g)

-- A local trap traps an entire walk on the incident sides of its arms.
theorem necessary (all : G.All) : G.NoTrap := by
  intro v S has good keep b vb
  apply Classical.byContradiction
  intro bad
  obtain ⟨a,sa⟩ := has
  let Safe := fun t : V => ∃ f : V → Bool, f v = false ∧ f t = true ∧
    ∃ d, S d ∧ ∀ x y, G.E x y → f x = false → f y = true → x = v ∧ y = d
  have safe {x} (sx : S x) : Safe x := by
    obtain ⟨f,h,k,c⟩ := G.cut (good x sx)
    exact ⟨f,h,k,x,sx,c⟩
  have near {x} (e : G.E v x) (h : Safe x) : S x := by
    obtain ⟨f,m,n,d,sd,c⟩ := h
    exact (c _ _ e m n).2.symm ▸ sd
  let W := {t : V × V // G.E t.1 t.2 ∧ (Safe t.1 ∨ t.1 = v) ∧ (Safe t.2 ∨ t.2 = v)}
  have advance (t : W) : ∃ r : W, r.val.1 = t.val.2 ∧ G.R t.val.1 t.val.2 r.val.2 := by
    rcases t with ⟨⟨x,y⟩,e,px,py⟩
    change G.E x y at e
    change Safe x ∨ x = v at px
    change Safe y ∨ y = v at py
    rcases py with ⟨f,m,n,d,sd,c⟩|rfl
    · obtain ⟨z,g,h⟩ := G.extendsAt e
      have p : Safe z ∨ z = v := by
        cases k : f z with
        | false => exact .inr (c _ _ (G.symm g) k n).1
        | true => exact .inl ⟨f,m,k,d,sd,c⟩
      exact ⟨⟨(y,z),g,.inl ⟨f,m,n,d,sd,c⟩,p⟩,rfl,h⟩
    · have sx : S x := by
        rcases px with p|p
        · exact near (G.symm e) p
        · obtain ⟨f,k,m,_⟩ := G.cut e
          rw [p,m] at k
          contradiction
      obtain ⟨z,sz,h⟩ := keep x sx
      exact ⟨⟨(_,z),good z sz,.inr rfl,.inl (safe sz)⟩,rfl,h⟩
  let t : Nat → W := Nat.rec (motive := fun _ => W)
    ⟨(v,a),good a sa,.inr rfl,.inl (safe sa)⟩ (fun _ x => Classical.choose (advance x))
  let w := fun n => (t n).val.1
  have hop (n) : w (n+1) = (t n).val.2 ∧ G.R (w n) (t n).val.2 (t (n+1)).val.2 :=
    Classical.choose_spec (advance (t n))
  have run : G.Run w := by
    constructor
    · intro i
      rw [(hop i).1]
      exact (t i).property.1
    · intro i
      rw [(hop (i+1)).1,(hop i).1]
      exact (hop i).2
  obtain ⟨j,_,paid⟩ := all w run v b vb 0
  have sb : Safe b ∨ b = v := (Prod.mk.inj paid).2 ▸
    (show Safe (w (j+1)) ∨ w (j+1) = v from (t (j+1)).property.2.1)
  rcases sb with s|s
  · exact bad (near vb s)
  · obtain ⟨f,m,n,_⟩ := G.cut vb
    rw [s,m] at n
    contradiction

#print axioms necessary
#print axioms sufficient
#print axioms reverse
end Net
end LocalTree
