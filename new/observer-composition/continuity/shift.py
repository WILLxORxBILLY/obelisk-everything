"""Attaching an ambient test to the actual use. No before-use interrogation."""
from charge import *
from itertools import combinations
def native(g,f,z,table,c):
    # Compile membership in the legal output set from the actual returned target.
    n,B=g.n,g.B
    a=['axis'+str(j)for j in range(n)]
    ports=dict(zip(a,f));ports.update(acting=c,target=z)
    y=g.T(c,z);ok=int(y in table)
    prog=['model Shift {',' port '+csv0(ports),' compare = '+csv0(csv0(B(x,y)for x in ports.values())for y in ports.values()),'}',
          'actual = turn(acting,target)','nilp = other(axis0,axis0)']
    for j in range(n):prog.append(f'b{j} = compare([actual],[axis{j}])')
    marker=next(j for j,h in enumerate(f)if B(f[0],h))
    acc='nilp'
    for j,t in enumerate(table):
        expr='axis0'
        for k,h in enumerate(f):
            aa=['nilp',expr] if B(h,t) else [expr,'nilp']
            expr='read('+csv0(aa)+',b'+str(k)+')'
        prog.append('a'+str(j)+' = other('+acc+','+expr+')')
        acc='a'+str(j)
    prog+=['case single = ['+acc+']','read accept = compare(axis'+str(marker)+',single)',
           'case basis = '+csv0(a),'read value = compare(actual,basis)','read zeros = [0]',
           ('refute' if ok else 'prove')+' force(zeros,0,accept,0)']
    code=('\n'.join(prog)+'\n').encode()
    run(os.environ['B'],code,dict(accept=[ok],value=[B(h,y)for h in f]))
    return code
def one(g,d):
    S,H,m=d['S'],d['H'],d['m']
    g0=g.n;W=[0]+S+H;q,B,T=g.q,g.B,g.T
    Z=[u for u in g.all if all(not B(u,w) for w in W)]
    L=[[u for u in Z if q(u)==e]for e in [0,1]]
    cl=[next(c for i in range(len(layer),0,-1)for c in combinations(layer,i)if all(B(x,y)for x,y in combinations(c,2)))for layer in L]
    A=[x for x in W if B(x,m) and q(x)==0]
    K=sorted(x^u^(q(u)*m) for x in A for u in sum(cl,()))
    Y=[T(m,k) for k in K]
    assert len(A)==4 and len(set(K))==len(K)=={6:12,8:36}[g0]
    assert all(q(k)==0 and k and q(y)==1 for k,y in zip(K,Y))
    stock=orbits(g,g.E)
    assert set(K)<=set(stock[2]) and set(Y)<=set(stock[1])
    for x,y in zip(K,Y):
        for u in Z[1:]:
            assert T(m^u,x) not in Y and T(m^u,y) not in K
    # Check the pair reduction across both charge orientations.
    for layer in [0,1]:
        R={x^u^(m*(q(u)^layer)):(x,u) for x in A for u in Z}
        for k,(x,u) in R.items():
            wrong={T(m^h,k)for h in Z[1:]}
            for k1,(x1,u1) in R.items():
                assert (T(m,k1) in wrong)==(x==x1 and u!=u1 and not B(u,u1) and q(u)==q(u1))
    # The controller can reuse the same table for each paid label.
    labels=1+(len(g.all)-1)//len(K)
    for x in g.all:
        l,j=divmod(x,len(K))
        assert l<labels and K.index(T(m,Y[j]))==j and T(g.v,l*len(K)+Y.index(Y[j]))==T(g.v,x)
    # Fixed challenge is attached to the use. No target in W distinguishes the
    # shifted actor without an ambient output. Zero can never be a turn output.
    assert all(T(c,d['t'])==g.v if c==m else T(c,d['t'])!=g.v for c in g.all)
    assert all(T(m^u,d['t'])==g.v^u for u in Z)
    return dict(K=K,Y=Y,Z=Z,layers=L,cliques=cl,labels=labels,leaks=len(L[0])-1)
if __name__=='__main__':
    data=json.loads(Path('dual.json').read_text());results={}
    for key,d in data.items():
        n,i=map(int,key.split('_'));g=Gate(n,i);m=d['m']
        r=results[key]=one(g,d)
        print('Shift',key,r['cliques'],'capacity',len(r['K']),'labels',r['labels'],'stock-enabling shifts',r['leaks'])
        if not i:continue
        codes={}
        for b,f in zip('EU',[g.E,g.U]):
            for rev in [0,1]:
                tab=r['K' if rev else 'Y']
                z=next(x for x in r['Y'if rev else 'K'] if all(g.T(c,x) not in tab for c in (7^r['Z'][1],r['Z'][1])))
                for mode,c in dict(live=m,shift=m^r['layers'][0][1],edge=7^r['Z'][1],silent=r['Z'][1],omit=0,copy=m).items():
                    assert (g.T(c,z)in tab)==(mode in ['live','copy'])
                    code=native(g,f,z,tab,c)
                    label=b+str(rev)+mode
                    codes[label]=hashlib.sha256(code).hexdigest()
                    if b=='E' and not rev and mode in ['live','shift']:
                        file=Path('shift'+str(n)+mode+'.obl')
                        if '--record'in sys.argv:file.write_bytes(code)
                        assert file.read_bytes()==code
        r['codes']=codes
    Path('shift.json').write_text(json.dumps(results,separators=(',',':'))+'\n')
    print('48 native forward/back cases (40 distinct sources) and their reversals.')
