"""Compile the signed reductions on the real .obl interpreter. No coherent hardware."""
from pathlib import Path
from itertools import combinations
import hashlib,json,subprocess,sys,tempfile
sys.path.insert(0,str(Path(__file__).resolve().parent))
from hexagon import *
def carrier():
    L=['model Nappe { port [a,b,c,d] compare = [[0,1,1,1],[1,0,1,1],[1,1,0,1],[1,1,1,0]] }']
    for j,w in enumerate(['XI','YI','ZX','ZY']):L.append(f'g{j} = word("{w}")')
    L+=['neg = word("-II")','ident = word("II")','ix = enact(neg,g2,g3)','jy = enact(neg,g1,g3)',
        'kz = enact(ix,jy)','vol = word(g0,g1,g2,g3)','omega = other(other(a,b),other(c,d))']
    for i in G:
        L.append('q%d = enact(%s,%s,%s)'%(i,'vol' if i&8 else 'ident','neg' if i&4 else 'ident',['ident','ix','jy','kz'][i%4]))
        L.append(f'r{i} = enact(q{i},"inv")')
        for j in range(4):
            L.append(f'c{i}n{j} = enact(enact(enact(q{i},g{j},r{i}),g{j}),"sign")')
    for i,j in product(G,repeat=2):
        L.append(f'h{i}n{j} = enact(q{i},q{j})')
    L+=['read profile = ['+','.join('compare(omega,'+x+')' for x in 'abcd')+']',
        'read detect = ['+','.join(f'c{i}n{j}' for i in G for j in range(4))+']']
    return '\n'.join(L)+'\n'
def detector(t,seed):
    rng=Random(seed)
    f=table(t,2,{k:rng.randrange(2) for k in product(G,repeat=2)})
    L=['model Detector { port [x,z] compare = [[0,1],[1,0]] }','axis = other(x,z)',
       'xt = turn(axis,z)','zt = turn(axis,xt)','basis = word("Z")','split = enact(basis,"dual")',
       'read axes = [compare(xt,z),compare(xt,x),compare(zt,z),compare(zt,x)]']
    for j in range(4):
        w='split'
        factors=[]
        for k,(a,b) in enumerate(zip(loop(j),loop(j)[1:])):
            if a[0]!=b[0]:continue
            for n,d in enumerate((a,b)):
                h=f't{j}step{k}p{n}'
                L.append(h+' = word("'+('Z' if f[d] else 'I')+'")')
                L.append(h+'s = enact(enact('+h+',split,'+h+'),"sign")')
                factors.append(h+'s')
                L.append(h+'w = enact('+h+','+w+','+h+')')
                w=h+'w'
        L.append(f'm{j} = enact({w},"dual")')
        L.append(f'b{j} = enact(m{j},"sign")')
        L.append(f'check{j} = other(b{j},'+('other('*5)+factors[0]+''.join(','+v+')' for v in factors[1:])+')')
        L.append(f'undo{j} = enact(m{j},"dual")')
        w=f'undo{j}'
        for k in [0,2,4]:
            for n in [0,1]:
                h=f't{j}step{k}p{n}'
                L.append(h+'r = enact('+h+','+w+','+h+')')
                w=h+'r'
        L.append(f'restored{j} = enact({w},"dual")')
    L+=['read observed = [b0,b1,b2,b3,b0,other(b0,b1),other(b0,b2),check0,check1,check2,check3]']
    return '\n'.join(L)+'\n'
def digest(s):return hashlib.sha256(s.encode()).hexdigest()
def run(s):
    with tempfile.TemporaryDirectory() as tmp:
        p=Path(tmp)/'Test.obl';p.write_text(s)
        a=json.loads(subprocess.check_output([sys.argv[1],'run',str(p)]))['payload']
        assert a['input']['source_sha256']==digest(s)
        return a['result']['values']
def test(v):
    assert list(map(int,v['profile']))==[1]*4
    assert len({str(v[f'q{i}']) for i in G})==16
    for i,j in product(G,repeat=2):
        assert v[f'h{i}n{j}']==v[f'q{m(i,j)}']
    for i in G:
        row=list(map(int,v['detect'][4*i:4*i+4]))
        assert row==[int(bool((0,12,10,6)[i%4]&(1<<j)))^(i>>3) for j in range(4)]
        assert all(row)==(i in [8,12])
if __name__=='__main__':
    sources=[carrier()]+[detector(t,43+s) for s in range(2) for t in range(8)]
    for name,s in zip(('Nappe','Detector'),(sources[0],sources[2])):
        p=Path(name+'.obl')
        if '--write' in sys.argv:p.write_text(s)
        assert p.read_text()==s
    print('17 source digest',digest(''.join(sources)))
    if len(sys.argv)>1:
        test(run(sources[0]))
        print('PASS all 256 native products, 64 tangent signs and 4 profile hits')
        for i,s in enumerate(sources[1:]):
            v=run(s);t=i%8
            assert list(map(int,v['axes']))==[1,0,0,1]
            assert list(map(int,v['observed']))==[encode(t,j) for j in range(4)]+[(t>>j)&1 for j in range(3)]+[0]*4
            assert all(v[f'restored{j}']==v['basis'] for j in range(4))
        print('PASS 16 gauged native programs, 64 signed returns and restorations')
