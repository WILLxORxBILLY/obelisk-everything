"""Issue inside-word probes and synthesize a common signed meter."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split("pin8=")[0])
# Independent matrices use only the columns derived by the interpreter.
sys.argv[1]=str(dst)
from pair import B,C,J,K,gate,candidate,E,I
from lift import lift
eq=np.array_equal
def col(name,it):return 'read '+name+' = '+line(map(int,it))+'\n'
def t(w,x,f):
    for g in w:x^=int(g*f[g,x])
    return x
def search(pairs):
    for a,b in pairs:
        if not all(t(a,6,f)==6 for f in (B,C)):continue
        for i in range(1,4):
            for x in E['common']:
                z=[[t(r[i:],x,f) for r in (a,b)] for f in (B,C)]
                if z[0]!=z[1]:continue
                u,v=z[0]
                if {u,v}<=set(E['common']) and all(f[6,u]!=f[6,v] for f in (B,C)):
                    return (a,b),i,x,(u,v)
pairs=candidate()
words,cut,x,output=search(pairs)
assert eq(lift(words[0]),-lift(words[1]))
print('first simultaneous meter',words,'cut',cut,'injection',x,'exit',output)
log={}
for k,f,j in zip('EU',(B,C),(J,K)):
    raw=(dst/('Closure'+k+'.obl')).read_text().split('read m1 =')[0]
    def actor(x):return ('p' if x.bit_count()==1 else 'h')+str(x)
    src=raw+col('zero',[1]+[0]*255)
    for side,w in enumerate(words):
        for n,ss in enumerate((w,w[cut:])):
            u='p'+str((6,x)[n])
            for i,g in enumerate(ss):
                v=f'r{side}c{n}p{i}'
                src+=f'{v} = turn({actor(g)},{u})\n'
                u=v
            src+=f'read z{side}c{n} = compare({u},bank)\n'
    src+='prove covers(z0c0,z1c0)\nprove covers(z0c1,z1c1)\n'
    val,tests=panel('Path'+k,src)
    colls=[]
    for n in range(2):
        colls.append([next(i for i in range(256) if list(f[i])==val[f'z{a}c{n}']) for a in range(2)])
    assert colls==[[6,6],list(output)]
    src='model Tell'+k+' { case 2 }\n'+col('target',[0,1])+col('old',[1,1])
    src+=col('fresh',[val['z'+str(a)+'c1'][6] for a in range(2)])
    src+='''prove covers(old,target)
prove force(old,1,target,"free")
prove force(old,0,target,"infeasible")
prove derive([old],target)
prove covers(fresh,target)
prove derive([fresh],target)
prove force(fresh,0,target,0)
prove force(fresh,1,target,1)
'''
    _,tests=panel('Tell'+k,src)
    assert [i['satisfied'] for i in tests]==[False,True,True,False,True,True,True,True]
    print(k,colls,'least endpoint collision',tests[0]['evidence']['collision'])
    H=j[6]
    p=gate(words[0],j)
    assert eq(p,gate(words[1],j)) and eq(p@H,H@p)
    for z in range(5):
        for g in np.flatnonzero(np.array([not eq(y,y.T) for y in j])):
            m,n=(gate(w[z:],j)@(I+j[g])@gate(w[:z],j) for w in words)
            assert np.trace(m.T@n)>=256
    # Controlled comparison of H on a separate binary flag, with one connected source.
    Z=np.diag([1,-1])
    U=np.eye(32,dtype=np.int64)
    for a in (1,7):
        for v in (np.eye(2,dtype=np.int64),Z):
            U=(np.eye(32,dtype=np.int64)+np.kron(v,j[a]))@U
    assert eq(j[1]@H,j[7])
    assert eq(U,4*np.block([[-H,0*I],[0*I,I]]))
    log[k]=[]
    for side,(w,g) in enumerate(zip(words,output)):
        q=gate(w[cut:],j)@j[x]@gate(w[:cut],j)
        sign=(-1)**side
        assert eq(q,sign*j[g]@p) and eq(H@q,sign*q@H)
        # Columns for |+> on the flag and arbitrary live input. All scales kept.
        q2=U@np.kron(np.eye(2,dtype=np.int64),q)@U@np.vstack((I,I))
        assert eq(q2,16*np.vstack((sign*q,q)))
        corrected=-sign*j[g]@q
        assert eq(corrected,p)
        log[k].append(dict(word=w,hit=side,grade=g,phase=sign))
    print(k,'600 single insertions have positive trace, exact full-input meter and correction PASS')
Y=[6]+[6^g for g in E['common'] if B[6,g] and C[6,g]]
# One route per ordered pair of first actors, using the same probe and meter axes.
def choose(i,j):
    for y in Y:
        for x in E['common']:
            if all(f[i,x]*f[y,i]^f[j,x]*f[y,j] for f in (B,C)):return x,y
    raise AssertionError
def verify(routes):
    src='model Routes { case '+str(len(routes))+' }\n'+col('all',[1]*len(routes))
    for k,f in zip('EU',(B,C)):
        for n in (0,1):
            src+=col(k+'inj'+str(n),[f[r[n],x] for r,x,y in routes])
            src+=col(k+'mark'+str(n),[f[r[n],y] for r,x,y in routes])
            src+=f'read {k}z{n} = change({k}inj{n},{k}mark{n})\n'
        src+=f'read {k}hit = other({k}z0,{k}z1)\nprove force(all,1,{k}hit,1)\n'
    test('Routes',src)
first=sorted({(a[0],b[0]) for a,b in pairs})
routes=[(r,*choose(*r)) for r in first]
verify(routes)
D={r:(x,y) for r,x,y in routes}
schedules=[]
for _,a,b,_ in json.loads((dst/'twins.json').read_text())['table']:
    s=next(i for i in range(8) if a[i]!=b[i])
    r=tuple(sorted((a[s],b[s])))
    x,y=D[r]
    assert a[s+4:]==b[s+4:]
    schedules.append([s,x,y])
    for f,j in ((B,J),(C,K)):
        # Undo the common four-turn target, then compare input-frame marks.
        P=gate(a[s:s+4],j)
        marks=[]
        for w in (a,b):
            g=w[s]
            z=t([g],x,f)
            W=(I-j[g])@j[x]@(I+j[g])//2
            assert eq(W,j[z]) or eq(W,-j[z])
            assert eq(P@W,gate(w[s+1:s+4],j)@j[x]@(I+j[g]))
            marks.append(int(f[y,z]))
        assert sum(marks)==1
print(len(routes),'first-actor pairs, 4480 meter routes, axes used',sorted(set(y for _,x,y in schedules)))
save('meter',dict(example=log,cut=cut,inject=4,routes=routes,plans=schedules))
save('meter-receipts',receipts)
