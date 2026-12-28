import Obelisk
import ObeliskV6.Analysis.Gauging.C76GaugingSeparation

open ObeliskV6.Bridges
open CosetTransport GluingRecovery
open QuaternionClass (Q mul)
open QuaternionFourClass (G aa)

namespace Direct
def test (A : Dec) (s : Bool) (a b : Q) : Rat :=
  delta A true s b a + delta A true s a (mul b a)
def other (A : Dec) (s : Bool) (a b : Q) : Rat :=
  delta A true s (mul a b) a + delta A true s a b

def Good (a b : Q) : Prop :=
  site false a = false ∧ mul a a ≠ 0 ∧ site false b = true

theorem facts : ∀ a b : Q, ∀ s t : Bool,
    site false a = false → mul a a ≠ 0 → site false b = true →
    site s a = s ∧ site (s ^^ true) a = (s ^^ true) ∧
    site s (mul b a) = (s ^^ true) ∧ site (s ^^ true) (mul b a) = s ∧
    mul a (mul b a) = b ∧
    factor t true b a + factor t true a (mul b a) = 2*t.toNat := by
  decide +kernel

theorem exactSign {t : Bool} {f : Bulk} (h : Matches f (bulk t)) (d : G)
    (hd : Central d) (odd : aa d = 1) (i : Fin 4) (l : I)
    (A : Dec) (ha : Decorates f d i l A) (s : Bool) (a b : Q) (ok : Good a b) :
    Eq4 (test A s a b) (2*(t.toNat : Rat)) := by
  obtain ⟨h1,h2,h3,h4,h5,h6⟩ := facts a b s t ok.1 ok.2.1 ok.2.2
  obtain ⟨C,hc,k⟩ := change_bulk h d hd odd i l
  have diffC : Closed (fun s a b => A s a b - C s a b) := by
    intro s a b c
    obtain ⟨m,hm⟩ := ha s a b c
    obtain ⟨n,hn⟩ := hc s a b c
    refine ⟨m-n,?_⟩
    push_cast
    grind
  obtain ⟨v,hv⟩ := splitting _ diffC
  obtain ⟨u,hu⟩ := hv s b a
  obtain ⟨w,hw⟩ := hv (s ^^ true) b a
  obtain ⟨x,hx⟩ := hv s a (mul b a)
  obtain ⟨y,hy⟩ := hv (s ^^ true) a (mul b a)
  have same (g j : Q) : Eq4 (delta C true s g j) (factor t true g j) := by
    rw [k]
    obtain ⟨r,hr⟩ := fromNat _ _ (multiplier t l s true g j)
    refine ⟨r,?_⟩
    unfold delta model
    push_cast at *
    grind
  obtain ⟨m,hm⟩ := same b a
  obtain ⟨n,hn⟩ := same a (mul b a)
  have h7 := congrArg (Nat.cast : Nat → Rat) h6
  refine ⟨m+n+u+x-w-y,?_⟩
  unfold test delta at *
  push_cast at *
  grind

theorem twoCuts {f : Bulk} {d : G} {i : Fin 4} {l : I} {A : Dec}
    (ha : Decorates f d i l A) (s : Bool) (a b : Q) (ok : Good a b) :
    Eq4 (test A s a b) (other A s a b) := by
  obtain ⟨h1,h2,_⟩ := facts a b s false ok.1 ok.2.1 ok.2.2
  obtain ⟨m,hm⟩ := ha (s ^^ true) a b a
  obtain ⟨n,hn⟩ := ha s a b a
  refine ⟨m-n,?_⟩
  unfold test other delta
  push_cast
  grind

theorem distinct : ¬ Eq4 0 2 := by
  rintro ⟨n,hn⟩
  have e : (((0:Int) - 2 : Int) : Rat) = ((4*n : Int) : Rat) := by
    push_cast
    simpa using hn
  have u : (0:Int) - 2 = 4*n := congrArg Rat.num e
  omega
end Direct
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms CosetTransport.change_bulk
#print axioms CosetTransport.splitting
#print axioms Direct.facts
#print axioms Direct.exactSign
#print axioms Direct.twoCuts
#print axioms Direct.distinct
