"""Reconcile the pinned statement-level replay with historical Rust semantics."""
import json, re, sys
from ast import literal_eval
from hashlib import sha256, sha1
from pathlib import Path
from subprocess import check_output
from tempfile import TemporaryDirectory
from bank import here, V, B, q, actors, axes, profile
assert __debug__
root=here/'cases'

def run(exe):
    inputs={}
    for row in (root/'sources.txt').read_text().splitlines():
        sha,path=row.split()
        name=Path(path).name
        data=(root/name).read_bytes()
        assert sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==sha
        inputs[name]=data.decode()
    manifest={}
    def call(name,program):
        with TemporaryDirectory() as work:
            path=Path(work)/(name+'.obl')
            path.write_text(program)
            packet=json.loads(check_output([exe,'run',path]))
        p=packet['payload']
        assert sha256(json.dumps(p,sort_keys=True,ensure_ascii=False,separators=(',',':')).encode()).hexdigest()==packet['sha256']
        r=p['result']
        h=sha256(program.encode()).hexdigest()
        assert p['input']['source_sha256']==h
        assert all(x['satisfied'] for x in r['judgments']) and r['all_satisfied']
        manifest[name]=[h,len(r['judgments'])]
        return r['values']

    for f in ['MovingAtlas','PortConcordance']:
        call(f,inputs[f+'.obl'])
    # One model per Rust compilation unit.
    _,witness,pair,words,bank=re.split('(?m)(?=^model )',inputs['Concordance.obl'])
    w=call('Witness',witness)
    X=[sum((1<<i)*w[f'r{i}'][j] for i in range(8)) for j in range(10)]
    pair=pair.replace('derive(lp,lq)','derive([lp],lq)').replace('perp(lp)','perp([lp])')
    call('Pair',pair)
    def fold(m):
        head,*rest=m[1].split(',')
        for x in rest: head=f'enact({head},{x})'
        return head
    words=re.sub(r'enact\((g\d+(?:,g\d+)+)\)',fold,words)
    words=re.sub(r'enact\((w\d+),(w\d+),(enact\(.*?\)),(enact\(.*?\))\)',
                 r'enact(enact(\1,\2),enact(\3,\4))',words)
    literal=call('Words',words)
    native=call('Bank',bank)
    def code(x):
        return sum(((x&t).bit_count()%2)<<j for j,t in enumerate(X))
    # Rebuild the bank and split from these case outputs.
    for x in V:
        v=native[f'p{x}']
        assert (1<<v['id'] if v['kind']=='port' else v['coord'])==x
        assert code(x).bit_count()%2==0
        assert literal[f'sq{x}']==[q(x)]==[code(x).bit_count()//2%2]
        for y in V:assert (code(x)&code(y)).bit_count()%2==B(x,y)
    dual=[u for u in range(1024) if all((code(x)&u).bit_count()%2==0 for x in axes)]
    assert dual==[0,481,542,1023]
    blocks=[[profile(t) for j,t in enumerate(X) if u>>j&1] for u in dual[1:3]]
    assert all(profile(profile(t))==t for t in X)
    live=set(axes)
    while True:
        fresh={x^y for x in live for y in live if (code(x)&code(y)).bit_count()%2}
        if fresh<=live:break
        live|=fresh
    assert sorted(live)==actors
    for name in ('StaticEntire','StaticCharged','StaticSingular'):
        src=inputs[name+'.obl'].splitlines()
        length=int(src[0].split()[4])
        # A truth mask is limited to 64 rows. Partition, evaluate every
        # original product pointwise, and test each block parity natively.
        parity=[[] for _ in V]
        tests=[line for line in src if line.startswith(('prove','refute'))]
        assert len(tests)==256
        for start in range(0,length,64):
            size=min(64,length-start)
            out=[f'model Part {{ case {size} }}',f'read all_indices = {list(range(size))}']
            vals={}
            for line in src[2:]:
                if line.startswith('read'):
                    _,label,_,expr=line.split()
                    if expr.startswith('['):
                        vals[label]=literal_eval(expr)[start:start+size]
                        out.append(f'read {label} = {vals[label]}')
                    else:
                        a,b=re.fullmatch('change[(](m[0-9]+),(m[0-9]+)[)]',expr).groups()
                        vals[label]=[x*y for x,y in zip(vals[a],vals[b],strict=True)]
                        out.append(line)
                else:
                    g=int(re.search(r'\[m(\d+)\]',line)[1])
                    bit=sum(vals[f'm{g}'])%2
                    parity[g].append(bit)
                    out.append(('refute' if bit else 'prove')+line[line.index(' '):])
            actual=call(f'{name}{start}','\n'.join(out)+'\n')
            assert all(actual[k]==v for k,v in vals.items())
        if len(parity[0])%2:
            for bits in parity: bits.append(0)  # cancel includes the constant column
        join=[f'model Joined {{ case {len(parity[0])} }}',
              f'read all_indices = {list(range(len(parity[0])))}']
        join.extend(f'read m{g} = {parity[g]}' for g in V)
        call(name,'\n'.join(join+tests)+'\n')
    direct=sum(v[1] for k,v in manifest.items() if not k.startswith('Static'))
    assert direct==3919 and direct+3*256==4687
    print('Rust direct or regrouped',direct,'parity-composed',3*256,'total 4687')
    print('case outputs',X,blocks,'manifest',sha256(json.dumps(manifest,sort_keys=True).encode()).hexdigest())
    return blocks

if __name__=='__main__':run(sys.argv[1])
