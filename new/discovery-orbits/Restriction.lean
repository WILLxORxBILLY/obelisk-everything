import Exchange

namespace Orbit
open ObeliskChain ForceDiscovery
variable {X : Type}
abbrev Bank (X : Type) := List (Wire X)
def Holds (P : X → Prop) (W : Bank X) (t : Wire X) :=
  ∃ u, Aff W u ∧ ∀ x, P x → t x = u x

theorem lift_aff (P : X → Prop) (B W : Bank X)
    (sub : ∀ b ∈ B, Holds P W b) (t : Wire X) (ht : Aff B t) : Holds P W t := by
  obtain ⟨c,U,h,e⟩ := ht
  rw [funext e]
  clear e
  induction U with
  | nil => exact ⟨_,⟨c,[],by simp,fun _ => rfl⟩,fun _ _ => rfl⟩
  | cons b l ih =>
    obtain ⟨u,hu,eu⟩ := sub b (h b (by simp))
    obtain ⟨v,hv,ev⟩ := ih (fun z hz => h z (List.mem_cons_of_mem b hz))
    refine ⟨_,aff_xor W u v hu hv,fun x hx => ?_⟩
    rw [← eu x hx, ← ev x hx]
    simp only [affv,xs,List.foldr_cons]
    generalize List.foldr _ _ l = z
    cases c <;> cases b x <;> cases z <;> rfl

theorem one_cut (V : Bank X) (p a b : Wire X) (o : X)
    (ha : Aff (V ++ [p]) a) (hb : Aff (V ++ [p]) b) :
    ∃ l, Aff V l ∧ Holds (fun x => l x = l o) (V ++ [p]) (fun x => a x && b x) := by
  have zero : Aff (V ++ [p]) (fun _ => false) := ⟨false,[],by simp,fun _ => rfl⟩
  by_cases h : Aff V a
  · refine ⟨a,h,?_⟩
    cases e : a o
    · exact ⟨_,zero,by intro x hx; simp [hx,e]⟩
    · exact ⟨_,hb,by intro x hx; simp [hx,e]⟩
  by_cases f : Aff V b
  · refine ⟨b,f,?_⟩
    cases e : b o
    · exact ⟨_,zero,by intro x hx; simp [hx,e]⟩
    · exact ⟨_,ha,by intro x hx; simp [hx,e]⟩
  have strip : ∀ t, Aff (V ++ [p]) t → ¬ Aff V t → Aff V (fun x => xor (t x) (p x)) := by
    rintro t ⟨c,U,s,e⟩ hn
    have v := ForceDiscovery.split V p U s c
    rw [← funext e] at v
    exact v.resolve_left hn
  have both := aff_xor V _ _ (strip a ha h) (strip b hb f)
  have eq : (fun x => xor (xor (a x) (p x)) (xor (b x) (p x))) =
      (fun x => xor (a x) (b x)) := by
    funext x; cases a x <;> cases b x <;> cases p x <;> rfl
  rw [eq] at both
  refine ⟨_,both,?_⟩
  cases e : xor (a o) (b o)
  · refine ⟨_,ha,?_⟩
    intro x hx
    change (a x && b x) = _; cases ea : a x <;> cases eb : b x <;> simp [ea,eb] at hx ⊢
  · refine ⟨_,zero,?_⟩
    intro x hx
    change (a x && b x) = _; cases ea : a x <;> cases eb : b x <;> simp [ea,eb] at hx ⊢

theorem restrict_aux (V : Bank X) (p : Wire X) (o : X) (k : Nat)
    (B T : Bank X) (P : X → Prop) (sub : ∀ b ∈ B, Holds P (V ++ [p]) b)
    (sol : Build k B T) :
    ∃ L : Bank X, L.length = k ∧ (∀ l ∈ L, Aff V l) ∧
      ∀ t ∈ T, Holds (fun x => P x ∧ ∀ l ∈ L, l x = l o) (V ++ [p]) t := by
  induction k generalizing P B with
  | zero =>
    refine ⟨[],rfl,by simp,?_⟩
    simpa using (show ∀ t ∈ T, Holds P (V ++ [p]) t from fun t ht =>
      lift_aff P B _ sub t (sol t ht))
  | succ k ih =>
    obtain ⟨a,b,ha,hb,rest⟩ := sol
    obtain ⟨u,hu,eu⟩ := lift_aff P B _ sub a ha
    obtain ⟨v,hv,ev⟩ := lift_aff P B _ sub b hb
    obtain ⟨l,hl,w,hw,ew⟩ := one_cut V p u v o hu hv
    let Q := fun x => P x ∧ l x = l o
    have ext : ∀ z ∈ B ++ [fun x => a x && b x], Holds Q (V ++ [p]) z := by
      intro z hz
      rw [List.mem_append,List.mem_singleton] at hz
      rcases hz with hz | rfl
      · obtain ⟨t,ht,e⟩ := sub z hz
        exact ⟨t,ht,fun x hx => e x hx.1⟩
      · exact ⟨w,hw,fun x hx => by change (a x && b x) = w x; rw [eu x hx.1,ev x hx.1]; exact ew x hx.2⟩
    obtain ⟨L,len,free,good⟩ := ih _ Q ext rest
    refine ⟨l::L,by simp [len],by simp [hl]; exact free,?_⟩
    intro t ht
    obtain ⟨y,hy,e⟩ := good t ht
    exact ⟨y,hy,fun x hx => e x ⟨⟨hx.1,hx.2 l (by simp)⟩,
      fun z hz => hx.2 z (List.mem_cons_of_mem _ hz)⟩⟩

theorem one_grant (V T : Bank X) (p : Wire X) (o : X) (k : Nat)
    (sol : Build k (V ++ [p]) T) :
    ∃ L : Bank X, L.length = k ∧ (∀ l ∈ L, Aff V l) ∧
      ∀ t ∈ T, Holds (fun x => ∀ l ∈ L, l x = l o) (V ++ [p]) t := by
  simpa using restrict_aux V p o k _ T (fun _ => True)
    (fun z hz => ⟨z,raw hz,fun _ _ => rfl⟩) sol
#print axioms one_grant
end Orbit
