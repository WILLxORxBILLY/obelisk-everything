import Obelisk.Recovery

namespace Individual
variable {V E : Type}

structure Layout (V E : Type) where
  l : E → V
  r : E → V
  clean : ∀ e, l e ≠ r e
  seen : ∀ v, ∃ e, l e = v ∨ r e = v

def record (g : Layout V E) (x : V → Bool) (e : E) : Bool :=
  x (g.l e) ^^ x (g.r e)

def Minimal (C : (E → Bool) → Prop) (d : E → Bool) :=
  ∀ s, C s → (∃ e, s e = true) → (∀ e, s e = true → d e = true) → s = d

def Whole (C : (E → Bool) → Prop) (d : E → Bool) :=
  ∀ p : E → Bool,
    (∃ i, d i = false ∧ p i = false) →
    (∃ j, d j = false ∧ p j = true) →
    (∀ s t, C s → C t → ∃ u, C u ∧ ∀ e, d e = false →
      u e = if p e then t e else s e) → False

theorem forced (g : Layout V E) (x : V → Bool)
    (hit : ∃ e, record g x e = true)
    (small : Minimal (fun s => ∃ y, record g y = s) (record g x))
    (whole : Whole (fun s => ∃ y, record g y = s) (record g x)) :
    ∃ b : Bool, ∃ v, x v = b ∧ ∀ w, x w = b → v = w := by
  classical
  let p := fun e => x (g.l e)
  have absent : ∃ b : Bool, ¬ ∃ i, record g x i = false ∧ p i = b := by
    apply Classical.byContradiction
    intro h
    have both : ∀ b : Bool, ∃ i, record g x i = false ∧ p i = b :=
      fun b => Classical.byContradiction (fun hb => h ⟨b, hb⟩)
    apply whole p (both false) (both true)
    rintro _ _ ⟨y,rfl⟩ ⟨z,rfl⟩
    let a := fun v => if x v then z v else y v
    refine ⟨record g a, ⟨a,rfl⟩, ?_⟩
    intro e he
    unfold record at *
    unfold p a
    cases hl : x (g.l e) <;> cases hr : x (g.r e) <;> simp_all
  obtain ⟨b,hb⟩ := absent
  have star (v : V) (hv : x v = b) :
      record g (fun u => decide (u = v)) = record g x := by
    refine small _ ⟨_,rfl⟩ ?_ ?_
    · obtain ⟨e,h⟩ := g.seen v
      refine ⟨e, ?_⟩
      rcases h with rfl | rfl
      · simp [record, Ne.symm (g.clean e)]
      · simp [record, g.clean e]
    · intro e he
      cases hd : record g x e with
      | true => rfl
      | false =>
        exfalso
        apply hb
        refine ⟨e,hd,?_⟩
        unfold p
        by_cases hl : g.l e = v
        · exact hl.symm ▸ hv
        have hr : g.r e = v := by
          apply Classical.byContradiction
          intro hn
          simp [record,hl,hn] at he
        unfold record at hd
        rw [hr,hv] at hd
        cases h : x (g.l e) <;> cases b <;> simp_all
  have occ : ∃ v, x v = b := by
    obtain ⟨e,he⟩ := hit
    unfold record at he
    cases b <;> cases hl : x (g.l e) <;> cases hr : x (g.r e) <;>
      first | exact ⟨g.l e,hl⟩ | exact ⟨g.r e,hr⟩ | simp [hl,hr] at he
  obtain ⟨v,hv⟩ := occ
  refine ⟨b,v,hv,?_⟩
  intro w hw
  apply Classical.byContradiction
  intro h
  obtain ⟨e,he⟩ := g.seen v
  have same := congrFun ((star v hv).trans (star w hw).symm) e
  rcases he with rfl | rfl
  · have hr : g.r e ≠ w := by
      intro eq
      exact hb ⟨e, by simp [record,eq,hv,hw], hv⟩
    simp [record,h,hr,Ne.symm (g.clean e)] at same
  · have hl : g.l e ≠ w := by
      intro eq
      exact hb ⟨e, by simp [record,eq,hv,hw], by simp [p,eq,hw]⟩
    simp [record,h,hl,g.clean e] at same
end Individual

namespace Individual
-- true = star, false = path. The third bit is read at the far end.
def answers (star : Bool) (a b c d : Bool) :=
  (a ^^ b, b ^^ c, (if star then b else c) ^^ d)
def supportOf (star : Bool) (r : Bool × Bool × Bool) :=
  ∃ a b c d, answers star a b c d = r
def one110 (star : Bool) : Bool :=
  decide ((true,true,false) = answers star true false false false ∨
          (true,true,false) = answers star false true false false ∨
          (true,true,false) = answers star false false true false ∨
          (true,true,false) = answers star false false false true)
theorem sameRecords : supportOf false = supportOf true := by
  funext r
  obtain ⟨x,y,z⟩ := r
  cases x <;> cases y <;> cases z <;> apply propext <;> unfold supportOf <;> decide

def Recovers {X Y Z : Type} (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

theorem collision : ¬ Recovers supportOf one110 := by
  intro h
  have bad := (Obelisk.recovery_iff_constant_on_fibres supportOf one110).mp h
    false true sameRecords
  contradiction

theorem minimumRepair {Y : Type} (extra : Bool → Y) :
    Recovers (fun s => (supportOf s, extra s)) one110 ↔ extra false ≠ extra true := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h eq
    have bad := h false true (Prod.ext sameRecords eq)
    contradiction
  · intro h x y e
    have a := congrArg Prod.snd e
    change extra x = extra y at a
    cases x <;> cases y <;> first | rfl | exact False.elim (h a) | exact False.elim (h a.symm)
end Individual

namespace Individual
variable {X Y T Z : Type}

theorem obstruction (read : X → Y) (target : X → T) (x y : X)
    (same : read x = read y) (diff : target x ≠ target y) :
    ¬ Recovers read target :=
  fun h => diff ((Obelisk.recovery_iff_constant_on_fibres read target).mp h x y same)

theorem repairCriterion (read : X → Y) (target : X → T) (extra : X → Z) :
    Recovers (fun x => (read x, extra x)) target ↔
    ∀ x y, read x = read y → target x ≠ target y → extra x ≠ extra y := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y same diff eq
    exact diff (h x y (Prod.ext same eq))
  · intro h x y eq
    exact Classical.byContradiction (fun bad =>
      h x y (congrArg Prod.fst eq) bad (congrArg Prod.snd eq))
end Individual
