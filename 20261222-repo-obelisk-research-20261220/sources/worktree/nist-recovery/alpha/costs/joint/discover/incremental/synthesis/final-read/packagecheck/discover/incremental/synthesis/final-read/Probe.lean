import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
open ObeliskSearch
theorem retainedFuture {I : Type} (s t : I → Prop) :
    SameFuture (fun i x : I => x = i) s t ↔ ∀ i, s i ↔ t i := by
  have h : Irredundant (fun i x : I => x = i) := by
    intro i j ne
    exact ⟨j,rfl,Ne.symm ne⟩
  simpa [Hit] using memory_iff h s t

-- A record-dependent experiment is permitted to choose a single read per record.
theorem routedRead {X R Q V Y : Type} (old : X → R) (read : Q → X → V)
    (choose : R → Q) (target : X → Y) :
    (∃ d : {w // ∃ x, (old x,read (choose (old x)) x) = w} → Y,
      ∀ x, d ⟨(old x,read (choose (old x)) x),x,rfl⟩ = target x) ↔
    ∀ x y, old x = old y → target x ≠ target y →
      read (choose (old x)) x ≠ read (choose (old x)) y := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x => (old x,read (choose (old x)) x)) target]
  constructor
  · intro h x y e ne k
    apply ne
    apply h
    apply Prod.ext e
    change read (choose (old x)) x = read (choose (old y)) y
    rw [← e]
    exact k
  · intro h x y e
    have a : old x = old y := congrArg Prod.fst e
    have b : read (choose (old x)) x = read (choose (old y)) y := congrArg Prod.snd e
    rw [← a] at b
    apply Classical.byContradiction
    intro ne
    exact h x y a ne b

#print axioms retainedFuture
#print axioms routedRead

-- Targets may have ties. Good x y says that plan y attains the full-information
-- optimum on source x. The first choice may use only the bounded record.
theorem oneReadIff {X S Q V Y : Type} (state : X → S) (query : Q → X → V)
    (good : X → Y → Prop) :
    (∃ (ask : S → Q) (decode : S → V → Y), ∀ x,
       good x (decode (state x) (query (ask (state x)) x))) ↔
    ∀ s, ∃ q, ∀ v, ∃ y, ∀ x, state x = s → query q x = v → good x y := by
  constructor
  · rintro ⟨ask,decode,ok⟩ s
    refine ⟨ask s, fun v => ⟨decode s v, ?_⟩⟩
    intro x a b
    have h := ok x
    rw [a,b] at h
    exact h
  · intro h
    let ask := fun s => Classical.choose (h s)
    have k : ∀ s v, ∃ y, ∀ x, state x = s → query (ask s) x = v → good x y :=
      fun s => Classical.choose_spec (h s)
    exact ⟨ask,fun s v => Classical.choose (k s v),fun x =>
     Classical.choose_spec (k (state x) (query (ask (state x)) x)) x rfl rfl⟩

theorem fixedFails {X S Q V Y : Type} (state : X → S) (query : Q → X → V)
    (good : X → Y → Prop)
    (obstruction : ∀ q, ∃ s v, ∀ y, ∃ x, state x = s ∧ query q x = v ∧ ¬good x y) :
    ¬ ∃ (q : Q) (decode : S → V → Y), ∀ x,
      good x (decode (state x) (query q x)) := by
  rintro ⟨q,decode,ok⟩
  obtain ⟨s,v,h⟩ := obstruction q
  obtain ⟨x,e,f,bad⟩ := h (decode s v)
  have p := ok x
  rw [e,f] at p
  exact bad p

#print axioms oneReadIff
#print axioms fixedFails
