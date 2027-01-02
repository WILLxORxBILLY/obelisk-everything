exec(open('carried.py').read().split('seen = {}')[0])
def grid(name, n, E):
    r = run(n, E); print(f'{name:34s}: all questions carried {r[0]} | classes {r[1]} of {r[2]} | ways from a thing {r[3]}')
from itertools import combinations
grid('ring of 4 (each other to 2)', 4, [(0,1),(1,2),(2,3),(3,0)])
grid('two threes (K3,3: each other to 3)', 6, [(a,b) for a in range(3) for b in range(3,6)])
grid('octahedron (each other to 4)', 6, [(a,b) for a,b in combinations(range(6),2) if b != a+3 or a >= 3])
grid('star, one with 7 silent others', 8, [(0,i) for i in range(1,8)])
grid('all other to all, 7', 7, list(combinations(range(7),2)))
grid('ring of 6', 6, [(i,(i+1)%6) for i in range(6)])
grid('cube (each other to 3)', 8, [(a,b) for a in range(8) for b in range(a+1,8) if bin(a^b).count('1')==1])
