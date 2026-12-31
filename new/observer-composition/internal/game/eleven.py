"""Fixed clocked acquisition net for the eleven-call policy. Run from this directory."""
from pathlib import Path
import sys,json,hashlib,os,tempfile,subprocess,struct
from collections import Counter
from itertools import combinations
here=Path(__file__).resolve().parent
sys.path[:0]=[str(here.parent),str(here.parent/'code')]
from route.switch import route,read,normalize
from pair import code
policy=json.loads((here/'policy.json').read_text())
traces=json.loads((here/'traces.json').read_text())
Z=sorted({a for a,b,*_ in policy if b==0})
assert Z==[1,2,4,8,10,12]
ref=256
def tag(z):return 512<<Z.index(z)
def query(a,b):
    if not a:return 0,0
    return (a<<4,b<<4) if b else (ref,tag(a))
def net():
    ops=[];work=[];bill=Counter();ranges=[]
    init=[1,2,3,5,8];L,R=5,6
    def blank():init.append(1);return len(init)-1
    blank();blank()
    hooks={}
    for a,b,*_ in policy+[[0,0]]:
        u,v=query(a,b)
        for z in [u|9,v|1,(u^v)|1]:
            if z not in hooks:hooks[z]=len(init);init.append(z)
    def issue(k,o):ops.extend(o);bill[k]+=len(o)
    def branch(o):issue('branch',o);work.extend(o)
    def word(t,x,y,w):
        A={'x':x,'y':y,'3':2,'5':3,'8':4}
        return [(A[c],t) for c in w]
    def toggle(t,x):return word(t,x,None,'x358x5x5x853x3')
    root=blank()
    branch([(2,root)])
    msgs=[];stages=[]
    current=[(0,root,'')]
    for i in range(11):
        start=len(ops)
        # Selectors are disjoint even when the hooked profile is common.
        U={};V={};Zout={};slots={};children=[];post={}
        rec=[blank() for _ in range(9)];msgs.append(rec)
        for j,(pc,s,path) in enumerate(current):
            a,b,lo,hi=policy[pc] if pc>=0 else (0,0,-1,-2)
            u,v=query(a,b)
            for r in range(8):
                if (a+16*b)>>r&1:issue('labels',toggle(rec[r],s))
            U[j]=hooks[u|9];V[j]=hooks[v|1];slots[j]=s
        X=route(slots,U,L,0);Y=route(slots,V,R,0)
        issue('route',X+Y)
        test=len(ops)
        issue('contact',[(L,R)])
        issue('read',read(L,R,rec[-1],0,1,False)[1:]+normalize(R,rec[-1],1,2,3,4))
        for pc,s,path in current:
            a,b,lo,hi=policy[pc] if pc>=0 else (0,0,-1,-2)
            u,v=query(a,b)
            if lo!=-2 and hi!=-2:
                h=blank();l=blank()
                branch(word(h,s,rec[-1],'3x5y585x5y385'))
                branch(toggle(l,s)+toggle(l,h))
            else:l=h=s
            for j,t,p in [(0,l,lo),(1,h,hi)]:
                if p==-2:continue
                k=len(children);children.append((p,t,path+str(j)))
                Zout[k]=hooks[(v^(u*j))|1];post[k]=t
        issue('unroute',route(post,Zout,R,0)[::-1]+X[::-1])
        stages.append([len(current),len(children),start,test,len(ops)])
        current=children
    assert len(current)==280 and all(p==-1 for p,*_ in current)
    # Terminal layout only determined by the transcript of the known decision tree.
    table={''.join(str(s[3]) for s in t).ljust(11,'0'):code(4,h,q) for h,q,t in traces}
    out=[blank() for _ in range(9)]
    for pc,s,path in current:
        for j,t in enumerate(out):
            if table[path]>>j&1:issue('install',toggle(t,s))
    issue('clear',work[::-1])
    return init,ops,msgs,out,dict(hooks=hooks,bill=bill,slots=len(init),turns=len(ops),stages=stages)
