"""The archived interpreter evaluates every direct pair and a lifted 24-wheel trace."""
import json,subprocess,tempfile
from pathlib import Path
from native import bil,grade
from machine import encode,decode,wiring
def execute(file,src):
    file.write_text('\n'.join(src)+'\n')
    proc=subprocess.run(['obelisk-lang','run',str(file)],capture_output=True,text=True)
    assert proc.returncode==0,proc.stderr[:500]
    result=json.loads(proc.stdout)['payload']['result']
    assert result['all_satisfied']
    return result
def pairs(base):
    names=[None]*256
    base=base[:]
    for i in range(8):names[1<<i]='p'+str(i)
    for i in range(256):
        if names[i]:continue
        u=i&-i if i else 1
        names[i]='g'+str(i)
        base.append(f'g{i} = other({names[u]},{names[i^u]})')
    hits=0
    with tempfile.TemporaryDirectory(dir='.') as tmp:
        for offset in range(0,256,16):
            lines=base[:];expected={}
            for x in range(offset,offset+16):
                for y in range(256):
                    n='t'+str(x*256+y)
                    lines.append(f'{n} = turn({names[x]},{names[y]})')
                    d=bil(x,y)
                    hits+=d;expected[n]=y^(x*d)
            lines+=['read a = [1]','prove force(a,1,a,1)']
            r=execute(Path(tmp)/'Pairs.obl',lines)
            for k,v in expected.items():assert r['values'][k]['coord']==v
    return hits
def trace(base,pair=False):
    from pivot import layout
    src=base+['read unit = [1]']
    expected={}
    def op(what,u,v):
        x,y=grades[u],grades[v]
        n='v'+str(len(expected))
        z=x^y if what=='other' else y^x*bil(x,y) if what=='turn' else bil(x,y)
        if what=='compare':u,v='['+u+']','['+v+']'
        src.append(f'{n} = {what}({u},{v})')
        grades[n]=expected[n]=z
        return n
    def project(u,p):return op('other',u,op('turn',p,u))
    def lift(x,y,z):
        # x,y,z live on the p0 line. Move the right input to the p1 line.
        q=project(y,'p1')
        m=project(x,q)
        return op('other',z,project(m,'p0'))
    grades={'p0':1,'p1':2}
    zero=op('other','p0','p0')
    labels=[zero,'p0']
    pins=list(wiring())
    cases=[(1,2,8),(1,2,1),(0,0,0),(255,254,255),(65,2,1),(1,1,0),(255,255,255),(44,11,87)]
    claims=0
    if pair:cases=cases[:2]+[(0,0,0),(255,254,255)]
    for seed in cases:
        g=seed
        wheels=[labels[encode[x]>>i&1] for x in g for i in range(8)]
        for j in range(3):
            if pair:
                for k in range(9):
                    after=wheels.copy()
                    for slots,guard,t in layout():
                        if k not in slots:continue
                        terms=[op('other',wheels[j*8+c],'p0') if c<8 else wheels[j*8+c-8] for c in guard[:-1]]
                        m=terms[0]
                        for e in terms[1:]:m=lift(m,e,zero)
                        addr=8*((j+1)%3)
                        n=addr+t
                        # Alternative candidate pins are mutually exclusive. Their outputs XOR.
                        after[n]=lift(m,wheels[addr+guard[-1]-16],after[n])
                    wheels=after
            else:
                for k in range(18*j,18*j+18):
                    for a,b,t,r,s in pins:
                        if k in (r,s):wheels[t]=lift(wheels[a],wheels[b],wheels[t])
            g=grade(g,(j,(j+1)%3))
            for i,n in enumerate(wheels):
                z=encode[g[i//8]]>>(i%8)&1
                assert grades[n]==z
                ans=op('compare',n,'p1')
                src.extend([f'read q{claims} = [{ans}]',f'prove force(unit,1,q{claims},{z})'])
                claims+=1
    src.append('refute force(unit,1,q0,0)')
    r=execute(Path('Local.obl' if pair else 'Contacts.obl'),src)
    for k,v in expected.items():
        value=r['values'][k]
        assert (value if type(value)==int else value['coord'])==v
    assert len(r['judgments'])==claims+1
    return dict(seeds=cases,lifted_contacts=(3*sum(len(a) for a,b,c in layout()) if pair else 96)*len(cases),judgments=claims+1,intermediates=len(expected))
if __name__=='__main__':
    head=Path('Lift.obl').read_text().splitlines()[:4]
    print(json.dumps(dict(**trace(head),pair_only=trace(head,True),direct_pairs=65536,direct_hits=pairs(head)),indent=1))
