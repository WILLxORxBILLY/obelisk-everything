import Obelisk.Readings.PortRecovery
namespace Disjoint
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Readings.PortRecovery.invol
variable {X : Type}

abbrev Word (X : Type) := X → Bool
def add (a b : Word X) : Word X := fun i => a i ^^ b i
def tri (a b c : Word X) := add (add a b) c
theorem cancel (a b : Bool) : (a ^^ (a ^^ b)) = b := by
  have e := congrArg Prod.snd (Obelisk.Readings.PortRecovery.invol true (a,b))
  simp only [Obelisk.Readings.PortRecovery.shear,Bool.and_true] at e
  rw [Bool.xor_comm a b,Bool.xor_comm a]
  exact e

theorem recover (a b c : Word X) : tri a b (tri a b c) = c := by
  funext x
  exact cancel _ _

theorem inj (a b u v : Word X) (ne : u ≠ v) : tri a b u ≠ tri a b v := by
  intro e
  apply ne
  simpa only [recover] using congrArg (tri a b) e

def miss (S : Word X → Prop) (a b c : Word X) :=
  S a ∧ S b ∧ S c ∧ ¬ S (tri a b c)
def apart (a b c d e f : Word X) :=
  ∀ x, (x = a ∨ x = b ∨ x = c) → x ≠ d ∧ x ≠ e ∧ x ≠ f
def two (S : Word X → Prop) :=
  ∃ a b c d e f, miss S a b c ∧ miss S d e f ∧ apart a b c d e f ∧ tri a b c ≠ tri d e f

theorem oneHole (q : Word X) : ¬ two (fun x => x ≠ q) := by
  rintro ⟨a,b,c,d,e,f,⟨_,_,_,h⟩,⟨_,_,_,k⟩,_,ne⟩
  exact ne ((Classical.byContradiction h).trans (Classical.byContradiction k).symm)

theorem oneOutlier (S : Word X → Prop)
    (closed : ∀ a b c, S a → S b → S c → S (tri a b c)) (q : Word X) :
    ¬ two (fun x => S x ∨ x = q) := by
  have hits (a b c : Word X) (h : miss (fun x => S x ∨ x = q) a b c) :
      q = a ∨ q = b ∨ q = c := by
    rcases h with ⟨ha,hb,hc,k⟩
    rcases ha with ha|rfl
    · rcases hb with hb|rfl
      · rcases hc with hc|rfl
        · exact (k (.inl (closed a b c ha hb hc))).elim
        · exact .inr (.inr rfl)
      · exact .inr (.inl rfl)
    · exact .inl rfl
  rintro ⟨a,b,c,d,e,f,h,k,r,_⟩
  obtain ⟨l,m,n⟩ := r q (hits a b c h)
  exact (hits d e f k).elim l (fun p => p.elim m n)

theorem cut (S : Word X → Prop) (none : ¬ two S)
    (a b d e u v : Word X) (same : add a b = add d e)
    (h : miss S a b u) (k : miss S d e v) (r : apart a b u d e v) : u = v := by
  apply Classical.byContradiction; intro ne
  apply none
  refine ⟨a,b,u,d,e,v,h,k,r,?_⟩
  unfold tri
  rw [← same]
  exact inj a b u v ne

theorem seven (S : Word X → Prop) (none : ¬ two S)
    (a b c d e f g : Word X) (h : miss S a b c)
    (k : miss S d e f) (l : miss S d e g) (r : apart a b c d e f)
    (s : apart a b c d e g) : f = g := by
  have u : tri a b c = tri d e f := by
    apply Classical.byContradiction; intro ne
    exact none ⟨a,b,c,d,e,f,h,k,r,ne⟩
  have v : tri a b c = tri d e g := by
    apply Classical.byContradiction; intro ne
    exact none ⟨a,b,c,d,e,g,h,l,s,ne⟩
  apply Classical.byContradiction; intro ne
  exact inj d e f g ne (u.symm.trans v)

theorem boundaryCost (h m b : Nat) (pos : 0 < m) (gap : 0 < b)
    (size : m+b=h) (cost : m*b ≤ h-1) : m=1 ∨ b=1 := by
  apply Classical.byContradiction; intro e
  have u : 2 ≤ m := by omega
  have v : 2 ≤ b := by omega
  have t := Nat.mul_le_mul (show 1 ≤ m-1 by omega) (show 1 ≤ b-1 by omega)
  rw [Nat.sub_mul,Nat.mul_sub,Nat.one_mul,Nat.one_mul,Nat.mul_one] at t
  omega

def anchored (b : Bool) (m n : Word X) (x : X) := b ^^ m x ^^ n x
theorem separation (o : X) (b : Bool) (m n : Word X) (z : m o = n o) :
    m ≠ n ↔ ∃ x, anchored b m n x ≠ anchored b m n o := by
  have bits : ∀ i j k l : Bool, ((i ^^ j ^^ k) ≠ (i ^^ l ^^ l)) ↔ j ≠ k := by decide +kernel
  simp only [anchored,z,bits]
  constructor
  · intro h; apply Classical.byContradiction; intro e; apply h; funext x; exact Classical.byContradiction (fun w => e ⟨x,w⟩)
  · rintro ⟨x,h⟩ e; exact h (congrFun e x)

def Recovers {A B C : Type} (read : A → B) (target : A → C) :=
  ∃ decode : {y // ∃ x, read x = y} → C, ∀ x, decode ⟨read x,x,rfl⟩ = target x

theorem repair {W R T : Type} (r : W → R) (t : W → T) (u v : W)
    (e : r u = r v) (d : t u ≠ t v) :
    ¬ Recovers r t ∧ Recovers (fun w => (r w,t w)) t := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h => d (h u v e),fun _ _ h => (Prod.mk.inj h).2⟩
end Disjoint
-- Audit
#print axioms Disjoint.cancel
#print axioms Disjoint.recover
#print axioms Disjoint.inj
#print axioms Disjoint.oneHole
#print axioms Disjoint.oneOutlier
#print axioms Disjoint.cut
#print axioms Disjoint.seven
#print axioms Disjoint.boundaryCost
#print axioms Disjoint.separation
#print axioms Disjoint.repair
