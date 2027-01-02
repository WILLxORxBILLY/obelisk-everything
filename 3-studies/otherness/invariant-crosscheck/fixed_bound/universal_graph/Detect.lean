import Star
namespace Blind
open Obelisk.One PortPairs PortChoice Anonymous Classical
noncomputable section
variable {V P : Type} {H : Op P}

def read (G : Graph V) (T : V → V ≃ V) (x y : V) :=
  x ≠ y ∧ ∃ S, Star G T S ∧ S x ∧ S y

section
variable {h : Axiom H} (m : Room P) {S : Act H → Prop} (c : Star OrderFree (turn h) S)
include m c

theorem some_leaf (x : Act H) (sx : S x) : ∃ a, x.val a = a ∧ leaf S x a := by
  obtain ⟨a,b,ab,eq⟩ := x.property
  have w : x = pair H ab := Subtype.ext eq
  subst x
  rcases one_leaf m c ab sx with l|l
  · exact ⟨a,(fixed h m ab _).mpr (.inl rfl),l⟩
  · exact ⟨b,(fixed h m ab _).mpr (.inr rfl),l⟩

theorem must_meet (x y : Act H) (sx : S x) (sy : S y) (xy : x ≠ y) : one x y := by
  obtain ⟨a,xa,l⟩ := some_leaf m c x sx
  apply (shared h m x y).mpr
  refine ⟨?_,xy⟩
  by_contra disj
  have swap (b : P) (yb : y.val b = b) :
      ∃ t, S t ∧ turn h t y = x ∧ t.val a = b := by
    have ab : a ≠ b := by rintro rfl; exact disj ⟨a,xa,yb⟩
    obtain ⟨t,⟨vt,st⟩,_⟩ := c.once (pair H ab)
    have adj := vt.resolve_left (by
      intro eq
      subst t
      have z := l _ st ((fixed h m ab a).mpr (.inl rfl))
      exact disj ⟨b,by rw [← z,fixed h m]; exact .inr rfl,yb⟩)
    have ta := (switch h m t ab).mp ((PortChoice.reverse _ _).mp adj)
    have z := image_fix h t y yb
    rw [← ta,twice h t] at z
    exact ⟨t,st,l _ (c.stable _ _ st sy) z,ta⟩
  obtain ⟨b,d,bd,u⟩ := y.property
  obtain ⟨yb,yd⟩ := (fixes_both h m y bd).mpr (Subtype.ext u)
  obtain ⟨t,st,ty,ta⟩ := swap b yb
  obtain ⟨v,sv,vy,va⟩ := swap d yd
  have tv := (c.middle y x sy sx xy.symm).unique ⟨st,ty⟩ ⟨sv,vy⟩
  subst v
  exact bd (ta.symm.trans va)
end

theorem turn_decoder (h : Axiom H) (m : Room P) (x y : Act H) :
    read OrderFree (turn h) x y ↔ one x y := by
  constructor
  · rintro ⟨ne,S,c,sx,sy⟩
    exact must_meet m c x y sx sy ne
  intro hit
  obtain ⟨a,xa,ya,xy⟩ := stationary h x y hit
  exact ⟨xy,_,original h m a,xa,ya⟩

theorem all_stars [Nontrivial P] (h : Axiom H) (m : Room P) (S : Act H → Prop) :
    Star OrderFree (turn h) S ↔ ∃ a, S = Through H a := by
  refine ⟨?_,by rintro ⟨a,rfl⟩; exact original h m a⟩
  intro c
  obtain ⟨a,b,ab⟩ := exists_pair_ne P
  obtain ⟨x,⟨_,sx⟩,_⟩ := c.once (pair H ab)
  obtain ⟨p,xp,l⟩ := some_leaf m c x sx
  obtain ⟨q,pq,rfl⟩ := rebase h m x xp
  have sub (y) (sy : S y) : y.val q = q := by
    by_cases e : pair H pq = y
    · rw [← e,fixed h m]; exact .inr rfl
    obtain ⟨r,xr,yr,_⟩ := stationary h _ _ (must_meet m c _ _ sx sy e)
    rcases (fixed h m pq _).mp xr with rfl|rfl
    · exact (e (l y sy yr).symm).elim
    exact yr
  refine ⟨q,?_⟩
  funext y
  apply propext
  refine ⟨sub y,?_⟩
  intro yq
  obtain ⟨z,⟨yz,sz⟩,_⟩ := c.once y
  have zy := (unique_hit h m y q).unique ⟨yz,sub z sz⟩ ⟨.inl rfl,yq⟩
  exact zy ▸ sz

def conj {U : Type} (e : V ≃ U) (T : U → U ≃ U) (x : V) :=
  (e.trans (T (e x))).trans e.symm

theorem read_under {U : Type} {G : Graph V} {J : Graph U} {T : U → U ≃ U}
    (e : V ≃ U) (g : ∀ x y, G x y ↔ J (e x) (e y)) (x y : V)
    (r : read J T (e x) (e y)) : read G (conj e T) x y := by
  obtain ⟨n,S,c,u,v⟩ := r
  refine ⟨fun xy => n (congrArg _ xy),fun w => S (e w),⟨?_,?_,?_⟩,u,v⟩
  · intro z
    obtain ⟨i,⟨zi,si⟩,un⟩ := c.once (e z)
    obtain ⟨j,rfl⟩ := e.surjective i
    have step (t) : cell G z t ↔ cell J (e z) (e t) :=
      or_congr e.injective.eq_iff.symm (g _ _)
    exact ⟨j,⟨(step j).mpr zi,si⟩,fun w h => e.injective (un _ ⟨(step _).mp h.1,h.2⟩)⟩
  · intro t w st sw
    simpa only [conj,Equiv.trans_apply,Equiv.apply_symm_apply] using c.stable _ _ st sw
  · intro a b sa sb ab
    obtain ⟨t,⟨st,eq⟩,un⟩ := c.middle _ _ sa sb (e.injective.ne ab)
    obtain ⟨j,rfl⟩ := e.surjective t
    have step (w) : conj e T w a = b ↔ T (e w) (e a) = e b := by
      simp only [conj,Equiv.trans_apply,Equiv.symm_apply_eq]
    exact ⟨j,⟨st,(step _).mpr eq⟩,fun w h => e.injective (un _ ⟨h.1,(step _).mp h.2⟩)⟩

end
end Blind
-- AUDIT
#print axioms Blind.some_leaf
#print axioms Blind.must_meet
#print axioms Blind.turn_decoder
#print axioms Blind.all_stars
#print axioms Blind.read_under
