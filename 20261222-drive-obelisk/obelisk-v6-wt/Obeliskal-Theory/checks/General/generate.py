"""Expand ten exact integer certificates and generate Lean data.
This script only proposes witnesses. Lean computes every pair margin, checks
the complete required support and computes every optional-bit mask.
"""
from itertools import permutations, product, combinations
from pathlib import Path
proof = """
 0  1 1212210010202001210011220210020110200210211200212001020100211113
 1  6 2211110110202001111022110210010220100120112201111002020110111122
 3  9 2211210010201002210012120120020110200120121210111002020110111122
 9  6 2121210011101002120012120120110110110120212101112001020100121122
11 18 2211111020101002111022110210010210110210113110112001010200121221
15  9 1221210010112001210013110120010210110120212101112001010201111122
25  2 3111110111101011111013110111110110111110113101111101011110111113
27  6 3111111011101002111013110111110110111110113101111101010210111122
31  6 3111120010111011111021120210020110110210113110111101011110111113
63  1 2121210010111101110113110120110120100111122100211101011110111113
"""
T = list(product(range(4), repeat=3))
K = list(permutations((1,2,3),2))

def check(b,d,m):
    assert sum(b.values()) == 4*d+12*m
    assert all(b[t] >= int(len(set(t))<3) for t in T)
    for i,j in combinations(range(3),2):
        for x,y in product(range(4),repeat=2):
            assert sum(b[t] for t in T if (t[i],t[j])==(x,y)) == (d if x==y else m)
    joins = {(a^c,c^e) for (a,c,e),n in b.items() if n}
    return sum(1<<i for i,p in enumerate(K) if p in joins)

def even(seed):
    """Choose an oriented complete graph with affordable outdegrees."""
    q = sorted(range(4),key=lambda i:seed[i,i,i])
    b = seed.copy()
    # Starting from degrees [0,1,2,3], reversing 30 gives [1,1,2,2].
    # When the third budget is 1 reverse 20 to give [1,1,1,3].
    flip = q[3] if b[q[2],q[2],q[2]]>=2 else q[2]
    for j,i in combinations(q,2):
        if i==flip and j==q[0]:
            i,j = j,i
        for t in ((i,i,j),(i,j,i),(j,i,i)):
            b[t]+=1
        b[i,i,i]-=1
    for i in q:
        b[i,i,i]+=1
    return b

def code(b):
    assert all(0<=v<16 for v in b.values())
    return '0x'+''.join(format(b[t],'x') for t in reversed(T))

seeds = {}
for line in proof.strip().splitlines():
    mask, count, digits = line.split()
    assert len(digits)==64
    bag = dict(zip(T,map(int,digits)))
    assert check(bag,6,3)==int(mask)
    orbit = set()
    for q in permutations(range(3)):
        for r in permutations((1,2,3)):
            p = (0,) + r
            b = {tuple(p[t[i]] for i in q): n for t,n in bag.items()}
            key=check(b,6,3)
            orbit.add(key)
            seeds.setdefault(key,b)
    assert len(orbit)==int(count)
assert set(seeds)==set(range(64))
out=['''import Definitions

/-! Lexicographic triple (a,b,c) has digit 16*a + 4*b + c,
counted from the least significant hexadecimal digit at zero.
Only these explicit witnesses use a finite digit bound. -/

set_option autoImplicit false
namespace OthernessThreshold

def unpack (n : Nat) : Bag := fun a b c =>
  n / 16^(16*a.val + 4*b.val + c.val) % 16

def baseCheck (ns : List Nat) (d m : Nat) : Bool :=
  (List.range 64).all fun i =>
    let b := unpack (ns[i]?.getD 0)
    decide (Legal b d m ∧ mask b = i)

theorem base_ok (ns : List Nat) (d m : Nat) (h : baseCheck ns d m = true) : Free d m := by
  intro i
  have hi := List.all_eq_true.mp h i.val (List.mem_range.mpr i.isLt)
  exact ⟨unpack (ns[i.val]?.getD 0), of_decide_eq_true hi⟩
''']
for d,m in [(6,3),(7,4)]:
    vals=[]
    for i in range(64):
        b=seeds[i] if m==3 else even(seeds[i])
        assert check(b,d,m)==i
        vals.append(code(b))
    data=',\n  '.join(vals)
    out.append(f'''
def seed{m} : List Nat := [
  {data}]

set_option maxRecDepth 8192 in
set_option maxHeartbeats 12000000 in
theorem checked{m} : baseCheck seed{m} {d} {m} = true := by decide +kernel

theorem free{m} : Free {d} {m} := base_ok seed{m} {d} {m} checked{m}
#print axioms checked{m}
#print axioms free{m}
''')
out.append('\n#print axioms base_ok\nend OthernessThreshold\n')
print(''.join(out),end='')
