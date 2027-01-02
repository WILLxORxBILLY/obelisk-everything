# One beat from the start: counts (a,b,c) of the meanings x, y, x+y go to (a+2bc, b+2ac, c+2ab).
# 1. Do two starts ever give the same counts after one beat? 2. Is a count after one beat also a start in itself? (always: any counts can be a start)
N=70; seen={}; clash=[]
for a in range(N):
    for b in range(N):
        for c in range(N):
            k=(a+2*b*c,b+2*a*c,c+2*a*b)
            if k in seen: clash.append((seen[k],(a,b,c),k))
            else: seen[k]=(a,b,c)
print('starts',N**3,'two starts with the same counts after one beat:',len(clash),clash[:3])
print('(1,1,2) comes from',seen.get((1,1,2)))
odd=sum(1 for k,s in seen.items() if [t%2 for t in k]!=[t%2 for t in s])
print('odd or even changed by a beat:',odd)
# 3. question 1 on views, by meaning only: are [[s,c],[t,c]] and [[c,s],[c,t]] and [s,t] one meaning, on two pairs (16 meanings)?
def B(p,q): return (((p>>1)&q&1) ^ ((q>>1)&p&1) ^ ((p>>3)&(q>>2)&1) ^ ((q>>3)&(p>>2)&1))
n=bad=0
for s in range(16):
    for t in range(16):
        for c in range(16):
            if B(s,t) and B(s,c) and B(t,c):
                assert B(s^c,t^c); n+=1; bad+=((s^c)^(t^c))!=(s^t)
print('three others, each other to the other two:',n,'where the third does not drop out by meaning:',bad)
