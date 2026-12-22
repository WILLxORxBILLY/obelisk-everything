import Intrinsic
set_option autoImplicit false
noncomputable section
namespace Interior.Orientation
open Interior.Mutual Interior.Revision Interior.Witness
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ x, B x x = 0)
def part (z c : V) := (1+B z c) • c
def gate (z c d : V) := part B z c + part B z d
def tick (u c d : V) (p : V × V) :=
  let a := turn B u p.1
  let b := turn B u p.2
  let g := gate B (a+b) c d
  (turn B g a,turn B g b)
def back (u c d : V) (p : V × V) :=
  let g := gate B (p.1+p.2) c d
  (turn B u (turn B g p.1),turn B u (turn B g p.2))
def block (u c d : V) (p : V × V) := tick B u c d (tick B u c d p)

theorem silent (z c d : V) : B z (gate B z c d) = 0 := by
  have k : ∀ t : F, (1+t)*t=0 := by decide +kernel
  simp only [gate,part,map_add (B z),map_smul,smul_eq_mul,k,add_zero]

theorem sums (u c d a b : V) :
    (tick B u c d (a,b)).1+(tick B u c d (a,b)).2 = turn B u (a+b) := by
  have stable (z : V) : turn B (gate B z c d) z = z := by rw [turn,silent,zero_smul,add_zero]
  dsimp only [tick]
  rw [← Intrinsic.linear,stable,Intrinsic.linear]

include alt in
theorem reversible (u c d : V) : Function.Bijective (tick B u c d) := by
  have l : Function.LeftInverse (back B u c d) (tick B u c d) := by
    rintro ⟨a,b⟩
    unfold back
    rw [sums,Intrinsic.linear]
    simp only [tick,twiceTurn B alt]
  have r : Function.RightInverse (back B u c d) (tick B u c d) := by
    rintro ⟨a,b⟩
    have stable (z : V) : turn B (gate B z c d) z = z := by rw [turn,silent,zero_smul,add_zero]
    simp only [tick,back,twiceTurn B alt]
    rw [← Intrinsic.linear,stable,twiceTurn B alt,twiceTurn B alt]
  exact ⟨l.injective,r.surjective⟩

theorem anonymous (u c d a b : V) :
    tick B u d c (b,a) = (tick B u c d (a,b)).swap ∧
    tick B u d c (a,b) = tick B u c d (a,b) := by
  dsimp only [tick,gate]
  rw [add_comm (turn B u b) (turn B u a),add_comm (part B _ d)]
  exact ⟨rfl,rfl⟩

include alt in
theorem conjugate (u c a : V) :
    turn B u (turn B (turn B u c) (turn B u a)) = turn B c a := by
  have eq (v x : V) : turn B v x = x + B x v • v := rfl
  rw [eq (turn B u c),common_turn B alt,Intrinsic.linear,twiceTurn B alt]
  rcases (by decide +kernel : ∀ i : F, i=0 ∨ i=1) (B a c) with h|h
  · rw [h,zero_smul,eq c,h,zero_smul]
    simp [turn]
  · rw [h,one_smul,twiceTurn B alt,eq c,h,one_smul]

include alt in
theorem finish (u c d a b : V) :
    let g := gate B (turn B u (a+b)) c d
    let t := turn B u g
    let v := gate B (a+b) c d
    block B u c d (a,b) = (turn B v (turn B t a),turn B v (turn B t b)) := by
  have conj (w x : V) : turn B u (turn B w (turn B u x)) = turn B (turn B u w) x := by
    simpa only [twiceTurn B alt] using conjugate B alt u (turn B u w) x
  have s := sums B u c d a b
  dsimp only [block]
  rw [tick]
  rw [← Intrinsic.linear,s,twiceTurn B alt]
  dsimp only [tick]
  rw [conj,conj,Intrinsic.linear B u a b]

#print axioms reversible
#print axioms anonymous
#print axioms finish
end Interior.Orientation

