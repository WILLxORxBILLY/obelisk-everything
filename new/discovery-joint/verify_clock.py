from audit import *
from dispatch import run
from discover import native
from functools import reduce
key=sys.argv[2];extra=int(key)
menu=E+([extra] if extra else [])
P=json.load(open(Path(sys.argv[3])/('five.json' if extra else 'plans.json')))[key]
program=json.load(open(D/'controller.json'))
assert all(k<t for t,q in enumerate(program) for k in q['bits'])
records=[];terms=set();cost=Counter();peaks=[]
for i in range(4320):
    frame=[(v,0) for v in start];word=[];trace=[];ticks=[]
    def move(j):
        global frame
        a=menu[j]
        frame=[(T(a,v),s^(B(a,v)&coc(a,v))) for v,s in frame]
        ticks.append(3);word.append(j)
    def read(j):
        v,s=frame[j];y=2-A[v][i] if s else A[v][i]
        ticks.append(y);trace.append((tuple(word),j,v,s));terms.add((tuple(word),j,v))
        return y
    p,g,c=run(program,move,read)
    assert (p,tuple(word),trace)==execute(i,P,menu)
    records.append(bytes(ticks))
    cost[len(ticks),len(p),word.count(8),g,c]+=1
    if len(ticks)==len(program):peaks.append(i)
assert len(set(records))==4320 and len(peaks)==16
depth=len(program)
print('maximum',depth,'on',peaks)
print('nodes evaluated',sum(g*n for (t,r,a,g,c),n in cost.items()),'changes',sum(c*n for (t,r,a,g,c),n in cost.items()))
save('counts.json',[[*k,n] for k,n in sorted(cost.items())])
txt='model Clock { case 4320 }\nread id = '+str(list(range(4320)))+'\n'
for t in range(depth):
    txt+=f'read x{t} = {[p[t] if t<len(p) else 4 for p in records]}\n'
def rec(t):return '['+','.join(f'x{j}' for j in range(t))+']'
txt+=f'prove covers({rec(depth)},id)\nrefute covers({rec(depth-1)},id)\n'
z=native('Clock',txt)
i,j=z['judgments'][1]['evidence']['collision']
assert records[i][:-1]==records[j][:-1] and i in peaks and j in peaks
print('truncated classes',len({p[:depth-1] for p in records}),'native pair',i,j)
print('prefix',list(records[i][:-1]),'last',records[i][-1],records[j][-1])
# Apply all actual port terms in the Rust language, including fused actors when present.
def port(v):
    return reduce(lambda x,y:f'other({x},{y})',[f'p{j}' for j,a in enumerate(E) if v&a])
def term(word,j):
    expr=port(start[j])
    for a in word:expr=f'turn({port(menu[a])},{expr})'
    return expr
pairs=sorted(terms)
txt='model Actions {\n port [p0,p1,p2,p3,p4,p5,p6,p7]\n compare = '+str([sum(b*B(a,b) for b in E) for a in E])+'\n}\n'
txt+='read zero = '+str([0]*len(pairs))+'\n'
for name,s in [('right',1),('wrong',-1)]:
    txt+=f'case {name} = ['+','.join(term(w[::s],j) for w,j,x in pairs)+']\n'
for k,a in enumerate(E):
    txt+=f'read b{k} = {[B(a,x) for w,j,x in pairs]}\n'
    for name,op in [('right','prove'),('wrong','refute')]:
        txt+=f'{op} force(zero,0,other(b{k},compare(p{k},{name})),0)\n'
print('used slot prefixes',len(pairs),'tests',len(native('Actions',txt)['judgments']))
