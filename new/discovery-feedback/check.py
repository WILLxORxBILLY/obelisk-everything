from replay import *
from controller import run
from discover import native
from functools import reduce
P=json.load(open('evidence/best.json'))
prog=json.load(open('native/controller.json'))
assert all(k<t for t,q in enumerate(prog) for k in q['bits'])
R=[];prefix=set();cost=Counter();paths=[];grades=set()
for i in range(len(next(iter(A.values())))):
    f=[(v,0) for v in start];word='';trace=[]
    def move(a):
        global f,word
        f=step(f,a);word+=str(a)
    def read(j):
        v,s=f[j];trace.append((word,j,v,s));prefix.add((word,j,v));grades.add(v)
        return 2-A[v][i] if s else A[v][i]
    p,g,c=run(prog,move,read)
    assert (p,word,trace)==record(P,i)
    R.append(p);cost[len(p),len(word),g,c]+=1
    paths.append([i,len(p),len(word),g,c])
print('states',len(set(R)),'prefix slots',len(prefix),'grades',len(grades))
assert len(set(R))==len(R)==4320
for j,name in enumerate(['reads','turns','gates','changes'],1):
    vals=[x[j] for x in paths];print(name,min(vals),max(vals),sum(vals))
save('costs.json',[[*k,n] for k,n in sorted(cost.items())])
txt='model Signed { case 4320 }\nread id = '+str(list(range(len(R))))+'\n'
for j in range(19):txt+=f'read r{j} = {[(p+bytes([3])*19)[j] for p in R]}\n'
def rec(n):return '['+','.join(f'r{j}' for j in range(n))+']'
txt+=f'prove covers({rec(19)},id)\nrefute covers({rec(18)},id)\n'
z=native('Signed',txt)
e=z['judgments'][1]['evidence'];u,v=e['collision']
assert R[u][:18]==R[v][:18] and R[u]!=R[v]
print('native collision',u,v,list(R[u]),list(R[v]))
# A concrete force obstruction and minimum one-bit sign repair.
a,b=R[u][-1],R[v][-1]
assert {a,b}=={0,2}
target=[int(i==v) for i in (u,v)]
txt='model Last { case 2 }\nread old = [0,0]\nread bitlast = '+str([a//2,b//2])+'\nread target = '+str(target)+'\n'
txt+='''prove force(old,0,target,"free")
refute derive([old],target)
refute covers(old,target)
prove derive([old,bitlast],target)
prove covers([old,bitlast],target)
'''
native('Last',txt)
# Verify every signed state shares the ordered multiplication law. Audit the pair coupling.
for s,ids in G.items():
    for x in s:
        for y in s:
            assert all((A[x][i]==0)^(A[y][i]==0)^bool(coc(x,y))==((A[x^y][i]==0) if x!=y else False) for i in ids)
    n=[r for r in L if len(r&s)==7]
    assert len(n)==15
    for x in set(A)-s:assert sum(x in r for r in n)==1
    for r in n:
        a,b=[Counter(tuple(A[x][i] for x in sorted(r&s)) for i in G[g]) for g in (r,s)]
        assert a==b and len(a)==8 and set(a.values())=={2}
print('neighbor and sign checks passed')
pairs=sorted(prefix)
def term(w,j):
    t=reduce(lambda a,b:f'other({a},{b})',[f'p{k}' for k,a in enumerate(E) if start[j]&a])
    for i in w:t=f'turn(p{i},{t})'
    return t
cmp=[sum(b*B(a,b) for b in E) for a in E]
txt='model Motion {\n port [p0,p1,p2,p3,p4,p5,p6,p7]\n compare = '+str(cmp)+'\n}\n'
txt+='read zero = '+str([0]*len(pairs))+'\n'
for label,sign in [('right',1),('back',-1)]:
    txt+=f'case {label} = ['+','.join(term(w[::sign],j) for w,j,x in pairs)+']\n'
for k,a in enumerate(E):
    txt+=f'read b{k} = {[B(a,x) for w,j,x in pairs]}\n'
    for label,op in [('right','prove'),('back','refute')]:
        txt+=f'{op} force(zero,0,other(b{k},compare(p{k},{label})),0)\n'
print('motion checks',len(native('Motion',txt)['judgments']))
