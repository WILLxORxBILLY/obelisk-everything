import Fresh
namespace Fresh
set_option autoImplicit false
set_option maxHeartbeats 4000000
def per (x y z : Row) :=
  x.a*(y.b*z.c+y.c*z.b)+x.b*(y.a*z.c+y.c*z.a)+x.c*(y.a*z.b+y.b*z.a)
def latin (a b c : Nat) := a^3+b^3+c^3+3*a*b*c
def other (a b c : Nat) := a^3+a*b^2+a*b*c+a*c^2+b^2*c+b*c^2
def price6 (a b c : Nat) :=
  max ((a^2+b^2+c^2)^3) (max ((latin a b c)^2) ((other a b c)^2))
theorem attain (a b c : Nat) :
    per ⟨a,b,c⟩ ⟨c,a,b⟩ ⟨b,c,a⟩ = latin a b c ∧
    per ⟨a,b,c⟩ ⟨c,b,a⟩ ⟨c,a,b⟩ = other a b c ∧
    a * per ⟨a,c,b⟩ ⟨b,0,a⟩ ⟨c,a,0⟩ +
    b * per ⟨a,0,b⟩ ⟨b,c,a⟩ ⟨c,b,0⟩ +
    c * per ⟨a,0,c⟩ ⟨b,c,0⟩ ⟨c,b,a⟩ = (a^2+b^2+c^2)^2 := by
  simp only [per,latin,other]
  grind
def rot (a b c : Nat) : Fin 6 → Row
| ⟨0,_⟩ => ⟨a,b,c⟩
| ⟨1,_⟩ => ⟨a,c,b⟩
| ⟨2,_⟩ => ⟨b,a,c⟩
| ⟨3,_⟩ => ⟨b,c,a⟩
| ⟨4,_⟩ => ⟨c,a,b⟩
| ⟨5,_⟩ => ⟨c,b,a⟩
def bucket (a b c : Nat) : Fin 10 → Nat
| ⟨0,_⟩ => 6*a*b*c
| ⟨1,_⟩ => 2*a*b^2 + 2*a*b*c + 2*a*c^2
| ⟨2,_⟩ => 2*a^2*c + 2*a*b*c + 2*b^2*c
| ⟨3,_⟩ => 2*a^2*b + 2*a*c^2 + 2*b^2*c
| ⟨4,_⟩ => 2*a^2*c + 2*a*b^2 + 2*b*c^2
| ⟨5,_⟩ => 2*a^2*b + 2*a*b*c + 2*b*c^2
| ⟨6,_⟩ => a^2*b + a^2*c + a*b*c + a*c^2 + b^3 + b*c^2
| ⟨7,_⟩ => a^2*b + a^2*c + a*b^2 + a*b*c + b^2*c + c^3
| ⟨8,_⟩ => a^3 + a*b^2 + a*b*c + a*c^2 + b^2*c + b*c^2
| ⟨9,_⟩ => a^3 + 3*a*b*c + b^3 + c^3
def index : Fin 6 → Fin 6 → Fin 10
| ⟨0,_⟩, ⟨0,_⟩ => 0
| ⟨0,_⟩, ⟨1,_⟩ => 1
| ⟨0,_⟩, ⟨2,_⟩ => 2
| ⟨0,_⟩, ⟨3,_⟩ => 3
| ⟨0,_⟩, ⟨4,_⟩ => 4
| ⟨0,_⟩, ⟨5,_⟩ => 5
| ⟨1,_⟩, ⟨0,_⟩ => 1
| ⟨1,_⟩, ⟨1,_⟩ => 1
| ⟨1,_⟩, ⟨2,_⟩ => 6
| ⟨1,_⟩, ⟨3,_⟩ => 6
| ⟨1,_⟩, ⟨4,_⟩ => 7
| ⟨1,_⟩, ⟨5,_⟩ => 7
| ⟨2,_⟩, ⟨0,_⟩ => 2
| ⟨2,_⟩, ⟨1,_⟩ => 6
| ⟨2,_⟩, ⟨2,_⟩ => 2
| ⟨2,_⟩, ⟨3,_⟩ => 8
| ⟨2,_⟩, ⟨4,_⟩ => 6
| ⟨2,_⟩, ⟨5,_⟩ => 8
| ⟨3,_⟩, ⟨0,_⟩ => 3
| ⟨3,_⟩, ⟨1,_⟩ => 6
| ⟨3,_⟩, ⟨2,_⟩ => 8
| ⟨3,_⟩, ⟨3,_⟩ => 4
| ⟨3,_⟩, ⟨4,_⟩ => 9
| ⟨3,_⟩, ⟨5,_⟩ => 7
| ⟨4,_⟩, ⟨0,_⟩ => 4
| ⟨4,_⟩, ⟨1,_⟩ => 7
| ⟨4,_⟩, ⟨2,_⟩ => 6
| ⟨4,_⟩, ⟨3,_⟩ => 9
| ⟨4,_⟩, ⟨4,_⟩ => 3
| ⟨4,_⟩, ⟨5,_⟩ => 8
| ⟨5,_⟩, ⟨0,_⟩ => 5
| ⟨5,_⟩, ⟨1,_⟩ => 7
| ⟨5,_⟩, ⟨2,_⟩ => 8
| ⟨5,_⟩, ⟨3,_⟩ => 7
| ⟨5,_⟩, ⟨4,_⟩ => 8
| ⟨5,_⟩, ⟨5,_⟩ => 5