basis=[1,3,5,8]+[1<<j for j in range(4,22)]
def gram(h,q):
    G=[0]*22
    def connect(i,j):G[i]|=1<<j;G[j]|=1<<i
    for i in [0,2]:connect(i,i+1)
    for i in range(7):connect(8+i,15+i)
    for k,(a,b) in enumerate(combinations(range(4),2)):
        if h>>k&1:connect(4+a,4+b)
    for k,z in enumerate(Z):
        s=(z&q).bit_count()
        for i,(a,b) in enumerate(combinations(range(4),2)):
            s+=(h>>i)&(z>>a)&(z>>b)&1
        if s%2:connect(8,9+k)
    return G
def goal(init,msgs,out,h,q,t):
    r=init.copy()
    def write(K,x):
        for j,k in enumerate(K):r[k]+=x>>j&1
    for a,(_,u,v,b) in zip(msgs,t):write(a,u+(v<<4)+(b<<8))
    write(out,code(4,h,q))
    return r
def native(z,h,q,t,path=None):
    init,ops,msgs,out,d=z
    G=gram(h,q)
    def test(a,b):
        return sum((G[i]&b).bit_count() for i in range(22) if a>>i&1)%2
    g=[[test(a,b) for b in basis] for a in basis]
    body=['model Joint {',' port ['+','.join('p'+str(x) for x in basis)+']',' compare = '+json.dumps(g,separators=(',',':')),'}','p2 = turn(p3,p1)']
    def value(x):
        if x in basis or x==2:return 'p'+str(x)
        y=x&-x
        return 'other('+value(y)+','+value(x-y)+')'
    reg=[]
    for i,x in enumerate(init):
        if i not in d['hooks'].values():reg.append(value(x))
        else:reg.append('h'+str(i));body.append(reg[-1]+' = '+value(x))
    setup=sum(x.count('other(') for x in body)
    for i,(a,b) in enumerate(ops):
        ref='v'+str(i)
        body.append(ref+' = turn('+reg[a]+','+reg[b]+')')
        reg[b]=ref
    idx=[i for i,x in enumerate(init) if x==1 and i not in d['hooks'].values()]
    body.append('case final = ['+','.join(reg[i] for i in idx)+']')
    for u in basis:body.append(f'read r{u} = compare(p{u},final)')
    data=('\n'.join(body)+'\n').encode()
    if path:Path(path).write_bytes(data);return
    with tempfile.TemporaryDirectory() as td:
        f=Path(td)/'Positive.obl';f.write_bytes(data)
        p=json.loads(subprocess.check_output([os.environ['B'],'run',str(f)]))['payload']
        v=p['result']['values'];sha=hashlib.sha256(data).hexdigest()
        assert p['input']['source_sha256']==sha
        r=goal(init,msgs,out,h,q,t)
        for u in basis:assert v['r'+str(u)]==[test(u,r[i]) for i in idx]
    return dict(h=h,q=q,sha=sha,setupOther=setup,signatures=len(idx)*22)
def check(z):
    init,ops,msgs,out,d=z
    # Bitsets of possible actual recipient values at each fixed instant.
    W=[0]*len(ops);minimum=10**9;maximum=0
    for h,q,t in traces:
        G=gram(h,q)
        # All live actors fit in the first 15 coordinates.
        TAB=[0]
        for i in range(15):TAB.extend([x^G[i] for x in TAB])
        r=init.copy();hits=0
        for j,(a,b) in enumerate(ops):
            v=r[b]
            if (TAB[r[a]]&v).bit_count()&1:
                v^=r[a];r[b]=v;hits+=1
            W[j]|=1<<v
        assert r==goal(init,msgs,out,h,q,t)
        minimum=min(minimum,hits);maximum=max(maximum,hits)
    d['peak']=max(x.bit_count() for x in W)
    d['effective']=[minimum,maximum]
    d['native']=[native(z,*next(r for r in traces if r[:2]==[h,q])) for h,q in [(33,0),(12,1)]]
    d['opsHash']=hashlib.sha256(b''.join(struct.pack('<HH',*o) for o in ops)).hexdigest()
    print('Interleaved positive',d['slots'],d['turns'],d['peak'],d['effective'],d['native'])
    (here/'eleven.json').write_text(json.dumps(d,indent=2)+'\n')
if __name__=='__main__':
    z=net()
    if len(sys.argv)>1:native(z,*next(r for r in traces if r[:2]==[33,0]),sys.argv[1])
    else:check(z)
