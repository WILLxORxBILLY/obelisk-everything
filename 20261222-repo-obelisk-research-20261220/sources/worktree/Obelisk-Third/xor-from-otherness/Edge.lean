import Std

namespace Edge
variable {X : Type} (B : X → X → Bool)

-- A derived expression in x,y has a Boolean response rule f.
-- No binary primitive, commutativity, zero or associativity is required.
theorem gate (sym : ∀ x y, B x y = B y x)
    (diag : ∀ x, B x x = false)
    (a b : X) (ab : B a b = true)
    (t : X → X → X) (f : Bool → Bool → Bool)
    (law : ∀ x y z, B (t x y) z = f (B x z) (B y z))
    (ha : B (t a b) a = true) (hb : B (t a b) b = true) :
    ∀ u v, f u v = xor u v := by
  have h01 := ha
  have h10 := hb
  rw [law,diag,sym b a,ab] at h01
  rw [law,ab,diag] at h10
  have h11 := diag (t a b)
  rw [law,sym a (t a b),sym b (t a b),ha,hb] at h11
  have h00 : f false false = false := by
    cases e : f false false with
    | false => rfl
    | true =>
      have neg (x : X) : B (t a a) x = !(B a x) := by
        rw [law]
        cases B a x <;> simp [e,h11]
      have h := neg (t a (t a a))
      rw [sym (t a a) (t a (t a a)),law,diag,
          sym a (t a a),neg,diag] at h
      rw [sym a (t a (t a a)),law,diag,neg,diag] at h
      simp [h01,h10] at h
  intro u v
  cases u <;> cases v <;> simp [h00,h01,h10,h11]

variable {I : Type}

theorem linear (sym : ∀ x y, B x y = B y x)
    (a b : X) (full : ∀ u v, ∃ x, B x a = u ∧ B x b = v)
    (t : X → X → X)
    (law : ∀ x y z, B (t x y) z = xor (B x z) (B y z))
    (g : (I → X) → X) (r : (I → Bool) → Bool)
    (uniform : ∀ xs z, B (g xs) z = r (fun i => B (xs i) z))
    (u v : I → Bool) :
    r (fun i => xor (u i) (v i)) = xor (r u) (r v) := by
  let xs := fun i => Classical.choose (full (u i) (v i))
  have ha (i : I) : B (xs i) a = u i := (Classical.choose_spec (full (u i) (v i))).1
  have hb (i : I) : B (xs i) b = v i := (Classical.choose_spec (full (u i) (v i))).2
  have h : (fun i => B (xs i) (t a b)) = fun i => xor (u i) (v i) := by
    funext i
    rw [sym,law,sym a (xs i),sym b (xs i),ha,hb]
  have p := uniform xs (t a b)
  rw [h,sym,law,sym a (g xs),sym b (g xs),uniform,uniform] at p
  have hu : (fun i => B (xs i) a) = u := funext ha
  have hv : (fun i => B (xs i) b) = v := funext hb
  rw [hu,hv] at p
  exact p.symm

-- A term with two named leaves admits uniform substitution.
def Represented (a b w : X) : Prop :=
  ∃ (t : X → X → X) (f : Bool → Bool → Bool), t a b = w ∧
    ∀ x y z, B (t x y) z = f (B x z) (B y z)

theorem growth (sym : ∀ x y, B x y = B y x)
    (diag : ∀ x, B x x = false) (a b : X) (ab : B a b = true)
    (w probe : X) (hw : Represented B a b w) (hp : Represented B a b probe)
    (active : B w probe = true)
    (newA : ¬ (B w a = false ∧ B w b = true))
    (newB : ¬ (B w a = true ∧ B w b = false)) :
    ∃ t : X → X → X, ∀ x y z, B (t x y) z = xor (B x z) (B y z) := by
  have build : ∀ u, Represented B a b u → B u a = true → B u b = true →
      ∃ t : X → X → X, ∀ x y z, B (t x y) z = xor (B x z) (B y z) := by
    rintro u ⟨t,f,e,law⟩ h k
    rw [← e] at h k
    exact ⟨t,fun x y z => (law x y z).trans (gate B sym diag a b ab t f law h k _ _)⟩
  cases wa : B w a <;> cases wb : B w b
  · obtain ⟨t,f,e,law⟩ := hw
    obtain ⟨p,g,j,read⟩ := hp
    rw [sym,← j,read,sym a w,sym b w,wa,wb] at active
    apply build (p w w)
    · exact ⟨fun x y => p (t x y) (t x y), fun x y => g (f x y) (f x y),
        by simp [e], by intro x y z; rw [read,law]⟩
    · rw [read,wa,active]
    · rw [read,wb,active]
  · exact False.elim (newA ⟨wa,wb⟩)
  · exact False.elim (newB ⟨wa,wb⟩)
  · exact build w hw wa wb

