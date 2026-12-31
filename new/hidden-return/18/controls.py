"""Emit native words on physical ten-coordinate profiles. Only supplied cases are tested."""
from bank import *
def ls(S):return '['+','.join(map(str,S))+']'
def emit(name):
    ports=['v'+str(i) for i in range(10)]
    out=['model '+name+' {',' port '+ls(ports),' compare = '+ls(ls(int(j==i^1) for j in range(10)) for i in range(10)),'}','nilp = other(v0,v0)']
    cache={}
    def make(expr):
        if name=='Combine' and 'turn(' in expr:return expr
        if expr not in cache:
            v='w'+str(len(cache));cache[expr]=v;out.append(v+' = '+expr)
        return cache[expr]
    def plus(a,b):return make('other('+a+','+b+')')
    def sumv(V):return reduce(plus,V)
    def val(w):return sumv([v for i,v in enumerate(ports) if w>>i&1]) if w else 'nilp'
    def turn(a,z):return make('turn('+a+','+z+')')
    def delta(a,z):return plus(turn(a,z),z)
    def col(n,v):out.append('read '+n+' = '+ls(v))
    def case(n,v):out.append('case '+n+' = '+ls(v))
    def read(n,k,v):out.append('read '+n+' = compare('+val(dual(k))+','+v+')')
    if name=='Root':
        # The legal contact (1,1) and a crossed pair, omission, decoy, replay and relocation.
        columns=[[],[]];back=[];truth=[]
        for i,mode in enumerate(['honest','omit','copy','swap','stale','move','triple','early']):
            p=[delta(val((1<<j)|(tags[j]<<6)),val(63)) for j in range(2)]
            r=list(map(val,origin[:2]));Z=r+[r[0]]
            if mode=='stale':Z[0]=plus(Z[0],p[0])
            pre=Z[:]
            visits={'swap':[(0,1),(1,0)],'omit':[(1,1)],'copy':[(0,2),(1,1)],
                    'move':[(0,2),(1,1)],'triple':[(0,0)]*3+[(1,1)],
                    'stale':[(1,1)],'early':[(0,0)]*2+[(1,1)]}.get(mode,[(0,0),(1,1)])
            for a,b in visits:Z[b]=turn(p[a],Z[b])
            for j in range(2):
                columns[j].append(plus(Z[2 if mode=='move' and j==0 else j],r[j]))
            for a,b in reversed(visits):Z[b]=turn(p[a],Z[b])
            back.extend(plus(u,v) for u,v in zip(Z,pre))
            truth.append(int(mode=='honest'))
        for j in range(2):
            case('tap'+str(j),columns[j]);read('gate'+str(j),last[j]<<6,'tap'+str(j))
        out+=['read accept = change(gate0,gate1)']
        col('truePath',truth);col('inside',[1,1,1,1,0,0,0,0])
        out+=['prove force(inside,1,other(accept,truePath),0)','refute covers(accept,truePath)',
              'prove force(accept,1,truePath,"free")','prove force(truePath,1,accept,1)']
    else:
        # Eight actual tagged residents per candidate, including a redundant rival.
        left=[];back=[]
        tests=[0,1023,656,42,800,7]
        W=banks()
        for t in tests:
            D=[]
            for i,w in enumerate(W[t]):
                a=val(w|(tags[i]<<6));p=delta(a,val(63))
                y=val(origin[i]);v=turn(p,y)
                D.append(plus(v,y))
                back.append(plus(turn(p,v),y))
            left.append(D)
        for i,c in enumerate(zip(*left)):
            case('port'+str(i),c)
            for k in [1,2,4,14,22]:read('s'+str(k)+'p'+str(i),k,'port'+str(i))
        for key,x,y,z in [('first',1,2,4),('second',1,14,22)]:
            terms=[]
            for i in range(8):
                args=['s'+str(u)+'p'+str(i) for u in (x,y,z)]
                terms.append('change('+args[0]+',change('+','.join(args[1:])+'))')
            out.append('read '+key+' = '+reduce(lambda a,b:'other('+a+','+b+')',terms))
        out+=['read latch = other(first,second)','read unright = other(latch,second)','read clean = other(unright,first)']
        col('expect',[dot(63,d) for d in tests]);col('zero',[0]*len(tests))
        out+=['prove force(zero,0,other(latch,expect),0)','prove force(zero,0,clean,0)',
              'refute covers(first,latch)','refute covers(second,latch)','refute covers(latch,first)']
    case('restored',back)
    for j in range(10):read('check'+str(j),1<<j,'restored')
    col('baseline',[0]*len(back))
    for j in range(10):out.append('prove force(baseline,0,check'+str(j)+',0)')
    Path('native',name+'.obl').write_text('\n'.join(out)+'\n')
if __name__=='__main__':
    for n in ('Root','Combine'):emit(n)
