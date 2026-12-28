import One
import Free

namespace Obelisk.One
open Universal Forcing.Progression
noncomputable section
variable {P : Type}

def Room (P : Type) : Prop := ∀ a b : P, a ≠ b → ∃ c, a ≠ c ∧ b ≠ c

theorem of_triple {u v w : P} (uv : u ≠ v) (uw : u ≠ w) (vw : v ≠ w) : Room P := by
  intro a b _
  by_cases au : a = u <;> by_cases bu : b = u
  all_goals try exact ⟨u,au,bu⟩
  all_goals by_cases av : a = v <;> by_cases bv : b = v
  all_goals first | exact ⟨v,av,bv⟩ | exact ⟨w,by grind,by grind⟩

namespace Law
variable {H : Op P} (h : Law H) (m : Room P)
include h m

theorem sample_move (a b p : P) (ab : a ≠ b) (ap : a ≠ p) :
    pull H a b p b = s H a b p ∧ push H a b p b = p := by
  have fb : s H a b b = b := ((h.exchange m).fixed _ _ ab _).mpr (.inr rfl)
  by_cases e : p = b
  · simp [pull,push,e,fb]
  have aux : s H b p a ≠ a := by
    intro k
    exact (((h.exchange m).fixed _ _ (Ne.symm e) a).mp k).elim ab ap
  have r : s H a (s H b p a) b = p :=
    (h.exchange m).reciprocal (Ne.symm e) (Ne.symm aux) rfl
  simp only [pull,push,e,ite_false,fb,r,and_self]

theorem gap (a b d : P) (ab : a ≠ b) (ad : a ≠ d) (bd : b ≠ d) :
    (h.exchange m).gap a b d := by
  let L := h.exchange m
  let c := s H b d a
  have ac : a ≠ c := fun e => ((L.fixed b d bd a).mp e.symm).elim ab ad
  have gc : s H a c b = d := L.reciprocal bd ac rfl
  have bc : b ≠ c := by
    intro k
    rw [← k] at gc
    exact bd (((L.fixed a b ab b).mpr (.inr rfl)).symm.trans gc)
  have read (p : P) (hp : L.imageOf a b d p) :
      a ≠ p ∧ sample H a b (s H a b) (s H a c) p := by
    rcases hp with eq | ⟨t,ta,tb,eq⟩
    · exact ⟨eq.symm ▸ ab, .inl eq⟩
    have k : t ≠ L.s a b t :=
      fun e => ((L.fixed a b ab t).mp e.symm).elim ta tb
    have swap : L.s t (L.s a b t) a = b := L.reciprocal ab k rfl
    have ap : a ≠ p := by
      intro e
      have v := L.twice t (L.s a b t) d
      rw [eq,← e,swap] at v
      exact bd v
    exact ⟨ap,.inr ⟨Ne.symm ap,t,ta,tb,by rw [gc]; exact eq⟩⟩
  intro p q hp hq
  obtain ⟨ap,rp⟩ := read p hp
  obtain ⟨aq,rq⟩ := read q hq
  have no := (h a b c ab ac (s H a b) (s H a c) (.inl rfl) (.inl rfl)
      p q rp rq a a b).not.mpr (not_or.mpr ⟨bc,Ne.symm ab⟩)
  simp only [diag,id_eq,(h.sample_move m a b p ab ap).1,
    (h.sample_move m a b q ab aq).2] at no
  have fa : s H a b a = a := h.anchor m a b ab
  have fb : s H a b b = b := (L.fixed a b ab b).mpr (.inr rfl)
  rw [h.carry,fa,h.twice,show s H a b c = s H b (s H a b d) a by
    unfold c; rw [h.carry,fa,fb]] at no
  exact no
end Law

section Consequences
variable {A : Type} [Zero A] {H : Op (Option A)}

theorem room {e : A} (he : e ≠ 0) : Room (Option A) :=
  of_triple (show none ≠ some e by simp) (show none ≠ some (0:A) by simp)
    (fun k => he (Option.some.inj k))

theorem Law.free (h : Law H) (e : A) (he : e ≠ 0) :
    Free (h.exchange (room he)).T e :=
  (h.exchange (room he)).free_of_gap e he
    (h.gap (room he) _ _ _ (by simp) (by simp) (fun k => he (Option.some.inj k.symm)))

theorem Law.rational (h : Law H) (e : A) (he : e ≠ 0) (m n k l : ℕ) (hn : 0 < n) (hl : 0 < l) :
    let E := h.exchange (room he)
    E.port e m n = E.port e k l ↔ m*l = k*n :=
  (h.exchange (room he)).fractions e (h.free e he) m n k l hn hl

theorem Law.split (h : Law H) (e : A) (he : e ≠ 0) :
    s H none (some e) (some 0) ≠ s H none (some 0) (some e) := by
  let L := h.exchange (room he)
  have mt : L.T e (L.R 0 e) = 0 := by
    rw [Exchange.T,L.rr]
    have t := L.rr (L.mid e) 0
    rwa [L.mid_spec] at t
  have dbl := L.rc (L.mid e) 0 (L.R (L.mid e) 0)
  rw [L.rr,L.mid_spec] at dbl
  change L.T e e = L.R e 0 at dbl
  intro same
  change L.s none (some e) (some 0) = L.s none (some 0) (some e) at same
  rw [L.point,L.point,Option.some.injEq] at same
  apply h.free e he 3 (by decide)
  change L.T e (L.T e (L.T e 0)) = 0
  rw [L.t0,dbl,same,mt]

end Consequences
end
end Obelisk.One
#print axioms Obelisk.One.Law.gap
#print axioms Obelisk.One.Law.free
#print axioms Obelisk.One.Law.rational
#print axioms Obelisk.One.Law.split