theorem reduce (a b c : Nat) (i j : Fin 6) :
  per ⟨a,b,c⟩ (rot a b c i) (rot a b c j) = bucket a b c (index i j) := by
  match i,j with
  | ⟨0,_⟩, ⟨0,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨0,_⟩, ⟨1,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨0,_⟩, ⟨2,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨0,_⟩, ⟨3,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨0,_⟩, ⟨4,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨0,_⟩, ⟨5,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨1,_⟩, ⟨0,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨1,_⟩, ⟨1,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨1,_⟩, ⟨2,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨1,_⟩, ⟨3,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨1,_⟩, ⟨4,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨1,_⟩, ⟨5,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨2,_⟩, ⟨0,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨2,_⟩, ⟨1,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨2,_⟩, ⟨2,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨2,_⟩, ⟨3,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨2,_⟩, ⟨4,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨2,_⟩, ⟨5,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨3,_⟩, ⟨0,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨3,_⟩, ⟨1,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨3,_⟩, ⟨2,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨3,_⟩, ⟨3,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨3,_⟩, ⟨4,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨3,_⟩, ⟨5,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨4,_⟩, ⟨0,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨4,_⟩, ⟨1,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨4,_⟩, ⟨2,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨4,_⟩, ⟨3,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨4,_⟩, ⟨4,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨4,_⟩, ⟨5,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨5,_⟩, ⟨0,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨5,_⟩, ⟨1,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨5,_⟩, ⟨2,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨5,_⟩, ⟨3,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨5,_⟩, ⟨4,_⟩ => simp only [rot, per, index, bucket]; grind
  | ⟨5,_⟩, ⟨5,_⟩ => simp only [rot, per, index, bucket]; grind