theorem four (sym : ∀ x y, B x y = B y x)
    (diag : ∀ x, B x x = false) (a b : X) (ab : B a b = true)
    (t : X → X → X) (law : ∀ x y z, B (t x y) z = xor (B x z) (B y z)) :
    ∀ u v : Bool, ∃ x, B x a = u ∧ B x b = v := by
  intro u v
  cases u <;> cases v
  · exact ⟨t a a, by simp [law]⟩
  · exact ⟨a,diag a,ab⟩
  · exact ⟨b,(sym _ _).trans ab,diag b⟩
  · exact ⟨t a b,by simp [law,diag,sym b a,ab]⟩

-- Different gates, arbitrary index types. A balanced split is unnecessary.
theorem two_tests {J : Type}
    (sym : ∀ x y, B x y = B y x)
    (diag : ∀ x, B x x = false) (a b : X) (ab : B a b = true)
    (g : (I → X) → X) (r : (I → Bool) → Bool)
    (gl : ∀ xs z, B (g xs) z = r (fun i => B (xs i) z))
    (h : (J → X) → X) (s : (J → Bool) → Bool)
    (hl : ∀ xs z, B (h xs) z = s (fun i => B (xs i) z))
    (p : I → Bool) (equal : r p = r (fun i => !(p i)))
    (u v : J → Bool) (win : s u = true) (win' : s v = true)
    (dis : ∀ j, u j = true → v j = false) :
    ∃ t : X → X → X, ∀ x y z, B (t x y) z = xor (B x z) (B y z) := by
  let k := fun x y => g (fun i => if p i then y else x)
  let f := fun x y : Bool => r (fun i => if p i then y else x)
  have kl (x y z : X) : B (k x y) z = f (B x z) (B y z) := by
    unfold k f
    rw [gl]
    apply congrArg r
    funext i
    cases p i <;> rfl
  have ka : B (k a b) a = r p := by
    rw [kl,diag,sym b a,ab]
    simp [f]
  have kb : B (k a b) b = r p := by
    rw [kl,ab,diag,equal]
    unfold f
    apply congrArg r
    funext i
    cases p i <;> rfl
  cases e : r p with
  | true =>
    exact ⟨k, fun x y z => (kl x y z).trans
      (gate B sym diag a b ab k f kl (ka.trans e) (kb.trans e) _ _)⟩
  | false =>
    let t := fun x y => h (fun j => if u j then y else if v j then x else k x y)
    let d := fun x y : Bool => s (fun j => if u j then y else if v j then x else f x y)
    have tl (x y z : X) : B (t x y) z = d (B x z) (B y z) := by
      unfold t d
      rw [hl]
      apply congrArg s
      funext j
      cases u j <;> cases v j <;> simp [kl]
    have ta : B (t a b) a = true := by
      unfold t
      rw [hl]
      refine Eq.trans ?_ win
      apply congrArg s
      funext j
      cases u j <;> cases v j <;> simp [ka,e,diag,sym b a,ab]
    have tb : B (t a b) b = true := by
      unfold t
      rw [hl]
      refine Eq.trans ?_ win'
      apply congrArg s
      funext j
      cases hu : u j with
      | true => simp [dis j hu,diag]
      | false => cases v j <;> simp [kb,e,ab]
    exact ⟨t, fun x y z => (tl x y z).trans (gate B sym diag a b ab t d tl ta tb _ _)⟩
end Edge
