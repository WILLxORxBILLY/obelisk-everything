"""Obelisk-Aperture-1. Generate and verify the inputs, pure step and omission experiments."""
import hashlib,json,os,subprocess,sys,tempfile
from pathlib import Path
from itertools import combinations
from twins import C,T,b,L,add,q,dot,act,hits,V
from omit import laws,audit,reciprocal
def save(path,t):
    if '--write' in sys.argv:Path(path).write_text(t)
    assert Path(path).read_text()==t
def call(t):
    with tempfile.TemporaryDirectory() as d:
        p=Path(d)/'Aperture.obl';p.write_text(t)
        r=subprocess.run([os.environ['B'],'run',str(p)],capture_output=True,text=True)
    if r.returncode:raise ValueError((r.returncode,r.stderr[:380],r.stdout[:350]))
    z=json.loads(r.stdout)['payload']
    assert z['input']['source_sha256']==hashlib.sha256(t.encode()).hexdigest()
    return z['result']['values']
def vec(ls):return '['+','.join(map(str,ls))+']'
def txt(ls):return '\n'.join(ls)+'\n'
def comb(terms):
    t=list(terms)
    if not t:return 'zero'
    if len(t)==1:return t[0]
    m=len(t)//2
    return 'other('+comb(t[:m])+','+comb(t[m:])+')'
def pair(x,y):return comb(side+str(i) for side,v in [('a',x),('d',y)] for i,z in enumerate(C) if v&z)
def model():
    axes=[(t,i) for t in 'ad' for i in C]
    return ['model Paired {',' port '+vec(t+str(i) for t in 'ad' for i in range(8)),
      ' compare = '+vec(vec(int(t==u)*b(i,j) for u,j in axes) for t,i in axes),'}','zero = other(a0,a0)']
def panel(z,name,items):
    z.append('case '+name+' = '+vec(items))
    for side in 'ad':
        for i,c in enumerate(C):
            z.append('read '+name+side+str(i)+' = compare('+ (pair(L[c],0) if side=='a' else pair(0,L[c]))+','+name+')')
def extract(values,name):
    def bank(side):
        return [sum(v<<i for i,v in enumerate(word)) for word in
             zip(*(values[name+side+str(i)] for i in range(8)),strict=True)]
    return list(zip(bank('a'),bank('d'),strict=True))
def omissions():
    z=model()
    for name,W in laws().items():
        for j,(a,d) in enumerate(W):z.append(name+str(j)+' = '+pair(a,d))
        for omit in range(9):
            cols=[]
            for i in range(8):
                f='a'+str(i)
                for j in range(8):
                    if j!=omit:f='turn('+name+str(j)+','+f+')'
                cols.append(f)
            panel(z,name+'skip'+str(omit),cols)
    t=txt(z);save('Omit.obl',t);results=call(t)
    payload={}
    for name,W in laws().items():
        P,O,bad=audit(W)
        mats=[]
        for j in range(9):
            M=extract(results,name+'skip'+str(j))
            assert tuple(y for x,y in M)==(P if j==8 else O[j])
            mats.append(M)
        assert [j for j in range(9) if not reciprocal([y for x,y in mats[j]])]==bad
        payload[name]=dict(actors=W,full=mats[8],omissions=mats[:8],failed=bad)
        print(name,'| nine native paired matrices | failed omissions',bad)
    return payload
