from lifts import *
seeds=[]
for row in open('local.log'):
    if row[0].isdigit():
        t,s,n,_=row.split()
        for h in lift(bytes.fromhex(s),int(t)):
            singles=[v for v in h if v!=x and v^x not in h]
            copies=len(span(singles+[x]))//2
            seeds.append([int(n)*copies,*sorted(h)])
print(len(seeds))
print(*outside)
for g in F:print(*sorted(g))
for h in seeds:print(len(h)-1,*h)
