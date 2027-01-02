import Threshold
import Five

/-! From raw labels and silent triples to the primitive integer table.
No arithmetic or exchange symmetry is assumed of the labels. The inputs
here are already signed record bags. -/
namespace Obelisk.Grouping.Bags
open Obelisk.Grouping.Replies

variable {D : Type*} {Q : Bag → Bag → D} {z : D} {r : Bag}

abbrev wrap (Q : Bag → Bag → D) (x y : Multiplicative Bag) := Q x.toAdd y.toAdd
abbrev up (x : Bag) : Multiplicative Bag := Multiplicative.ofAdd x

structure Conditions (Q : Bag → Bag → D) (z : D) (r : Bag) : Prop where
  emptyL : ∀ p, Q 0 p = z
  emptyR : ∀ p, Q p 0 = z
  self : ∀ p, Q p p = z
  full : Function.Surjective (fun x => Q x r)
  detects : ∀ x, (∀ y, Q x y = z) → x = 0
  ab : Q a b = z
  st : Q s t = z
  sta : Q (s-t) a = z
  sab : Q s (a-b) = z
  tab : Q t (a+b) = z

def Three (Q : Bag → Bag → D) (z : D) (r : Bag) :=
  Transfers (wrap Q) z (up r) ∧ Across (wrap Q) z (up r)

private theorem free {G : Type*} [AddCommGroup G] {g : G}
    (faithful : ∀ x, (∀ y, B x y • g = 0) → x = 0) :
    Function.Injective (fun n : ℤ => n • g) := by
  intro m n eq
  change m • g = n • g at eq
  have diff : (m-n) • g = 0 := by rw [sub_smul,eq,sub_self]
  have zero : (m-n) • s = 0 := by
    apply faithful
    intro y
    have val : B ((m-n) • s) y = (y 0 + y 1) * (m-n) := by
      simp [B,Orbit.H,s,Pi.smul_apply]
      ring
    rw [val,mul_smul,diff,smul_zero]
  have coord := congrFun zero 2
  simpa [s,Pi.smul_apply,sub_eq_zero] using coord

theorem decode (h : Conditions Q z r) (tri : Three Q z r) :
    ∃! e : D → ℤ, (∀ d, e d = 0 ↔ d = z) ∧ ∀ x y, e (Q x y) = B x y := by
  have onto : Function.Surjective (fun x => wrap Q x (up r)) := by
    intro d
    obtain ⟨x,hx⟩ := h.full d
    exact ⟨up x,hx⟩
  obtain ⟨ref,f,⟨l,o,G,mul,one⟩,_⟩ :=
    (threshold (K := wrap Q) (z := z) (r := up r) (fun p => h.emptyL p.toAdd)
      (fun p => h.emptyR p.toAdd) (fun p => h.self p.toAdd) onto).mp tri
  let _ := G
  let C := Code (wrap Q) z (up r)
  let E : D → Additive C := fun d => Additive.ofMul (encode (wrap Q) z (up r) d)
  let F := fun x y => E (Q x y)
  have left (x y p : Bag) : F (x+y) p = F x p + F y p := by
    have e := l (up x) (up y) (up p)
    rw [← mul] at e
    exact congrArg Additive.ofMul e
  have right (x y p : Bag) : F x (y+p) = F x y + F x p := by
    have e := o (up y) (up p) (up x)
    rw [← mul] at e
    exact congrArg Additive.ofMul e
  have reflects' (d : D) : E d = 0 ↔ d = z := by
    change encode (wrap Q) z (up r) d = G.one ↔ d = z
    rw [one]
    exact ref d
  have form := five (F := F) left right (fun x => (reflects' _).mpr (h.self x))
    ((reflects' _).mpr h.ab) ((reflects' _).mpr h.st) ((reflects' _).mpr h.sta)
    ((reflects' _).mpr h.sab) ((reflects' _).mpr h.tab)
  have inj := free (g := F s a) (fun x all => h.detects x (fun y =>
    (reflects' _).mp ((form x y).trans (all y))))
  have exists_n (d : D) : ∃ n : ℤ, n • F s a = E d := by
    obtain ⟨x,rfl⟩ := h.full d
    exact ⟨B x r,(form x r).symm⟩
  let e := fun d => Classical.choose (exists_n d)
  have at_d (d) : (e d) • F s a = E d := Classical.choose_spec (exists_n d)
  have dec (x y : Bag) : e (Q x y) = B x y := inj ((at_d _).trans (form x y))
  refine ⟨e,⟨?_,dec⟩,?_⟩
  · intro d
    rw [← reflects',← at_d]
    exact ⟨fun eq => by rw [eq,zero_smul],fun eq => inj (eq.trans (zero_smul _ _).symm)⟩
  · intro j hj
    funext d
    obtain ⟨x,rfl⟩ := h.full d
    exact (hj.2 x r).trans (dec x r).symm

theorem exact_criterion (h : Conditions Q z r) :
    Three Q z r ↔ ∃! e : D → ℤ, (∀ d, e d = 0 ↔ d = z) ∧ ∀ x y, e (Q x y) = B x y := by
  refine ⟨decode h,?_⟩
  rintro ⟨e,⟨ref,reads⟩,_⟩
  have zero := (ref z).mpr rfl
  apply necessary (K := wrap Q) e (fun d => by rw [zero,ref]) (f := (· + ·))
  · intro x y p
    change e (Q (x.toAdd + y.toAdd) p.toAdd) = e (Q x.toAdd p.toAdd) + e (Q y.toAdd p.toAdd)
    simp only [reads,B,Pi.add_apply]
    ring
  · intro x y p
    change e (Q p.toAdd (x.toAdd + y.toAdd)) = e (Q p.toAdd x.toAdd) + e (Q p.toAdd y.toAdd)
    simp [reads,B,Orbit.H]
    ring

/-- All background observations hold for the altered comparison. -/
theorem example_conditions : Conditions K 0 a := by
  have left (p) : K 0 p = 0 := by simp [K,B]
  exact ⟨left,fun p => by rw [skew,left,neg_zero], self,surjects,
    fun x h => separates (fun p => (h p).trans (left p).symm),
    by decide,by decide,by decide,by decide,by decide⟩

theorem example_fails : ¬Three K 0 a := by
  intro tri
  obtain ⟨e,⟨_,d⟩,_⟩ := decode example_conditions tri
  have p := d (b+s) a
  have q := d (s+s) a
  change e 2 = 1 at p
  change e 2 = 2 at q
  omega

end Obelisk.Grouping.Bags
#print axioms Obelisk.Grouping.Bags.decode
#print axioms Obelisk.Grouping.Bags.exact_criterion
#print axioms Obelisk.Grouping.Bags.example_conditions
#print axioms Obelisk.Grouping.Bags.example_fails