def body(F):
    z=[]
    def emit(f):
        name='t'+str(len(z));z.append(name+' = '+f);return name
    def project(t,u):return emit('other(turn('+t+','+u+'),'+u+')')
    def xor(t,u):return emit('other('+t+','+u+')')
    # w_i = (v_i,v_i), z_i = (L v_i,0). B(w_i,z_j) = [i=j].
    W=[emit(pair(v,v)) for v in F]
    Dual=[L[v] for v in F]
    D=[emit(pair(u,0)) for u in Dual]
    ready=[project(project(w,'live'),project(d,'live')) for w,d in zip(W,D)]
    def neighbours(i):return [j for j in range(8) if b(F[i],F[j])]
    # Convert m_j w_j to m_j z_i via z_j across a contact.
    # On these frames B(z_i,z_j)=B(v_i,v_j), and B(z_j,w_j)=1.
    def remote(i,j,z):
        assert b(Dual[i],Dual[j])==1
        return project(D[i],project(D[j],z))
    hubs=[]
    for i,r in enumerate(ready):
        few=r
        ns=[remote(i,j,ready[j]) for j in neighbours(i)]
        for a,b0 in combinations(ns,2):
            few=xor(few,project(project(few,a),b0))
        hubs.append(xor(r,few))
    gates=[]
    for i,r in enumerate(ready):
        take=xor(r,hubs[i])
        for j in neighbours(i):
            take=xor(take,project(take,remote(i,j,hubs[j])))
        gates.append(xor(take,hubs[i]))
    result='live'
    for g in gates:result=emit('turn('+g+','+result+')')
    panel(z,'decision',ready+hubs+gates+[result])
    return txt(z)
def wanted(F,p,s):
    R=[v for v in F if b(v,p^s) and b(L[v],p)]
    U=[v for v in R if sum(b(v,w) for w in R)>=2]
    G=[v for v in R if v in U or all(not b(v,w) for w in U)]
    return R,U,G
def trajectory(F,x,bodytext):
    p,s=x,0;log=[]
    for _ in range(10):
        t=txt(model()+['live = '+pair(p,s)])+bodytext
        if x==23 and s==0:save(('Cube' if F==C else 'Dense')+'.obl',t)
        result=extract(call(t),'decision')
        R,U,G=wanted(F,p,s)
        assert result[:-1]==[(v,v) if v in A else (0,0) for A in (R,U,G) for v in F]
        a,d=result[-1]
        assert (a,d)==(p^add(G),s^add(G))
        log.append(dict(before=[p,s],ready=R,hubs=U,commits=G,after=[a,d]))
        if not G:break
        p,s=a,d
    assert (p,s)==(0,x) and not log[-1]['commits']
    return log
chart=(17,35,39,25,137,78,76,136)
def blueprint():
    def bb(x,y):return dot(x&15,y>>4)^dot(y&15,x>>4)
    def mul(k,t):
        u=0
        while t:
            if t&1:u^=k
            k=(k<<1)^(67 if k&32 else 0);t>>=1
        return u
    assert all(bb(act(chart,x),act(chart,y))==b(x,y) for x in V for y in C)
    assert all(dot(act(chart,x)&15,act(chart,x)>>4)==q(x) for x in V)
    def code(v):
        Y=act(chart,v)>>4
        return [Y+16*mul(i,Y) for i in range(1,64)]
    assert len({y+16*mul(i,y) for i in range(1,64) for y in range(1,16)})==945
    return dict(chart=chart,installedCodes={v:code(v) for v in sorted(set(C+T))})
def main():
    packet={'format':'Obelisk-Aperture-1','source':'1de3bbdb966de3ddeae707baa2409192584df6bf',
            'matrices':omissions(),'blueprint':blueprint(),'runs':{}}
    for F in C,T:
        name='cube' if F==C else 'dense';bodytext=body(F)
        print(name,'unchanged step',hashlib.sha256(bodytext.encode()).hexdigest(),'turns',bodytext.count('turn('))
        rows={}
        for x in (23,255,113,0):
            log=trajectory(F,x,bodytext);rows[x]=log
            print(x,[r['commits'] for r in log],log[-1]['after'])
        packet['runs'][name]=dict(frame=F,launches=rows)
    save('joint.json',json.dumps(packet,separators=(',',':'))+'\n')
    print('Blueprint isometry verified on all profiles | 945 nonzero calibrated (slot, high nibble) pairs')
if __name__=='__main__':main()
