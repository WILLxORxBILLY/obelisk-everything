import Codes
namespace Blind
open Obelisk.One PortPairs PortChoice Classical
noncomputable section

variable {V : Type} {G R : Graph V} {D : Family V}
section
variable (k : Legal G D)
include k

theorem vertex : ∃ e : V ≃ Act (tableOf G D),
    ∀ (x : V) (p : Member D), (e x).val p = p ↔ p.val x := by
  choose a b ne ends using k.degree
  let f := fun x => pair (tableOf G D) (ne x)
  have hit (x : V) (p : Member D) : (f x).val p = p ↔ p.val x :=
    (fixed k.law k.room (ne x) p).trans (ends x p).symm
  have inj : Function.Injective f := by
    intro x y xy
    have l := (fixes_both k.law k.room (f x) (ne x)).mpr rfl
    have r := (fixes_both k.law k.room (f y) (ne x)).mpr xy.symm
    exact (k.unique _ _ (ne x)).unique
      ⟨(hit _ _).mp l.1,(hit _ _).mp l.2⟩ ⟨(hit _ _).mp r.1,(hit _ _).mp r.2⟩
  have sur : Function.Surjective f := by
    intro w
    obtain ⟨c,d,cd,h⟩ := w.property
    obtain ⟨x,⟨cx,dx⟩,_⟩ := k.unique _ _ cd
    exact ⟨x,((fixes_both k.law k.room (f x) cd).mp
      ⟨(hit _ _).mpr cx,(hit _ _).mpr dx⟩).trans (Subtype.ext h).symm⟩
  exact ⟨Equiv.ofBijective f ⟨inj,sur⟩,hit⟩

theorem rebuilt_edge {x y : V} {a b c d : Member D} (ab : a ≠ b) (cd : c ≠ d)
    (xa : a.val x) (xb : b.val x) (yc : c.val y) (yd : d.val y) :
    G x y ↔ s (tableOf G D) a b c = d := by
  have read (t : Member D) : marked (enc G D) ab c t ↔
      ∃ w, c ≠ t ∧ c.val w ∧ t.val w ∧ G x w := by
    constructor
    · rintro ⟨ct,p,q,pa,pb,qc,qt,r⟩
      have eq := (k.unique a b ab).unique ⟨pa,pb⟩ ⟨xa,xb⟩
      subst p
      exact ⟨q,ct,qc,qt,r⟩
    · rintro ⟨w,ct,wc,wt,r⟩
      exact ⟨ct,x,w,xa,xb,wc,wt,r⟩
  have g : marked (enc G D) ab c d ↔ G x y := by
    rw [read]
    constructor
    · rintro ⟨w,_,cw,dw,r⟩
      rwa [← (k.unique _ _ cd).unique ⟨cw,dw⟩ ⟨yc,yd⟩]
    · exact fun r => ⟨y,cd,yc,yd,r⟩
  have uniq {t} (ht : marked (enc G D) ab c t) (hd : marked (enc G D) ab c d) : t = d := by
    obtain ⟨w,ct,wc,wt,r⟩ := (read t).mp ht
    have wy := (k.cover c x).unique ⟨.inr r,wc⟩ ⟨.inr (g.mp hd),yc⟩
    subst w
    obtain ⟨p,q,_,u⟩ := k.degree y
    have v := (u _).mp yc
    have l := (u _).mp wt
    have j := (u _).mp yd
    grind
  rw [← g,s,ite_eq_right ab]
  unfold tableOf unpack
  rw [dite_eq_left ab]
  split
  next ex =>
    exact ⟨fun t => uniq (choose_spec ex) t,fun eq => eq ▸ choose_spec ex⟩
  next no =>
    exact ⟨fun t => (no ⟨d,t⟩).elim,fun eq => (cd eq).elim⟩

theorem sound : Represents G (co D) := by
  obtain ⟨e,hit⟩ := vertex k
  refine ⟨Member D,tableOf G D,k.law,k.room,k.many,e,?_,?_⟩
  · intro x y
    obtain ⟨a,b,ab,ax⟩ := (e x).property
    obtain ⟨c,d,cd,cy⟩ := (e y).property
    have xa : e x = pair _ ab := Subtype.ext ax
    have yc : e y = pair _ cd := Subtype.ext cy
    obtain ⟨p,q⟩ := (fixes_both k.law k.room _ _).mpr xa
    obtain ⟨u,v⟩ := (fixes_both k.law k.room _ _).mpr yc
    rw [xa,yc,switch k.law k.room]
    exact rebuilt_edge k ab cd ((hit x _).mp p) ((hit x _).mp q) ((hit y _).mp u) ((hit y _).mp v)
  · intro x y
    simp only [co,one,shared k.law k.room,hit,ne_eq,e.injective.eq_iff]

end

theorem complete (r : Represents G R) : ∃ D, Legal G D ∧ R = co D := by
  obtain ⟨P,H,h,m,nt,e,g,i⟩ := r
  let _ := nt
  refine ⟨supports e,canonical h m e g,?_⟩
  funext x y
  apply propext
  rw [i,one,shared h m,co]
  apply and_congr _ (not_congr e.injective.eq_iff)
  constructor
  · rintro ⟨p,xp,yp⟩
    exact ⟨names h m e p,xp,yp⟩
  · rintro ⟨s,xs,ys⟩
    obtain ⟨p,rfl⟩ := (names h m e).surjective s
    exact ⟨p,xs,ys⟩

theorem characterization : Represents G R ↔ ∃ D, Legal G D ∧ R = co D :=
  ⟨complete,fun ⟨_,k,u⟩ => u.symm ▸ sound k⟩

theorem degree_law (r : Represents G R) : Balanced G R ∧ Escapes G := by
  obtain ⟨P,H,h,m,_,e,g,i⟩ := r
  have flip (z x) : cell G z x ↔ cell OrderFree (e z) (e x) :=
    or_congr e.injective.eq_iff.symm (g _ _)
  constructor
  · intro x z
    have p := balance h m (e x) (e z)
    refine ⟨fun zx y zy xy => p.1 ((flip _ _).mp zx) _ ((flip _ _).mp zy) ((i _ _).mp xy),?_⟩
    intro n
    obtain ⟨a,b,ab,t⟩ := p.2 (mt (flip _ _).mpr n)
    obtain ⟨u,rfl⟩ := e.surjective a
    obtain ⟨v,rfl⟩ := e.surjective b
    refine ⟨u,v,fun eq => ab (congrArg _ eq),?_⟩
    intro w
    simpa only [flip,i,e.injective.eq_iff] using t (e w)
  · intro y F out
    obtain ⟨a,ay,k⟩ := any_escape h m (e y) (F.image e) (by simpa using out)
    obtain ⟨z,rfl⟩ := e.surjective a
    exact ⟨z,(flip _ _).mpr ay,fun w hw zw => k _ (Finset.mem_image_of_mem _ hw) ((flip _ _).mp zw)⟩
end
end Blind
-- AUDIT
#print axioms Blind.vertex
#print axioms Blind.rebuilt_edge
#print axioms Blind.sound
#print axioms Blind.complete
#print axioms Blind.characterization
#print axioms Blind.degree_law