theorem zone0 (x y z : Nat) (i : Fin 10) : bucket (x + y + 2*z) (y + z) (z) i ≤ other (x + y + 2*z) (y + z) (z) := by
  match i with
  | ⟨0,_⟩ =>
    apply Nat.le.intro (k := x^3 + 3*x^2*y + 6*x^2*z + 4*x*y^2 + 9*x*y*z + 9*x*z^2 + 2*y^3 + 6*y^2*z + 6*y*z^2 + 4*z^3)
    simp only [bucket,other]
    grind
  | ⟨1,_⟩ =>
    apply Nat.le.intro (k := x^3 + 3*x^2*y + 6*x^2*z + 2*x*y^2 + 9*x*y*z + 9*x*z^2 + 2*y^2*z + 6*y*z^2 + 4*z^3)
    simp only [bucket,other]
    grind
  | ⟨2,_⟩ =>
    apply Nat.le.intro (k := x^3 + 3*x^2*y + 4*x^2*z + 4*x*y^2 + 9*x*y*z + 5*x*z^2 + 2*y^3 + 6*y^2*z + 6*y*z^2 + 2*z^3)
    simp only [bucket,other]
    grind
  | ⟨3,_⟩ =>
    apply Nat.le.intro (k := x^3 + x^2*y + 4*x^2*z + 3*x*y*z + 5*x*z^2 + 2*y*z^2 + 2*z^3)
    simp only [bucket,other]
    grind
  | ⟨4,_⟩ =>
    apply Nat.le.intro (k := x^3 + 3*x^2*y + 4*x^2*z + 2*x*y^2 + 7*x*y*z + 5*x*z^2 + 2*y^2*z + 4*y*z^2 + 2*z^3)
    simp only [bucket,other]
    grind
  | ⟨5,_⟩ =>
    apply Nat.le.intro (k := x^3 + x^2*y + 4*x^2*z + x*y*z + 5*x*z^2 + 2*z^3)
    simp only [bucket,other]
    grind
  | ⟨6,_⟩ =>
    apply Nat.le.intro (k := x^3 + 2*x^2*y + 4*x^2*z + 2*x*y^2 + 6*x*y*z + 5*x*z^2 + 2*y^2*z + 4*y*z^2 + 2*z^3)
    simp only [bucket,other]
    grind
  | ⟨7,_⟩ =>
    apply Nat.le.intro (k := x^3 + 2*x^2*y + 4*x^2*z + x*y^2 + 4*x*y*z + 5*x*z^2 + 2*y*z^2 + 2*z^3)
    simp only [bucket,other]
    grind
  | ⟨8,_⟩ =>
    apply Nat.le.intro (k := 0)
    simp only [bucket,other]
    grind
  | ⟨9,_⟩ =>
    apply Nat.le.intro (k := x*y^2)
    simp only [bucket,other]
    grind
