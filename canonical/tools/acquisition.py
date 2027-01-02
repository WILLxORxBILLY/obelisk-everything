"""Exact finite tests of the supplied vector-read contract and the mixed-query bound."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import hashlib, json, subprocess as sp, sys, tempfile
sys.path.insert(0,str(Path(__file__).resolve().parent))
from replay import CORE, WORK, require, result, invert

def rank(vectors):
    pivots={}
    for x in vectors:
        while x:
            k=x.bit_length()-1
            if k not in pivots:
                pivots[k]=x
                break
            x^=pivots[k]
    return len(pivots)

def rows(n,m):
    out=[0]*n
    for bit,(i,j) in enumerate(combinations(range(n),2)):
        if m>>bit&1:
            out[i]|=1<<j
            out[j]|=1<<i
    return out

def mixed():
    for n in range(3,17):
        require(2*((1<<(n-1))+(1<<n)-1)<6*(1<<(n-1)),n)
        for s in range(17-n,14):
            require(2*((13-s)//2)<=n-3,'occupation')
    for n in (3,4):
        ranks=[rank(rows(n,m)) for m in range(1<<(n*(n-1)//2))]
        require(sum(1<<(n-r) for r in ranks)*(1<<(n-1))==
                len(ranks)*((1<<(n-1))+(1<<n)-1),'radical mass')
        for j in range(len(ranks)):
            require(any(min(r,ranks[m^j])>=n-2 for m,r in enumerate(ranks)),(n,j))
        print('mixed rank witnesses for every projected constraint',n,len(ranks))

def parity(z):
    return z.bit_count()%2

def linear(mat,x):
    return sum(parity(x&row)<<i for i,row in enumerate(mat))

def charges(chart,placement):
    place=[linear(placement,x) for x in range(256)]
    data={}
    for a in range(1,256):
        for b in range(1,256):
            if not parity(linear(chart,a)&b):
                continue
            eta=parity(a&b)^parity(sum(parity(r&b&((1<<i)-1))<<i for i,r in enumerate(chart))&a)
            ab=place[a],place[b]
            cost=sum(w.bit_count() for w in (*ab,place[a^b]))
            data[(a+(b<<8),eta)]=cost,ab
    return data

def catalogue(receipt):
    E=[22,41,73,134,97,146,148,104]
    U=[230,217,185,118,110,157,155,103]
    ME=[363,235,366,249,129,144,33,399]
    MU=[252,380,249,366,318,303,33,399]
    # Original masks store images of basis vectors as columns.
    def transpose(a,n):
        return [sum((v>>i&1)<<k for k,v in enumerate(a)) for i in range(n)]
    e=charges(transpose(E,8),transpose(ME,9))
    u=charges(transpose(U,8),transpose(MU,9))
    pool={k[0]:(max(e[k][0],u[k][0]),e[k][1]==u[k][1]) for k in e.keys()&u.keys()}
    require(Counter(c for c,_ in pool.values())=={6:126,10:2610,14:12386,18:3182},'tariff')
    for z in receipt['cost']['panel']:
        require(pool[z['x']]==(z['cost'],z['common']),'panel price')
    cheap={x for x,(c,_) in pool.items() if c==6}
    common={x for x,(_,same) in pool.items() if same}
    require(list(map(rank,[cheap,cheap&common,cheap|common]))==[12,10,14],'span')
    a,b=receipt['census']['cheapCommonUnionAn']
    require(rank([a,b])==2 and all(not parity(x&a) and not parity(x&b)
            for x in cheap|common),'annihilator')
    for chart,table in zip(receipt['fixture']['charts'],(E,U)):
        inv=rows(16,int(chart['sigma'],16))
        gram=[x<<8 for x in table]+transpose(table,8)
        require(all(linear(gram,linear(inv,1<<i))==1<<i for i in range(16)),'inverse form')
        require(not parity(a&linear(inv,b)),'union obstruction')
    print('common charged grades',len(pool),'minimum tariff 92, at least three different placements')

def read_rows(x):
    out=[0]*16
    for h,(i,j) in enumerate(combinations(range(16),2)):
        out[i]|=((x>>j)&1)<<h
        out[j]|=((x>>i)&1)<<h
    return out

def panel_checks(receipt):
    f=receipt['fixture']
    xs=f['panel']
    require(xs==[p['x'] for p in receipt['cost']['panel']] and len(xs)==14,'panel')
    bank=receipt['installed']
    omitted=[]
    for i,j in combinations(range(16),2):
        reads=[r for k,x in enumerate(bank['axes']) if k not in (i,j) for r in read_rows(x)]
        if all(rank(reads+[int(c['sigma'],16)])==120 for c in f['charts']):
            omitted.append([i+1,j+1])
    require(omitted==bank['pairs'] and len(omitted)==43,'installed')
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        path=Path(tmp)/'Check.obl'
        controls=0
        for c in f['charts']:
            sigma=int(c['sigma'],16)
            obs=[sigma]
            curve=[0]
            for x in xs:
                obs.extend(read_rows(x))
                curve.append(rank(obs)-1)
            require(curve==c['prefix_rank'] and curve[-1]==119,'prefix')
            require(sorted(z['drop'] for z in c['deletions'])==list(range(1,15)),'deletions')
            for z in c['deletions']:
                m=int(z['form'],16)
                require(m and m.bit_length()<=120 and not parity(sigma&m),'inadmissible')
                outputs=[int(bool(linear(rows(16,m),x))) for x in xs]
                require(outputs==z['outputs'] and sum(outputs)==1 and outputs[z['drop']-1],'witness')
                # Encode the full-vector zero test on this two-case restriction.
                before=int(any(y for i,y in enumerate(outputs,1) if i!=z['drop']))
                after=outputs[z['drop']-1]
                path.write_text(f"""model Deletion {{ case 2 }}
read kept = [0,{before}]
read repair = [0,{after}]
read target = [0,{int(m!=0)}]
refute covers(kept,target)
prove force(kept,0,target,"free")
refute derive([kept],target)
prove covers(repair,target)
prove derive([kept,repair],target)
""")
                controls+=invert(path,result(path))
        require(controls==140,'reversals')
        print('43 omissions, 28 deletion banks, 140 native judgments and',controls,'reversals')

if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Assertions required')
    receipt=json.loads((CORE/'core30-receipt.json').read_text())
    require(json.loads(sp.check_output(['node',CORE/'core30-cost.js']))==receipt['cost'],'cost')
    catalogue(receipt)
    panel_checks(receipt)
    for name in ['core31-pair-oracle','core32-phase-clean']:
        src=CORE/(name+'.py')
        lines=(CORE/(name+'.log')).read_text().splitlines()
        # Archived run digests differ from Git. Test the precise relationship
        # without editing or executing a reconstructed file.
        data=src.read_bytes()
        logged=lines[-1].split()[0]
        require(hashlib.sha256(data).hexdigest()!=logged and
                hashlib.sha256(data+b'\n').hexdigest()==logged,'log digest drift '+name)
        print(name,'Git source plus one LF matches logged SHA256')
        out=sp.check_output([sys.executable,'-I',src],text=True)
        require(out.splitlines()==lines[:-1],name)
        print(name,'matches archived log')
    menu=sp.check_output([sys.executable,'-I',CORE/'core33-menu.py'],text=True)
    require(menu.splitlines()==(CORE/'core33-menu.log').read_text().splitlines(),'menu replay')
    print('Core XXXIII installed graph and catalogue thresholds match')
    mixed()
