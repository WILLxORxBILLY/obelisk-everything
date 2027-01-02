import itertools, collections, math
N=45; half=lambda x:(x*23)%N
# 1. the star operation by walking the alternating component of R_i and R_j (R_i joins e_x to o_{x-i})
def star(i,j):
    pairs={}
    for x in range(N):
        # walk from e_x: alternate R_i (e->o), R_j (o->e), ...; go halfway around the component
        comp_len=N//math.gcd(N,(j-i)%N) if i!=j else 1
        node=('e',x); steps=0; use_i=True
        while steps<comp_len:
            if node[0]=='e':
                node=('o',(node[1]-(i if use_i else j))%N)
            else:
                node=('e',(node[1]+(i if use_i else j))%N)
            use_i=not use_i; steps+=1
        pairs[x]=node
    # result must be a matching R_k: e_x -> o_{x-k}
    ks={(x-pairs[x][1])%N for x in range(N) if pairs[x][0]=='o'}
    return ks
star_ok=all(star(i,j)=={half(i+j)} for i in range(N) for j in range(N))
# 2. rounds of M from S0 = {±3, ±5}
M=lambda S:{half(a+b) for a in S for b in S}
S=[{3,42,5,40}]
for _ in range(4): S.append(M(S[-1]))
sizes=[len(s) for s in S]
miss3=sorted(set(range(N))-S[3]); r3_ok=set(miss3)=={6,39,17,28}
r1_ok=S[1]=={0,1,44,3,42,4,41,5,40}
r2_ok=S[2]=={0}|{x for d in range(1,6) for x in (d,N-d)}|{x for d in range(18,23) for x in (d,N-d)}
# 3. origins T(v,u) = {v-8u, v+8u}; reading of an origin = image of the reference set under x -> v + u x
units=[u for u in range(1,N) if math.gcd(u,N)==1]
targets={}
for v in range(N):
    for u in units:
        targets.setdefault(frozenset({(v-8*u)%N,(v+8*u)%N}),(v,u))
img=lambda S0,v,u:frozenset((v+u*x)%N for x in S0)
def per_reading(sets):
    fib=collections.defaultdict(set)
    for T,(v,u) in targets.items(): fib[img(sets,v,u)].add(T)
    return max(len(f) for f in fib.values())
rec=[per_reading(S[k]) for k in range(5)]
add={'none':set(),'+-6':{6,39},'+-17':{17,28},'both':{6,39,17,28}}
table={k:per_reading(S[3]|a) for k,a in add.items()}
# triples of u (up to sign) sharing the holes {±6u} after adding ±17
grp=collections.defaultdict(set)
for u in units: grp[frozenset({(6*u)%N,(-6*u)%N})].add(min(u,N-u))
triples=sorted(tuple(sorted(g)) for g in grp.values())
# subgroup orders and multipliers
order=lambda a:N//math.gcd(a,N)
mult_ok=(16*3)%N==3 and {(8*5)%N,(8*40)%N}=={5,40} and {(16*8)%N,(16*37)%N}!={8,37}
both_fixed=[m for m in units if {(m*3)%N,(m*42)%N}=={3,42} and {(m*5)%N,(m*40)%N}=={5,40}]
print("star = midpoint on all 2,025 pairs:",star_ok)
print("round sizes",sizes,"round 1, 2 contents",r1_ok,r2_ok,"round 3 holes ±6, ±17:",r3_ok)
print("targets",len(targets),"max targets per reading, rounds 0-4:",rec)
print("forced extension, targets per reading:",table)
print("triples",triples,"| orders of 3 and 5:",order(3),order(5),"multipliers",mult_ok,"fixing both pairs:",both_fixed)
