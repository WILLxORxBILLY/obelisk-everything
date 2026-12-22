import Balance
import PriorOrder

namespace Blind
open Obelisk.One PortPairs PortChoice Classical
noncomputable section
variable {V P : Type} {H : Op P}

/- Every object in the search is a collection of subsets of the graph.
   There is no designated subset, indexing by port pairs, or prescribed
   choice of which subsets to keep. -/
abbrev Family (V : Type) := (V → Prop) → Prop
abbrev Member (D : Family V) := {s // D s}

def perfect (G : Graph V) (S : V → Prop) := ∀ x, ∃! y, cell G x y ∧ S y
def enc (G : Graph V) (D : Family V) : Table (Member D) := fun u v =>
  ∃ x y, u.val.1.val x ∧ u.val.2.val x ∧ v.val.1.val y ∧ v.val.2.val y ∧ G x y
def tableOf (G : Graph V) (D : Family V) := unpack (enc G D)
def co (D : Family V) (x y : V) := (∃ A : Member D, A.val x ∧ A.val y) ∧ x ≠ y

structure Legal (G : Graph V) (D : Family V) : Prop where
  many : Nontrivial (Member D)
  room : Room (Member D)
  cover : ∀ s : Member D, perfect G s.val
  degree : ∀ x, Double (fun s : Member D => s.val x)
  unique : ∀ a b : Member D, a ≠ b → ∃! x, a.val x ∧ b.val x
  law : Axiom (tableOf G D)

def Represents (G R : Graph V) :=
  ∃ (P : Type) (H : Op P) (_ : Axiom H) (_ : Room P) (_ : Nontrivial P)
    (e : V ≃ Act H), (∀ x y, G x y ↔ OrderFree (e x) (e y)) ∧
      (∀ x y, R x y ↔ one (e x) (e y))

def support (e : V ≃ Act H) (p : P) (x : V) := (e x).val p = p
def supports (e : V ≃ Act H) : Family V := fun S => ∃ p, S = support e p

section
variable {G : Graph V} (h : Axiom H) (m : Room P) (e : V ≃ Act H)
variable (g : ∀ x y, G x y ↔ OrderFree (e x) (e y))
include h m

theorem separates (p q : P) (eq : support e p = support e q) : p = q := by
  by_contra pq
  obtain ⟨r,pr,qr⟩ := m p q pq
  obtain ⟨w,ew⟩ := e.surjective (pair H pr)
  have k : support e p w := by rw [support,ew,fixed h m]; exact .inl rfl
  rw [eq,support,ew,fixed h m] at k
  exact qr (k.resolve_left (Ne.symm pq))

def names (h : Axiom H) (m : Room P) (e : V ≃ Act H) : P ≃ Member (supports e) :=
  Equiv.ofBijective (fun p => ⟨support e p,p,rfl⟩)
    ⟨fun p q a => separates h m e p q (congrArg Subtype.val a),by
      intro S
      obtain ⟨p,t⟩ := S.property
      exact ⟨p,Subtype.ext t.symm⟩⟩

theorem pairs_unique (a b : Member (supports e)) (ab : a ≠ b) :
    ∃! x, a.val x ∧ b.val x := by
  obtain ⟨p,rfl⟩ := (names h m e).surjective a
  obtain ⟨q,rfl⟩ := (names h m e).surjective b
  have pq : p ≠ q := fun k => ab (congrArg _ k)
  obtain ⟨x,hx⟩ := e.surjective (pair H pq)
  exact ⟨x,(fixes_both h m _ pq).mpr hx,fun y k =>
    e.injective (((fixes_both h m _ pq).mp k).trans hx.symm)⟩

include g

theorem encoded :
    enc G (supports e) =
    orders ⟨transfer (names h m e).symm H,
      (axiom_iff _).mpr (transfer_law _ ((axiom_iff H).mp h))⟩ := by
  let i := names h m e
  let T := transfer i.symm H
  have kt := (axiom_iff _).mpr (transfer_law i.symm ((axiom_iff H).mp h))
  have rm : Room (Member (supports e)) := by
    intro a b ab
    obtain ⟨c,u,v⟩ := m _ _ (i.symm.injective.ne ab)
    exact ⟨i c,fun k => u (by rw [k,i.symm_apply_apply]),fun k => v (by rw [k,i.symm_apply_apply])⟩
  funext u v
  obtain ⟨⟨a,b⟩,ab⟩ := u
  obtain ⟨⟨c,d⟩,cd⟩ := v
  change a ≠ b at ab
  change c ≠ d at cd
  have hab := i.symm.injective.ne ab
  have hcd := i.symm.injective.ne cd
  have reads (x : V) (p : Member (supports e)) : p.val x ↔ (e x).val (i.symm p) = i.symm p := by
    obtain ⟨w,rfl⟩ := i.surjective p
    rw [i.symm_apply_apply]
    exact Iff.rfl
  apply propext
  change (∃ x y, a.val x ∧ b.val x ∧ c.val y ∧ d.val y ∧ G x y) ↔
    OrderFree (pair T ab) (pair T cd)
  rw [switch kt rm _ cd]
  change _ ↔ s T a b c = d
  rw [← i.symm.injective.eq_iff,transfer_s]
  constructor
  · rintro ⟨x,y,xa,xb,yc,yd,xy⟩
    have z := (g x y).mp xy
    rw [(fixes_both h m _ hab).mp ⟨(reads _ _).mp xa,(reads _ _).mp xb⟩,
      (fixes_both h m _ hcd).mp ⟨(reads _ _).mp yc,(reads _ _).mp yd⟩] at z
    exact (switch h m _ hcd).mp z
  · intro k
    obtain ⟨x,hx⟩ := e.surjective (pair H hab)
    obtain ⟨y,hy⟩ := e.surjective (pair H hcd)
    obtain ⟨xa,xb⟩ := (fixes_both h m _ hab).mpr hx
    obtain ⟨yc,yd⟩ := (fixes_both h m _ hcd).mpr hy
    refine ⟨x,y,(reads _ _).mpr xa,(reads _ _).mpr xb,(reads _ _).mpr yc,
      (reads _ _).mpr yd,(g _ _).mpr ?_⟩
    rw [hx,hy]
    exact (switch h m _ hcd).mpr k

theorem canonical [Nontrivial P] : Legal G (supports e) := by
  let i := names h m e
  have rm : Room (Member (supports e)) := by
    intro a b ab
    obtain ⟨c,u,v⟩ := m _ _ (i.symm.injective.ne ab)
    exact ⟨i c,fun k => u (by rw [k,i.symm_apply_apply]),fun k => v (by rw [k,i.symm_apply_apply])⟩
  refine ⟨i.injective.nontrivial,rm,?_,?_,pairs_unique h m e,?_⟩
  · intro s x
    obtain ⟨p,rfl⟩ := i.surjective s
    obtain ⟨y,⟨zy,yp⟩,uniq⟩ := unique_hit h m (e x) p
    obtain ⟨w,rfl⟩ := e.surjective y
    have step (v) : cell G x v ↔ cell OrderFree (e x) (e v) :=
      or_congr e.injective.eq_iff.symm (g _ _)
    exact ⟨w,⟨(step _).mpr zy,yp⟩,fun v k => e.injective (uniq _ ⟨(step _).mp k.1,k.2⟩)⟩
  · intro x
    obtain ⟨a,b,ab,eq⟩ := (e x).property
    refine ⟨i a,i b,i.injective.ne ab,?_⟩
    intro t
    obtain ⟨p,rfl⟩ := i.surjective t
    change (e x).val p = p ↔ _
    rw [eq,((axiom_iff H).mp h).fixed m a b ab,i.injective.eq_iff,i.injective.eq_iff]
  · unfold tableOf
    rw [encoded h m e g,decodes rm]
    have k := transfer_law i.symm ((axiom_iff H).mp h)
    have guard : s (s (transfer i.symm H)) = s (transfer i.symm H) := by
      funext a b
      by_cases q : a = b <;> simp [s,q]
    apply (axiom_iff _).mpr
    unfold Law at k ⊢
    unfold atPair sample pull push at k ⊢
    rw [guard]
    exact k
end
end
end Blind
#print axioms Blind.names
-- AUDIT
#print axioms Blind.separates
#print axioms Blind.pairs_unique
#print axioms Blind.encoded
#print axioms Blind.canonical
