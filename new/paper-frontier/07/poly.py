import itertools as it
r=lambda x:list(it.permutations(x))
val=lambda u,v,w:sum(u[i]*v[j]*w[k] for i,j,k in it.permutations(range(3)))
from sympy import symbols,expand,Poly,factor
a,b,c,x,y,z=symbols('a b c x y z')
w=(a,b,c)
rows=r(w)
polys=[expand(val(w,l,m)) for l,m in it.product(rows,repeat=2)]
U=list(dict.fromkeys(polys))
def exp(t):return str(expand(t)).replace('**','^')
print('''import Fresh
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
def rot (a b c : Nat) : Fin 6 → Row''')
for j,t in enumerate(rows):print(f'| ⟨{j},_⟩ => ⟨'+','.join(map(str,t))+'⟩')
print('def bucket (a b c : Nat) : Fin 10 → Nat')
for j,t in enumerate(U):print(f'| ⟨{j},_⟩ => '+exp(t))
print('def index : Fin 6 → Fin 6 → Fin 10')
for n,t in enumerate(polys):print(f'| ⟨{n//6},_⟩, ⟨{n%6},_⟩ => {U.index(t)}')
print('''
theorem reduce (a b c : Nat) (i j : Fin 6) :
  per ⟨a,b,c⟩ (rot a b c i) (rot a b c j) = bucket a b c (index i j) := by
  match i,j with''')
for n in range(36):print(f'  | ⟨{n//6},_⟩, ⟨{n%6},_⟩ => simp only [rot, per, index, bucket]; grind')
regions=[(x+y+2*z,y+z,z,'other'),(3*x+y+z,2*x+y+z,x+z,'latin'),(3*y+2*x+z,2*y+x+z,x+y+z,'latin')]
for num,(aa,bb,cc,N) in enumerate(regions):
    ss=' '.join('('+exp(t)+')' for t in (aa,bb,cc))
    target=val((aa,bb,cc),(cc,bb,aa),(cc,aa,bb)) if N=='other' else val((aa,bb,cc),(cc,aa,bb),(bb,cc,aa))
    print(f'theorem zone{num} (x y z : Nat) (i : Fin 10) : bucket {ss} i ≤ {N} {ss} := by\n  match i with')
    for j,t in enumerate(U):
        sl=expand(target-t.subs({a:aa,b:bb,c:cc}))
        assert min(Poly(sl,x,y,z).coeffs())>=0
        print(f'  | ⟨{j},_⟩ =>\n    apply Nat.le.intro (k := {exp(sl)})\n    simp only [bucket,{N}]\n    grind')
print('''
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
end Fresh''')
