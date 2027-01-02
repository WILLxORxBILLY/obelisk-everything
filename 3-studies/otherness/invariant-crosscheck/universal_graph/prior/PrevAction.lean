import PrevLift
namespace Anonymous
open Obelisk.One PortPairs PortChoice Classical
noncomputable section
variable {P Q : Type} {H : Op P} {K : Op Q}

def motion (h : Axiom H) (x : Act H) : P ≃ P :=
  (show Function.Involutive x.val from twice h x).toPerm

def carries (H : Op P) (i : P ≃ P) :=
  ∀ a b c, i (s H a b c) = s H (i a) (i b) (i c)

theorem acts (h : Axiom H) (x : Act H) : carries H (motion h x) := by
  intro a b c
  obtain ⟨u,v,_,e⟩ := x.property
  change x.val _ = s H (x.val _) (x.val _) (x.val _)
  rw [e]
  exact ((axiom_iff H).mp h).carry u v a b c

def send {i : P ≃ P} (t : carries H i) (x : Act H) : Act H :=
  ⟨fun p => i (x.val (i.symm p)), by
    obtain ⟨a,b,ab,e⟩ := x.property
    refine ⟨i a,i b,i.injective.ne ab,?_⟩
    funext p
    rw [e,t,i.apply_symm_apply]⟩

def permute {i : P ≃ P} (t : carries H i) : Act H ≃ Act H := by
  have r : carries H i.symm := by
    intro a b c
    apply i.injective
    rw [i.apply_symm_apply,t,i.apply_symm_apply,i.apply_symm_apply,i.apply_symm_apply]
  exact ⟨send t,send r,
    fun x => Subtype.ext (funext fun p => by simp [send]),
    fun x => Subtype.ext (funext fun p => by simp [send])⟩

theorem permute_pair {i : P ≃ P} (t : carries H i) {a b : P} (ab : a ≠ b) :
    permute t (pair H ab) = pair H (i.injective.ne ab) := by
  apply Subtype.ext
  funext p
  change i (s H a b (i.symm p)) = s H (i a) (i b) p
  rw [t,i.apply_symm_apply]

theorem permute_iso {i : P ≃ P} (t : carries H i) : Iso (permute t) := by
  intro x y
  have e (x : Act H) (p : P) : (permute t x).val (i p) = i (x.val p) := by
    change i (x.val (i.symm (i p))) = _
    rw [i.symm_apply_apply]
  simp only [OrderFree,ne_eq,(permute t).injective.eq_iff]
  rw [i.surjective.forall]
  simp only [e,i.injective.eq_iff]

def turn (h : Axiom H) (x : Act H) := permute (acts h x)

theorem turn_fixed (h : Axiom H) (x y : Act H) :
    turn h x y = y ↔ x = y ∨ OrderFree x y := by
  change (⟨fun p => x.val (y.val (x.val p)),_⟩ : Act H) = y ↔ _
  constructor
  · intro eq
    by_cases xy : x = y
    · exact .inl xy
    refine .inr ⟨xy,?_⟩
    intro p
    have k := congrFun (congrArg Subtype.val eq) (x.val p)
    change x.val (y.val (x.val (x.val p))) = _ at k
    rwa [twice h x] at k
  · rintro (rfl|⟨_,e⟩)
    · exact Subtype.ext (funext fun p => twice h x (x.val p))
    · exact Subtype.ext (funext fun p => (e (x.val p)).trans (congrArg y.val (twice h x p)))

theorem few_fixed (h : Axiom H) (m : Room P) (x : Act H) (i : P ≃ P)
    (fix : ∀ y : Act H, (∀ a, y.val (i a) = i (y.val a)) → x = y ∨ OrderFree x y)
    (t : carries H i) : {p | i p = p}.Finite := by
  by_cases ex : ∃ p, i p = p
  · obtain ⟨p,hp⟩ := ex
    obtain ⟨a,b,ab,eq⟩ := x.property
    apply (Set.toFinite ({p,x.val p,a,b} : Set P)).subset
    intro q hq
    change i q = q at hq
    by_cases pq : p = q
    · exact .inl pq.symm
    have k := fix (pair H pq) (fun u => by
      change s H p q (i u) = i (s H p q u)
      rw [t,hp,hq])
    rcases k with j|u
    · have qx := ((fixes_both h m x pq).mpr j).2
      rw [eq] at qx
      exact .inr (.inr ((fixed h m ab q).mp qx))
    · exact .inr (.inl ((switch h m x pq).mp u).symm)
  · exact Set.finite_empty.subset fun p k => (ex ⟨p,k⟩).elim

theorem cofinite_action (h : Axiom H) (m : Room P) (x : Act H) (i : P ≃ P)
    (t : carries H i) (finite : {p | i p ≠ x.val p}.Finite) : i = motion h x := by
  obtain ⟨u,v,uv,_⟩ := x.property
  obtain ⟨w,uw,vw⟩ := m u v uv
  have := h.infinite uv uw vw
  apply Equiv.ext
  intro p
  let bad := {z | i z ≠ x.val z}
  have fin : bad.Finite := finite
  obtain ⟨d,hd⟩ := (fin.insert p).exists_notMem
  simp only [Set.mem_insert_iff,not_or] at hd
  have pd := Ne.symm hd.1
  let y := pair H pd
  have fs := fin.preimage (motion h y).injective.injOn
  obtain ⟨b,hb⟩ := (((fin.union fs).insert p).insert d).exists_notMem
  simp only [Set.mem_insert_iff,Set.mem_union,Set.mem_preimage,not_or] at hb
  have bc : b ≠ y.val b := fun eq => ((fixed h m pd b).mp eq.symm).elim hb.2.1 hb.1
  have step : s H b (y.val b) p = d := (((axiom_iff H).mp h).exchange m).reciprocal pd bc rfl
  have ib : i b = x.val b := not_not.mp hb.2.2.1
  have ic : i (y.val b) = x.val (y.val b) := not_not.mp hb.2.2.2
  have id' : i d = x.val d := not_not.mp hd.2
  have back : s H b (y.val b) d = p := by rw [← step]; exact ((axiom_iff H).mp h).twice _ _ _
  rw [← back,t,acts h x,ib,ic,id']
  rfl
end
end Anonymous
-- AUDIT
#print axioms Anonymous.acts
#print axioms Anonymous.permute_pair
#print axioms Anonymous.permute_iso
#print axioms Anonymous.turn_fixed
#print axioms Anonymous.few_fixed
#print axioms Anonymous.cofinite_action
