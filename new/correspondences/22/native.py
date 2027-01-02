import sys,pathlib,subprocess,json,os,hashlib,tempfile
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from control import *
# Name results by their intended mask, audit all preparations below.
PRE=[(3,1,2),(5,1,4),(48,16,32),(10,2,8),(58,10,48),(192,64,128),(197,5,192),(160,32,128),(x:=act(E,8,192),8,192),(104,160,x),(12,4,8),(80,16,64),(172,12,160),(252,80,172)]
def code(g):
    lines=['model Boundary { port [p0,p1,p2,p3,p4,p5,p6,p7] compare = '+str(list(g))+' }']
    names={1<<i:'p'+str(i)for i in range(8)}
    for t,a,x in PRE:
        assert t not in names and act(g,a,x)==t,(g[0],t,a,x,act(g,a,x))
        names[t]='r'+str(t)
        lines.append(f'{names[t]} = turn({names[a]},{names[x]})')
    def audit(name,terms,V):
        lines.append('case '+name+' = ['+','.join(terms)+']')
        lines.append('read '+name+'zero = '+str([0]*len(V)))
        for i in range(8):
            k=name+'c'+str(i)
            lines.extend([f'read {k} = '+str([b(g,1<<i,x)for x in V]),
                          f'read {k}e = other(compare(p{i},{name}),{k})',
                          f'prove force({name}zero,0,{k}e,0)'])
    audit('prep',[names[i]for i in names],list(names))
    lines+=['case chart = [r104,r104,p6,p6]','read pivot = compare(p6,chart)',
            'read flat = [0,0,0,0]','refute covers([flat],pivot)','prove force(flat,0,pivot,"free")',
            'prove force(flat,1,pivot,"infeasible")','prove force(pivot,1,pivot,1)','prove force(pivot,0,pivot,0)']
    # Replace the silent 104 comparison in E by one guaranteed hot actor for this test.
    lines[lines.index('case chart = [r104,r104,p6,p6]')]='case chart = [r104,r5,p6,p6]'
    D,H=bfs(S,True)
    for z,(u,a)in H.items():lines.append(f'v{z} = turn({names[a]},'+(f'v{u}' if u!=1285 else 'r5')+')')
    audit('allpairs',[f'v{z}'if z!=1285 else 'r5' for z in D],[z>>8 if g==E else z&255 for z in D])
    return ('\n'.join(lines)+'\n').encode()
def signed(g):
    def pulse(a,x,inverse=False):
        if not b(g,a&255,x&255):return x
        eta=sum(parity(x&((row&((1<<i)-1))|(1<<i)))for i,row in enumerate(g)if a>>i&1)
        return a^x^(((eta+inverse)&1)<<8)
    R={1<<i:1<<i for i in range(8)}
    for t,a,x in PRE:
        R[t]=pulse(R[a],R[x]);assert R[t]&255==t
    return R,pulse
def signed_check():
    (A0,f),(A1,r)=map(signed,[E,U])
    z=A0[5],A1[5];P={z:[]};Q=[z]
    for v in Q:
        for a in S:
            k=f(A0[a],v[0]),r(A1[a],v[1])
            assert (f(A0[a],k[0],True),r(A1[a],k[1],True))==v
            if k not in P:P[k]=P[v]+[a];Q.append(k)
    print('signed actors',[(a,A0[a],A1[a])for a in S])
    print('joint signed',len(P),sorted(Counter(map(len,P.values())).items()))
    assert len(P)==126**2
    return P
def run(code,neg):
    if neg:code=code.replace(b'refute covers',b'prove covers')
    with tempfile.TemporaryDirectory()as t:
        p=pathlib.Path(t)/'Boundary.obl';p.write_bytes(code)
        r=subprocess.run([os.environ['OBELISK'],'run',str(p)],capture_output=True)
        assert r.stdout,r.stderr[:300]
        result=json.loads(r.stdout)['payload']
        assert result['input']['source_sha256']==hashlib.sha256(code).hexdigest()
        rows=result['result']['judgments']
        bad=[i for i,a in enumerate(rows)if not a['satisfied']]
        assert bad==([8]if neg else [])and r.returncode==2*neg,(r.returncode,bad)
        print('Rust exit',r.returncode,len(rows),'judgments. Failed',bad)
if __name__=='__main__':
    print('preparation',PRE)
    for bank,g in [('E',E),('U',U)]:
        data=code(g);p=pathlib.Path(bank+'.obl')
        if '--write'in sys.argv:p.write_bytes(data)
        assert p.read_bytes()==data
        if '--run'in sys.argv:
            for n in [False,True]:run(data,n)
    signed_check()