namespace Interior.Orientation
open Interior.Mutual Interior.Revision Interior.Witness
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ x, B x x = 0)
include alt in
theorem paths (a b c d : V) (p : B c d=1)
    (ac : B a c=1) (bc : B b c=1) (ad : B a d=1) (bd : B b d=0) :
    block B (c+d) c d (a,b) = (a,b) ∧
    block B ((a+b)+(c+d)) c d (a,b) = (a+c,b+c) := by
  have yc : B (a+b) c=0 := by rw [map_add B,LinearMap.add_apply,ac,bc]; decide
  have yd : B (a+b) d=1 := by rw [map_add B,LinearMap.add_apply,ad,bd,add_zero]
  have qc : B (c+d) c=1 := by
    rw [map_add B,LinearMap.add_apply,alt,zero_add,sym B alt d c,p]
  have qd : B (c+d) d=1 := by rw [map_add B,LinearMap.add_apply,alt,add_zero,p]
  have h : B (a+b) (c+d)=1 := by rw [map_add (B (a+b)),yc,yd,zero_add]
  have cl : turn B (c+d) (a+b) = (a+b)+(c+d) := by rw [turn,h,one_smul]
  have x : B ((a+b)+(c+d)) c=1 := by rw [map_add B,LinearMap.add_apply,yc,qc,zero_add]
  have z : B ((a+b)+(c+d)) d=0 := by rw [map_add B,LinearMap.add_apply,yd,qd]; decide
  have td : turn B (c+d) d = c := by
    rw [turn,sym B alt d (c+d),qd,one_smul,add_left_comm,twice,add_zero]
  have two : (1:F)+1=0 := by decide
  have g : gate B (a+b) c d = c := by
    simp only [gate,part,yc,yd,two,add_zero,one_smul,zero_smul]
  have f : gate B ((a+b)+(c+d)) c d = d := by
    simp only [gate,part,x,z,two,add_zero,zero_add,one_smul,zero_smul]
  have v : gate B (c+d) c d = 0 := by
    simp only [gate,part,qc,qd,two,zero_smul,zero_add]
  constructor
  · rw [finish B alt,cl,f,td,g,twiceTurn B alt,twiceTurn B alt]
  · rw [finish B alt,(exchange B alt _ _ h).1,v,g]
    simp only [turn,map_zero,map_zero B,LinearMap.zero_apply,smul_zero,zero_smul,add_zero,ac,bc,one_smul]

-- The local selector compares its two constituents against the two other sums.
def split (a q r : V) := B a q + B a r

theorem invariant (a b q r : V) (h : B (a+b) q=1) (k : B (a+b) r=1) :
    split B a q r = split B b q r ∧ split B a q r = split B a r q := by
  rw [map_add B,LinearMap.add_apply] at h k
  exact ⟨(by decide +kernel : ∀ i j k l : F, i+j=1 → k+l=1 → i+k=j+l) _ _ _ _ h k,
    add_comm _ _⟩

theorem creates (a c q r : V) (h : split B a q r=0)
    (l : B c q=1) (k : B c r=0) : split B (a+c) q r=1 := by
  unfold split at *
  rw [map_add B,LinearMap.add_apply,LinearMap.add_apply,l,k,add_zero,add_right_comm,h,zero_add]

#print axioms paths
#print axioms invariant
#print axioms creates
end Interior.Orientation

namespace Interior.Orientation
open Interior.Witness
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ x, B x x = 0)

-- The first constituent below is arbitrary by invariant. XOR is insensitive
-- to the permutation of the three local bits.
def observed (c d e f : V) (p : V × V) :=
  split B p.1 (c+d) (e+f) + split B c (p.1+p.2) (e+f) +
  split B e (p.1+p.2) (c+d)

include alt in
theorem anonymous_read (a b c d e f : V) (p : B c d=1)
    (ac : B a c=1) (bc : B b c=1) (ad : B a d=1) (bd : B b d=0)
    (first : split B a (c+d) (e+f)=0)
    (second : split B c (a+b) (e+f)=0)
    (third : split B e (a+b) (c+d)=0) :
    Recovers (fun event : Bool =>
      observed B c d e f (block B (Witness.control (c+d) (a+b) event) c d (a,b))) id := by
  obtain ⟨clean,broken⟩ := paths B alt a b c d p ac bc ad bd
  have cq : B c (c+d)=1 := by rw [map_add (B c),alt,zero_add,p]
  have cy : B c (a+b)=0 := by
    rw [Mutual.sym B alt c (a+b),map_add B,LinearMap.add_apply,ac,bc]; decide
  have cr : B c (e+f)=0 := by
    unfold split at second
    rwa [cy,zero_add] at second
  have ch := creates B a c _ _ first cq cr
  have restore : (a+c)+(b+c) = a+b := by rw [add_add_add_comm,twice,add_zero]
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  cases x <;> cases y <;> simp [Witness.control,clean,broken,observed,restore,first,second,third,ch] at h ⊢

-- Any relabelling commuting with a bijection fixes the input exactly
-- when it fixes the output. Direction cannot arise under complete symmetry.
theorem stabilizer {X : Type} (act update : X → X) (inj : Function.Injective update)
    (comm : ∀ x, act (update x) = update (act x)) (x : X) :
    act (update x) = update x ↔ act x = x := by rw [comm,inj.eq_iff]
#print axioms anonymous_read
#print axioms stabilizer
end Interior.Orientation