theorem zone1 (x y z : Nat) (i : Fin 10) : bucket (3*x + y + z) (2*x + y + z) (x + z) i ≤ latin (3*x + y + z) (2*x + y + z) (x + z) := by
  match i with
  | ⟨0,_⟩ =>
    apply Nat.le.intro (k := 18*x^3 + 24*x^2*y + 9*x^2*z + 12*x*y^2 + 9*x*y*z + 2*y^3 + 3*y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨1,_⟩ =>
    apply Nat.le.intro (k := 12*x^3 + 10*x^2*y + 7*x^2*z + 2*x*y^2 + 5*x*y*z + y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨2,_⟩ =>
    apply Nat.le.intro (k := 16*x^3 + 24*x^2*y + 7*x^2*z + 12*x*y^2 + 9*x*y*z + 2*y^3 + 3*y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨3,_⟩ =>
    apply Nat.le.intro (k := 4*x^3 + 2*x^2*y + 3*x^2*z + 3*x*y*z + y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨4,_⟩ =>
    apply Nat.le.intro (k := 8*x^3 + 8*x^2*y + 3*x^2*z + 2*x*y^2 + 3*x*y*z + y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨5,_⟩ =>
    apply Nat.le.intro (k := 2*x^3 + x^2*z + x*y*z + y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨6,_⟩ =>
    apply Nat.le.intro (k := 8*x^3 + 8*x^2*y + 4*x^2*z + 2*x*y^2 + 4*x*y*z + y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨7,_⟩ =>
    apply Nat.le.intro (k := 4*x^3 + 2*x^2*y + x^2*z)
    simp only [bucket,latin]
    grind
  | ⟨8,_⟩ =>
    apply Nat.le.intro (k := x^2*z + 2*x*y*z + y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨9,_⟩ =>
    apply Nat.le.intro (k := 0)
    simp only [bucket,latin]
    grind
theorem zone2 (x y z : Nat) (i : Fin 10) : bucket (2*x + 3*y + z) (x + 2*y + z) (x + y + z) i ≤ latin (2*x + 3*y + z) (x + 2*y + z) (x + y + z) := by
  match i with
  | ⟨0,_⟩ =>
    apply Nat.le.intro (k := 4*x^3 + 18*x^2*y + 3*x^2*z + 30*x*y^2 + 9*x*y*z + 18*y^3 + 9*y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨1,_⟩ =>
    apply Nat.le.intro (k := 4*x^3 + 18*x^2*y + 3*x^2*z + 26*x*y^2 + 9*x*y*z + 12*y^3 + 7*y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨2,_⟩ =>
    apply Nat.le.intro (k := 2*x^3 + 12*x^2*y + x^2*z + 24*x*y^2 + 5*x*y*z + 16*y^3 + 7*y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨3,_⟩ =>
    apply Nat.le.intro (k := 2*x^3 + 8*x^2*y + x^2*z + 10*x*y^2 + 3*x*y*z + 4*y^3 + 3*y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨4,_⟩ =>
    apply Nat.le.intro (k := 2*x^3 + 10*x^2*y + x^2*z + 16*x*y^2 + 3*x*y*z + 8*y^3 + 3*y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨5,_⟩ =>
    apply Nat.le.intro (k := 2*x^3 + 6*x^2*y + x^2*z + 6*x*y^2 + x*y*z + 2*y^3 + y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨6,_⟩ =>
    apply Nat.le.intro (k := 2*x^3 + 10*x^2*y + x^2*z + 16*x*y^2 + 4*x*y*z + 8*y^3 + 4*y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨7,_⟩ =>
    apply Nat.le.intro (k := 2*x^3 + 8*x^2*y + x^2*z + 10*x*y^2 + 2*x*y*z + 4*y^3 + y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨8,_⟩ =>
    apply Nat.le.intro (k := y^2*z)
    simp only [bucket,latin]
    grind
  | ⟨9,_⟩ =>
    apply Nat.le.intro (k := 0)
    simp only [bucket,latin]
    grind

theorem maximum (a b c : Nat) (ab : b ≤ a) (bc : c ≤ b) (i j : Fin 6) :
    per ⟨a,b,c⟩ (rot a b c i) (rot a b c j) ≤ max (latin a b c) (other a b c) := by
  rw [reduce]
  by_cases e : b+c ≤ a
  · apply Nat.le_trans _ (Nat.le_max_right _ _)
    have h := zone0 (a-b-c) (b-c) c (index i j)
    rw [show a-b-c+(b-c)+2*c = a by omega, show b-c+c=b by omega] at h
    exact h
  · apply Nat.le_trans _ (Nat.le_max_left _ _)
    by_cases f : a-b ≤ b-c
    · have h := zone1 (a-b) (b-c-(a-b)) (c-(a-b)) (index i j)
      rw [show 3*(a-b)+(b-c-(a-b))+(c-(a-b))=a by omega,
        show 2*(a-b)+(b-c-(a-b))+(c-(a-b))=b by omega, show a-b+(c-(a-b))=c by omega] at h
      exact h
    · have h := zone2 (a-b-(b-c)) (b-c) (c-(a-b)) (index i j)
      rw [show 2*(a-b-(b-c))+3*(b-c)+(c-(a-b))=a by omega,
        show a-b-(b-c)+2*(b-c)+(c-(a-b))=b by omega, show a-b-(b-c)+(b-c)+(c-(a-b))=c by omega] at h
      exact h

theorem clash :
    price6 2 1 1 = 256 ∧ price6 2 2 1 = 841 ∧
    (per ⟨1,1,2⟩ ⟨2,2,1⟩ ⟨2,2,1⟩)^6 > price6 2 1 1 * price6 2 2 1 ^ 2 := by decide
#print axioms maximum
#print axioms attain
#print axioms clash
end Fresh
