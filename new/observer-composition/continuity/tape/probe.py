"""Native control for omissions invisible to every exposed Report 42 cut."""
from census import *
import os,sys,hashlib
sys.path.insert(0,'../../witness/peer')
from native import run
loc=[1223+10*i for i in range(6)]
pair=[(0,5),(1,4),(2,3)]
def probe(x):
    mapped=[e^(e*xy(e,x))for e in E]
    return [xy(mapped[i],mapped[j])for i,j in pair]
def check(f):
    code={lin(f,m)for m in range(64)}
    assert len(code)==64 and [x for x in code if all(probe(x))]==[0]
    # Verify the full source statement for every phase and every deletion mask.
    s=oracle(f)
    for i in range(1,loc[-1]+2):
        if i in loc:
            assert ops[i]==['T',533+loc.index(i),R[loc.index(i)]]
            assert ops[i+1]==['X',533+loc.index(i),518]
            assert s[ops[i][1]]==add(s[518],const(f[loc.index(i)]))
            assert ops[end+1-i]==ops[i]
        step(s,i)
    assert all(s[533+j]==const(0)for j in range(6))
    assert all(s[k]==const(z) for k,z in zip(a['taps']['axes'][1],E))
    assert all(all(d not in op[1:] for d in range(533,539)) for op in ops[loc[-1]+2:P+1])
    for mask in range(64):
        h=s.copy()
        for j in range(6):
            if mask>>j&1:h[533+j]=const(f[j])
        for i in range(loc[-1]+2,P+1):step(h,i)
        assert payload(h)==expected(f)
def make_probe():
    src=[];seq=[];names=['nilp']*10
    extra=[f'v{i+1}'for i in loc]+a['observe']['axes']+['v43','targetp']
    def name(i):return names[i] if i>=0 else extra[-1-i]
    def apply(o):
        seq.append(o)
        k,d,u,*r=o;x=name(u);y=name(d);w=str(len(seq))
        z='p'+w
        if k=='C':
            v,t=map(name,r)
            src.extend([f'h{w} = compare([{x}],[{v}])',f'j{w} = read([nilp,{t}],h{w})',f'{z} = other(j{w},{y})'])
        elif k=='T':
            src.extend([f'g{w} = braid({x},{y})',f'{z} = read(g{w},0)'])
        else:src.append(f'{z} = other({x},{y})')
        names[d]=z
    for j in range(6):apply(('X',0,-j-1))
    for i in range(1,7):
        for k,s in [('X',0),('T',-i-6),('X',0),('X',-i-6)]:apply((k,i,s))
    for k,(i,j) in enumerate(pair):apply(('C',k+7,i+1,j+1,-13))
    assert len(seq)==33
    src.extend(['case pivots = ['+','.join(names[7:])+']','read passpr = compare(targetp,pivots)'])
    for op in seq[::-1]:apply(op)
    assert seq==seq[::-1]
    return src,names
def issue(f,mask,save):
    body,prev,lines,cuts=validate(f)
    missing=[pc for j,i in enumerate(loc)if mask>>j&1 for pc in (i,end+1-i)]
    remove=set(sum((lines[i]for i in missing),[]))
    body=[row for row in body if row not in remove]
    assert all(len(lines[i])==2 for i in missing)
    src,restore=make_probe()
    at=body.index(lines[loc[-1]+1][-1])+1
    body[at:at]=src
    markers=restore+sum(cuts.values(),[])
    body.append('case checks = ['+','.join(markers)+']')
    boot=[0]+port(f,1554)+[0]*(a['width']-a['boot'])
    s=boot.copy();trail=[0]*len(restore);expected={}
    for pc in range(1,n+1):
        if pc not in missing:
            k,d,u,*r=ops[pc];t=s[u]
            if k=='T':t*=xy(t,s[d])
            elif k=='C':t=xy(t,s[r[0]])*s[r[1]]
            s[d]^=t
        if pc in cuts:
            label,idx=a['views'][str(pc)]
            expected[label]=[xy(7,s[i]) for i in idx]
            trail+=s.copy()
            if pc==end:assert not any(s[a['base']:])
    assert s==boot and expected['sealed']==[1,0,1,int(f==U),0,1,0,1]
    expected['passbit']=[1]
    expected['passpr']=probe(lin(f,mask))
    assert all(expected['passpr'])==(mask==0)
    for j in [1,2,*range(4,13)]:
        body.append(f'read test{j} = compare('+a['names'][j-1]+',checks)')
        expected[f'test{j}']=[xy(boot[j],z) for z in trail]
    body.extend(['read nulls = [0]','refute force(nulls,0,passbit,0)',
                 ('refute'if mask else 'prove')+' force([0,0,0],0,other(passpr,[1,1,1]),0)'])
    raw='\n'.join(body)+'\n'
    for i in missing:
        raw=re.sub(rf'\bv{i}\b',prev[i],raw)
    assert all(not re.search(rf'\b[vt]{i}\b',raw) for i in missing)
    raw=raw.encode()
    digest=hashlib.sha256(raw).hexdigest()
    assert run(os.environ['B'],raw,expected)==2
    path=Path('EU'[int(f==U)]+str(mask)+'.obl.xz')
    if save:path.write_bytes(lzma.compress(raw,preset=1))
    assert lzma.decompress(path.read_bytes())==raw
    return dict(sha256=digest,removed=missing,sealed=expected['sealed'],panel=expected['passpr'],slots=len(trail))
if __name__=='__main__':
    d={}
    for f in [E,U]:
        check(f)
        for m in (0,1,63):
            d['EU'[int(f==U)]+str(m)]=issue(f,m,'--record' in sys.argv)
    Path('native.json').write_text(json.dumps(d,sort_keys=True,separators=(',',':'))+'\n')
    print('Eight-wire outputs and full three-cut state checks passed. Six native controls, twelve judgments and their reversals.')
