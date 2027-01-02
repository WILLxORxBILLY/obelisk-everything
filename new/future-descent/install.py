"""Synthesize and replay one fixed expression graph. No terminal-output lookup or chart branch."""
from native import model,read,compare,plane,names,verify,save,force
from core import *
import native,tempfile
BOOK=json.load(open('evidence/compiler.json'))
def compile_loader(original=False):
    defs=[];table={}
    def gate(op,x,y):
        if op=='other' and y<x:x,y=y,x
        key=op,x,y
        if key not in table:
            table[key]=len(defs)+5
            defs.append(key)
        return table[key]
    T=lambda x,y:gate('turn',x,y)
    add=lambda x,y:gate('other',x,y)
    D=lambda x,y:add(T(x,y),y)
    A,B,x,y,z=range(5)
    if not original:
        X,Y=T(A,T(B,x)),T(A,T(B,y))
        r=T(add(x,X),z)
        s=T(X,z)
        w=T(add(y,Y),s)
        u=add(X,T(X,add(z,r)))
        v=add(Y,T(Y,add(w,s)))
        return defs,[x,X,u,z,y,Y,v,w,r,s],[]
    def flag(p,q):return D(A,T(q,T(p,A)))
    first,left,right=flag(x,z),flag(x,y),flag(x,T(y,z))
    def mux(m,v,w):
        if v==w:return v
        e=add(v,w)
        return add(v,add(D(B,D(m,e)),D(m,D(B,e))))
    V={}
    for key,rec in BOOK.items():
        row=[x,T(A,T(B,x)),y,z]
        for i,j in rec['nodes']:row.append(T(row[i],row[j]))
        V[int(key)]=[row[i] for i in rec['out']]
    outs=[mux(first,mux(left,u,v),mux(right,w,t))for u,v,w,t in zip(V[1],V[72],V[160],V[278])]
    return defs,outs,[first,left,right]
def evalgraph(graph,inp,broken=None):
    defs,outputs,mask=graph
    v=[1,2]+[x+1 for x in inp[:3]]
    for k,(op,i,j)in enumerate(defs):
        a,b=v[i],v[j]
        v.append((a^b if op=='other' or a!=b and a and b else b)if broken!=k else 0)
    return tuple(v[j]-1 for j in outputs),v
def emit(name,H0,graph):
    defs,outputs,m=graph
    L=model(name,plane)+['pc = other(p0,p1)']
    checks=[];signals=[];expected={}
    for n,x in enumerate(H0):
        out,s=evalgraph(graph,x)
        assert out==ten[x]
        V=names[:2]+[names[t] for t in x[:3]]
        for k,(op,i,j) in enumerate(defs):
            t=f'v{n}g{k}'
            L.append(f'{t} = {op}({V[i]},{V[j]})')
            V.append(t);expected[t]=s[len(V)-1]
        checks.extend(compare(V[j],names[b]) for j,b in zip(outputs,out))
        # Guard against 0, which is also silent to the expected charge.
        signals.extend(compare(V[j],names[(b+1)%3]) for j,b in zip(outputs,out))
    L+=[read('same',checks),force('same',len(checks),0),read('active',signals),force('active',len(signals),1)]
    ans=verify(native.save(name,L))['values']
    for t,w in expected.items():
        assert ans[t]['answers']==[(w>>1)&1,w&1]
def cost(graph):
    defs,out,m=graph
    depth=[0]*5
    for op,i,j in defs:depth.append(1+max(depth[i],depth[j]))
    root=set(out);live=set(root);peak=len(live)
    for k in reversed(range(len(defs))):
        if k+5 in live:
            live.remove(k+5);live.update(defs[k][1:])
        peak=max(peak,len(live))
    corrupted=[sum(evalgraph(graph,x,j)[0]!=ten[x]for x in H) for j in range(len(defs))]
    print('straight-line loader',dict(Counter(t[0]for t in defs)),'depth',max(depth),'live before/after',peak,'zeroed nodes exposed',sum(bool(y)for y in corrupted))
    return dict(nodes=defs,out=out,flags=m,depth=max(depth),live=peak,fault=corrupted)
if __name__=='__main__':
    old=compile_loader(True)
    assert all(evalgraph(old,x)[0]==ten[x] for x in H)
    cost(old)
    graph=compile_loader()
    for x,y in product(H,repeat=2):
        out=evalgraph(graph,turn(x[:3],y[:3]))[0]
        assert out==ten[turn(x,y)]
    native.cert={}
    with tempfile.TemporaryDirectory()as work:
        native.tmp=Path(work)/'Install.obl'
        for i in range(3):emit('Install'+str(i),H[9*i:9*i+9],graph)
    res=cost(graph)
    res['native']=native.cert
    Path('evidence/install.json').write_text(json.dumps(res,sort_keys=True,indent=1)+'\n')
    print('fixed native graph on all 27 cases / 729 joins via coordinate turn and re-encoding / 6 judgment inversions')

def join_graph():
    # Two complete banks with independently chosen colors in the same orientation.
    # All indices refer to already constructed names. Initial slots 0..19.
    defs=[]
    def node(op,x,y):
        defs.append((op,x,y))
        return 19+len(defs)
    T=lambda x,y:node('turn',x,y)
    O=lambda x,y:node('other',x,y)
    V={i:T(i,i+10)for i in (0,1,3,4,5,7,8,9)}
    V[2]=O(V[1],T(V[1],O(V[3],V[8])))
    V[6]=O(V[5],T(V[5],O(V[7],V[9])))
    return defs,[V[i]for i in range(10)]
def reuse():
    defs,outputs=join_graph()
    native.cert={}
    with tempfile.TemporaryDirectory()as work:
        native.tmp=Path(work)/'Combine.obl'
        for part in range(9):
            title=f'Combine{part}';L=model(title,plane)+['pc = other(p0,p1)'];same=[];active=[];expected={}
            for j,(x,y) in enumerate(product(H[3*part:3*part+3],H)):
                v=[names[i]for i in ten[x]+ten[y]]
                row=[i+1 for i in ten[x]+ten[y]]
                for k,(op,s,t) in enumerate(defs):
                    name=f'u{j}n{k}'
                    L.append(f'{name} = {op}({v[s]},{v[t]})')
                    a,b=row[s],row[t]
                    row.append(a^b if op=='other' or a!=b and a and b else b)
                    expected[name]=row[-1];v.append(name)
                for i,k in enumerate(outputs):
                    value=ten[turn(x,y)][i]
                    assert row[k]==value+1
                    same.append(compare(v[k],names[value]))
                    active.append(compare(v[k],names[(value+1)%3]))
            L+=[read('same',same),force('same',len(same),0),read('active',active),force('active',len(active),1)]
            ans=verify(native.save(title,L))['values']
            assert all(ans[t]['answers']==[e>>1,e&1] for t,e in expected.items())
    Path('evidence/combine.json').write_text(json.dumps(dict(nodes=defs,out=outputs,native=native.cert),sort_keys=True,indent=1)+'\n')
    print('joint native combiner 10 turns and 4 sums, 729 pairs, 10206 audited nodes, 18 inversions')
if __name__=='__main__':reuse()
