import PrevProbe

namespace Anonymous
open Obelisk.One PortPairs PortChoice Classical
noncomputable section
variable {V W P Q : Type} {H : Op P} {K : Op Q}

/- A test of two independent geometric facts about common-neighbor marks.
   Neither is an input to the graph definitions in Probe. -/
def cycles (H : Op P) :=
  ∀ {a b c : P} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c),
    forces OrderFree (pair H ab) (pair H ac) (pair H bc)
def exposes (H : Op P) :=
  ∀ x y z : Act H, x ≠ y → y ≠ z → z ≠ x →
    ∀ p, z.val p = p → x.val p ≠ p → y.val p ≠ p →
      ∃ t, marks OrderFree t x ∧ marks OrderFree t y ∧ ¬ marks OrderFree t z

section
variable (h : Axiom H) (m : Room P)
include h m

theorem reverse_pair {a b : P} (ab : a ≠ b) :
    pair H ab = pair H ab.symm := by
  have e := (fixes_both h m (pair H ab) ab).mpr rfl
  exact (fixes_both h m _ ab.symm).mp e.symm

theorem recognize (cy : cycles H) (ex : exposes H) :
    touch (OrderFree (H := H)) = agrees H := by
  funext x y
  apply propext
  constructor
  · rintro ⟨z,xy,yz,zx,_,close,_⟩
    apply (shared h m x y).mpr
    refine ⟨?_,xy⟩
    by_contra nope
    have every (p : P) (xp : x.val p = p) : z.val p = p := by
      by_contra zp
      obtain ⟨t,v,w,bad⟩ := ex y z x yz zx xy p xp (fun yp => nope ⟨p,xp,yp⟩) zp
      exact bad (close t v w)
    obtain ⟨a,b,ab,e⟩ := x.property
    have q := (fixes_both h m x ab).mpr (Subtype.ext e)
    exact zx (((fixes_both h m z ab).mp ⟨every _ q.1,every _ q.2⟩).trans (Subtype.ext e).symm)
  · intro yes
    obtain ⟨a,xa,ya,xy⟩ := stationary h x y yes
    obtain ⟨b,ab,rfl⟩ := rebase h m x xa
    obtain ⟨c,ac,rfl⟩ := rebase h m y ya
    have bc : b ≠ c := by rintro rfl; exact xy rfl
    refine ⟨pair H bc,xy,?_,?_,cy ab ac bc,?_,?_⟩
    · intro eq
      have q := ((fixes_both h m (pair H ac) ac).mpr rfl).1
      rw [eq,fixed h m bc] at q
      exact ac (q.resolve_left ab)
    · intro eq
      have q := ((fixes_both h m (pair H bc) bc).mpr rfl).2
      rw [eq,fixed h m ab] at q
      exact bc (q.resolve_left ac.symm).symm
    · rw [reverse_pair h m ac,reverse_pair h m bc]
      exact cy ac.symm bc.symm ab
    · rw [reverse_pair h m ab,reverse_pair h m ac]
      exact cy bc ab.symm ac.symm

variable [Nontrivial P]
theorem entry_exact {a b c d : P} (ab : a ≠ b) (cd : c ≠ d) :
    ordersOf OrderFree (agrees H)
      ⟨(identify h m a,identify h m b),(identify h m).injective.ne ab⟩
      ⟨(identify h m c,identify h m d),(identify h m).injective.ne cd⟩ ↔ s H a b c = d := by
  change (∃ x y : Act H, x.val a = a ∧ x.val b = b ∧
    y.val c = c ∧ y.val d = d ∧ OrderFree x y) ↔ _
  constructor
  · rintro ⟨x,y,xa,xb,yc,yd,g⟩
    rw [(fixes_both h m x ab).mp ⟨xa,xb⟩,(fixes_both h m y cd).mp ⟨yc,yd⟩] at g
    exact (switch h m _ cd).mp g
  · intro e
    obtain ⟨xa,xb⟩ := (fixes_both h m (pair H ab) ab).mpr rfl
    obtain ⟨yc,yd⟩ := (fixes_both h m (pair H cd) cd).mpr rfl
    exact ⟨_,_,xa,xb,yc,yd,(switch h m _ cd).mpr e⟩

theorem recover_op (a b c : P) :
    readOp OrderFree (agrees H) (identify h m a) (identify h m b) (identify h m c) =
      identify h m (s H a b c) := by
  unfold readOp unpack
  split
  next ne =>
    have ab : a ≠ b := fun e => ne (congrArg _ e)
    split
    next ex =>
      obtain ⟨d,ed⟩ := (identify h m).surjective (choose ex)
      have k := choose_spec ex
      rw [← ed] at k
      obtain ⟨cd,g⟩ := k
      have ne' : c ≠ d := fun e => cd (congrArg _ e)
      rw [← ed,(entry_exact h m ab ne').mp g]
    next no =>
      by_contra different
      have cd : c ≠ s H a b c := fun e => different (congrArg _ e)
      exact no ⟨_,different,(entry_exact h m ab cd).mpr rfl⟩
  next eq =>
    have ab := (identify h m).injective (not_not.mp eq)
    simp [ab]

theorem full_reconstruction (cy : cycles H) (ex : exposes H) :
    touch (OrderFree (H := H)) = agrees H ∧
    ∃ i : P ≃ Ports (touch (OrderFree (H := H))),
      (∀ p x, (i p).val x ↔ x.val p = p) ∧
      ∀ a b c, decode OrderFree (i a) (i b) (i c) = i (s H a b c) := by
  refine ⟨recognize h m cy ex,?_⟩
  unfold decode
  rw [recognize h m cy ex]
  exact ⟨identify h m,fun _ _ => Iff.rfl,recover_op h m⟩
end

theorem invariant {G : Graph V} {J : Graph W} (e : V ≃ W)
    (iso : ∀ x y, J (e x) (e y) ↔ G x y) (x y : V) :
    touch J (e x) (e y) ↔ touch G x y := by
  have paths (t z : V) : marks J (e t) (e z) ↔ marks G t z := by
    simp only [marks,ne_eq,e.injective.eq_iff,e.surjective.exists,iso]
  have step (a b c : V) : forces J (e a) (e b) (e c) ↔ forces G a b c := by
    unfold forces
    rw [e.surjective.forall]
    simp only [paths]
  unfold touch
  rw [e.surjective.exists]
  simp only [triple,ne_eq,e.injective.eq_iff,step]

end
end Anonymous
-- AUDIT
#print axioms Anonymous.reverse_pair
#print axioms Anonymous.recognize
#print axioms Anonymous.entry_exact
#print axioms Anonymous.recover_op
#print axioms Anonymous.full_reconstruction
#print axioms Anonymous.invariant
