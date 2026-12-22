import Exchange
namespace Origins
set_option maxHeartbeats 2000000
variable {X : Type} (B : X → X → Bool)

structure Law : Prop where
  sym : ∀ x y, B x y = B y x
  ir : ∀ x, B x x = false
  full : ∀ x y, B x y = true → ∃ z, ∀ t, B t z = (B t x ^^ B t y)

def CanStart (x : X) := ∃ l, Best (Profile B) l ∧ x ∈ l

/-- A profile transvection can be lifted as a function even with unequal twin classes. -/
theorem transport (h : Law B) {a b : X} (e : B a b = true) :
    ∃ f : X → X, f a = b ∧
      (∀ x y z, Profile B x y z → Profile B (f x) (f y) (f z)) ∧
      (∀ S, Closed (Profile B) S → (∀ x, S (f x)) → ∀ x, S x) := by
  obtain ⟨z,k⟩ := h.full a b e
  have ex (x : X) : ∃ y, (x = a → y = b) ∧ (B x z = false → y = x) ∧
      ∀ t, B t y = (B t x ^^ (B x z && B t z)) := by
    by_cases u : x = a
    · subst x
      have j : B a z = true := by rw [k,h.ir,e]; rfl
      refine ⟨b,fun _ => rfl,by simp [j],?_⟩
      intro t
      rw [j,k t]
      cases B t a <;> cases B t b <;> rfl
    cases v : B x z
    · exact ⟨x,fun d => (u d).elim,fun _ => rfl,fun t => by simp⟩
    · obtain ⟨y,r⟩ := h.full x z v
      exact ⟨y,fun d => (u d).elim,by simp,fun t => by simpa using r t⟩
  let f := fun x => Classical.choose (ex x)
  have r (x t : X) : B t (f x) = (B t x ^^ (B x z && B t z)) :=
    (Classical.choose_spec (ex x)).2.2 t
  have fix (x : X) : B (f x) z = B x z := by
    rw [h.sym (f x) z,r x z,h.ir,h.sym z x]
    simp
  have iso (x y : X) : B (f x) (f y) = B x y := by
    rw [r y (f x),fix,h.sym (f x) y,r x y,h.sym y x]
    cases B x y <;> cases B x z <;> cases B y z <;> rfl
  refine ⟨f,(Classical.choose_spec (ex a)).1 rfl,?_,?_⟩
  · rintro x y w ⟨p,m⟩
    refine ⟨(iso x y).trans p,?_⟩
    intro t
    rw [r,r,r,h.sym w z,m z,h.sym z x,h.sym z y,m t]
    cases B t x <;> cases B t y <;> cases B x z <;> cases B y z <;> cases B t z <;> rfl
  · intro S cld all t
    have fz : f z = z := (Classical.choose_spec (ex z)).2.1 (h.ir z)
    cases v : B t z
    · exact (Classical.choose_spec (ex t)).2.1 v ▸ all t
    · apply cld (f t) z t (all t) (fz ▸ all z)
      refine ⟨(fix t).trans v,?_⟩
      intro i
      rw [r,v]
      cases B i t <;> cases B i z <;> rfl

theorem move (h : Law B) {x y : X} (e : B x y = true)
    (hx : CanStart B x) : CanStart B y := by
  obtain ⟨l,b,m⟩ := hx
  obtain ⟨f,s,p,k⟩ := transport B h e
  refine ⟨l.map f,⟨?_,fun n u => by rw [List.length_map]; exact b.2 n u⟩,
    List.mem_map.mpr ⟨x,m,s⟩⟩
  intro t S d w
  apply k S d _ t
  intro i
  exact b.1 i (fun a => S (f a))
    (fun a c u na nc e => d _ _ _ na nc (p a c u e))
    (fun a ha => w _ (List.mem_map_of_mem ha))

theorem possible (h : Law B) (w : World (Profile B)) (x : X) : CanStart B x := by
  apply w.property.1 x (CanStart B)
  · rintro a b c u _ ⟨p,q⟩
    exact move B h (show B a c = true by rw [q,h.ir,p];rfl) u
  · exact fun _ m => ⟨w.val,w.property,m⟩

theorem membership_iff_isolated (h : Law B) (w : World (Profile B)) (x : X) :
    Recover (complete (Profile B)) (fun u => origin (Profile B) u x) ↔
    ∀ y, B x y = false := by
  rw [fibre]
  have r := profile_reversible B h.sym h.ir
  constructor
  · intro dec y
    cases e : B x y
    · rfl
    obtain ⟨z,k⟩ := h.full x y e
    obtain ⟨l,b,n⟩ := can_omit _ r x ⟨y,z,e,k⟩ w.property
    obtain ⟨g,u,m⟩ := possible B h w x
    have eq : complete (Profile B) ⟨g,u⟩ = complete (Profile B) ⟨l,b⟩ := by
      funext t
      exact propext ⟨fun _ => b.1 t,fun _ => u.1 t⟩
    exact (n (Eq.mp (dec _ _ eq) m)).elim
  · intro iso a b _
    have no : ¬ Joined (Profile B) x := by
      rintro ⟨y,_,p,_⟩
      rw [iso] at p
      contradiction
    have k := (unavoidable _ r x w.property).mpr no
    exact propext ⟨fun _ => k _ b.property,fun _ => k _ a.property⟩

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms transport
#print axioms move
#print axioms possible
#print axioms membership_iff_isolated
end Origins
