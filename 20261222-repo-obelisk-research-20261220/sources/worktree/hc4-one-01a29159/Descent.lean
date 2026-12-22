import Price
namespace RecCost
variable {X Y : Type} {V : Bank X} {W : Bank Y} {k : Nat} {t : Bit X}
theorem pullFree {e : Y → X} (m : ∀ a ∈ V, Free W (a ∘ e)) {a} (ha : Free V a) :
    Free W (a ∘ e) := by
  induction ha with
  | raw p => exact m _ p
  | const b => exact .const b
  | plus _ _ i j => exact .plus i j
theorem pull {e : Y → X} (m : ∀ a ∈ V, Free W (a ∘ e)) (h : Build k V {t}) :
    Build k W {t ∘ e} := by
  induction k generalizing V W with
  | zero =>
    intro f hf
    rw [Set.mem_singleton_iff.mp hf]
    exact pullFree m (h t rfl)
  | succ k ih =>
    obtain ⟨a,b,ha,hb,r⟩ := h
    refine ⟨_,_,pullFree m ha,pullFree m hb,ih ?_ r⟩
    intro f hf
    rcases Set.mem_insert_iff.mp hf with rfl|p
    · exact .raw (Set.mem_insert _ _)
    · exact transfer (fun _ hx => .raw (Set.mem_insert_of_mem _ hx)) (m f p)

def aligns (e : Y → Bool → X) (p q : X) (f : Bit X) :=
  ∀ y, f (e y true) = (f (e y false) ^^ (f p ^^ f q))
variable {e : Y → Bool → X} {p q : X}
theorem aligned (m : ∀ f ∈ V, aligns e p q f) {f} (h : Free V f) : aligns e p q f := by
  induction h with
  | raw h => exact m _ h
  | const b => intro y; cases b <;> rfl
  | @plus a b _ _ i j =>
    intro y
    simp only [add, i y, j y]
    generalize a (e y false) = aa
    generalize b (e y false) = bb
    revert aa bb
    generalize a p = u, a q = v, b p = w, b q = z
    revert u v w z
    decide

theorem descent [Nonempty Y] (m : ∀ f ∈ V, aligns e p q f)
    (outside : t p ≠ t q) (inside : ∀ y, t (e y true) = t (e y false))
    (base : ∀ f ∈ V, Free W (fun y => f (e y false)))
    (h : Build k V {t}) :
    ∃ l, l < k ∧ Build l W {fun y => t (e y false)} := by
  let z := fun y => e y false
  induction k generalizing V W with
  | zero =>
    obtain ⟨y⟩ := ‹Nonempty Y›
    have v := aligned m (h t rfl) y
    rw [inside] at v
    cases hp : t p <;> cases hq : t q <;> simp_all
  | succ k ih =>
    obtain ⟨a,b,ha,hb,r⟩ := h
    have save (c : Bit X) (hc : Free V c) (hne : c p ≠ c q)
        (kill : ∀ x, c x = false → cross a b x = false) :
        Build k W {fun y => t (e y false)} := by
      let d := fun y => e y (c (z y))
      have hh : ∀ y, c (d y) = false := by
        intro y
        change c (e y (c (e y false))) = false
        cases hy : c (e y false)
        · exact hy
        · rw [aligned m hc, hy]
          cases hp : c p <;> cases hq : c q <;> simp_all
      have ht : t ∘ d = fun y => t (e y false) := by
        funext y
        change t (e y (c (z y))) = _
        cases c (z y)
        · rfl
        · exact inside y
      rw [← ht]
      apply pull _ r
      intro f hf
      rcases Set.mem_insert_iff.mp hf with rfl|u
      · have he : cross a b ∘ d = fun _ => false := funext fun y => kill _ (hh y)
        rw [he]
        exact .const false
      · have he : f ∘ d = add (f ∘ z) (if f p = f q then (fun _ => false) else c ∘ z) := by
          funext y
          change f (e y (c (z y))) = _
          cases hy : c (z y) <;> simp only [add, Function.comp_apply]
          · split <;> simp [hy] <;> rfl
          · rw [m f u y]
            cases hp : f p <;> cases hq : f q <;> simp [hy,z] at *
        rw [he]
        apply Free.plus (base f u)
        split
        · exact .const false
        · exact pullFree (e := z) base hc
    by_cases ca : a p = a q
    · by_cases cb : b p = b q
      · have m' : ∀ f ∈ insert (cross a b) V, aligns e p q f := by
          intro f hf
          rcases Set.mem_insert_iff.mp hf with rfl|u
          · intro y
            simp [cross_eq,aligned m ha y,aligned m hb y,ca,cb]
          · exact m f u
        have b' : ∀ f ∈ insert (cross a b) V, Free (insert (cross (a ∘ z) (b ∘ z)) W)
            (fun y => f (e y false)) := by
          intro f hf
          rcases Set.mem_insert_iff.mp hf with rfl|u
          · exact .raw (Set.mem_insert _ _)
          · exact transfer (fun _ hx => .raw (Set.mem_insert_of_mem _ hx)) (base f u)
        obtain ⟨l,hl,hb'⟩ := ih m' b' r
        exact ⟨l+1,by omega,_,_,pullFree (e := z) base ha,pullFree (e := z) base hb,hb'⟩
      · exact ⟨k,by omega,save b hb cb (by intro x h; simp [cross_eq,h])⟩
    · exact ⟨k,by omega,save a ha ca (by intro x h; simp [cross_eq,h])⟩
#print axioms descent

theorem six [Nonempty Y] [Fintype Y] (m : ∀ f ∈ V, aligns e p q f)
    (outside : t p ≠ t q) (inside : ∀ y, t (e y true) = t (e y false))
    (base : ∀ f ∈ V, Free W (fun y => f (e y false)))
    (aff : ∀ f, Free W f → (128 : ℤ) ∣ mass f)
    (count : mass (fun y => t (e y false)) = 100)
    (h : Build k V {t}) : 6 ≤ k := by
  obtain ⟨l,hl,hh⟩ := descent m outside inside base h
  have u := price 128 1 (by intro f hf; simpa using aff f hf) hh
  rw [count] at u
  by_contra bad
  have le : l ≤ 4 := by omega
  interval_cases l <;> norm_num at u
#print axioms six
end RecCost
